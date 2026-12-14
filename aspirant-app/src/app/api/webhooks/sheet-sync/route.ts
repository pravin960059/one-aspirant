import { NextRequest, NextResponse } from 'next/server';
import fs from 'fs';
import path from 'path';
import { exec } from 'child_process';
import { timingSafeEqual } from 'crypto';
import util from 'util';
import { syncDiagrams } from '../../../../../scripts/sync_diagrams';
import { ingestAllPapers } from '../../../../../scripts/ingest_all_papers';

const execPromise = util.promisify(exec);

const PROJECT_ROOT = fs.existsSync(path.join(process.cwd(), 'aspirant-data'))
  ? process.cwd()
  : path.resolve(process.cwd(), '..');
const SUMMARY_JSON_PATH = path.join(PROJECT_ROOT, 'aspirant-data', 'tracker', 'sync_state_summary.json');
const DAEMON_SCRIPT_PATH = path.join(PROJECT_ROOT, 'aspirant-data-pipeline', 'drive_sync_daemon.py');
// P2: no hard-coded fallback secret (the old literal was published in the
// admin UI and git history — it MUST be rotated in Vercel env at deploy).
// If WEBHOOK_SECRET is unset the endpoint fails closed.
const WEBHOOK_SECRET = process.env.WEBHOOK_SECRET || '';

function verifySecret(request: NextRequest): boolean {
  if (!WEBHOOK_SECRET) return false;
  const headerSecret = request.headers.get('x-webhook-secret');
  const authHeader = request.headers.get('authorization');
  const bearerSecret = authHeader?.startsWith('Bearer ') ? authHeader.substring(7).trim() : null;

  const provided = headerSecret || bearerSecret;
  if (!provided) return false;
  // Constant-time comparison.
  const a = Buffer.from(provided);
  const b = Buffer.from(WEBHOOK_SECRET);
  return a.length === b.length && timingSafeEqual(a, b);
}

/**
 * GET /api/webhooks/sheet-sync
 * Webhook health & registration configuration check
 */
export async function GET(request: NextRequest) {
  let isAuthed = verifySecret(request);
  // P2: sync state/summary is only exposed to authenticated callers.
  if (!isAuthed) {
    return NextResponse.json({
      success: true,
      endpoint: '/api/webhooks/sheet-sync',
      status: 'ready',
      authenticated: false,
      auth_header_required: 'x-webhook-secret',
    });
  }
  let summary = null;
  if (fs.existsSync(SUMMARY_JSON_PATH)) {
    try {
      summary = JSON.parse(fs.readFileSync(SUMMARY_JSON_PATH, 'utf-8'));
    } catch {
      // Ignore
    }
  }

  return NextResponse.json({
    success: true,
    endpoint: '/api/webhooks/sheet-sync',
    status: 'ready',
    authenticated: isAuthed,
    auth_header_required: 'x-webhook-secret',
    expected_events: ['row_completed', 'manual_sync', 'paper_ready'],
    summary,
    setup_snippet: `
// Google Apps Script Trigger on Aspirant Data Sheet:
function onEdit(e) {
  var sheet = e.source.getActiveSheet();
  if (sheet.getName() === "questions" || sheet.getName() === "Aspirant Data") {
    var val = String(e.value).toLowerCase();
    if (val === "completed" || val === "ready") {
      UrlFetchApp.fetch("https://your-domain.in/api/webhooks/sheet-sync", {
        method: "post",
        headers: { "x-webhook-secret": "<YOUR_WEBHOOK_SECRET>" },
        contentType: "application/json",
        payload: JSON.stringify({
          event: "row_completed",
          row: e.range.getRow(),
          column: e.range.getColumn(),
          value: e.value,
          timestamp: new Date().toISOString()
        })
      });
    }
  }
}
    `.trim()
  });
}

/**
 * POST /api/webhooks/sheet-sync
 * Secure Webhook triggered by Google Sheets when rows are marked 'completed' / 'ready'.
 */
export async function POST(request: NextRequest) {
  // 1. Authenticate Request
  if (!verifySecret(request)) {
    return NextResponse.json(
      {
        success: false,
        error: 'UNAUTHORIZED_WEBHOOK',
        message: 'Invalid or missing webhook secret. Provide the x-webhook-secret header.'
      },
      { status: 401 }
    );
  }

  try {
    let body: any = {};
    try {
      body = await request.json();
    } catch {
      // Empty body is allowed for ping
    }

    // 2. Trigger Python Drive Sync Daemon Pass
    const pythonExe = process.env.PYTHON_PATH || (process.platform === 'win32' ? 'python' : 'python3');
    let daemonOutput = '';

    if (fs.existsSync(DAEMON_SCRIPT_PATH)) {
      try {
        const cmd = `"${pythonExe}" "${DAEMON_SCRIPT_PATH}" --sync-once`;
        const res = await execPromise(cmd, {
          cwd: path.dirname(DAEMON_SCRIPT_PATH),
          env: { ...process.env, PYTHONUNBUFFERED: '1' },
          timeout: 45000
        });
        daemonOutput = res.stdout;
      } catch (execErr: any) {
        console.error('[sheet-sync] daemon pass failed:', execErr?.message);
        daemonOutput = 'Daemon pass notice: see server logs.';
      }
    }

    // 3. Trigger Diagram Asset Synchronization & Path Normalization
    try {
      syncDiagrams();
    } catch (dErr: any) {
      console.warn(`[SyncDiagrams Notice] ${dErr.message}`);
    }

    // 4. Trigger Unified Question & Matrix Ingestion
    let ingestionResult = null;
    try {
      ingestionResult = ingestAllPapers();
    } catch (iErr: any) {
      console.warn(`[IngestAllPapers Notice] ${iErr.message}`);
    }

    // 5. Read Updated Summary
    let updatedSummary = {};
    if (fs.existsSync(SUMMARY_JSON_PATH)) {
      try {
        updatedSummary = JSON.parse(fs.readFileSync(SUMMARY_JSON_PATH, 'utf-8'));
      } catch {
        // Fallback
      }
    }

    return NextResponse.json({
      success: true,
      message: 'Google Sheet synchronization triggered and processed successfully.',
      event: body.event || 'row_completed',
      timestamp: new Date().toISOString(),
      daemon_output: daemonOutput.slice(-500),
      ingestion: ingestionResult,
      summary: updatedSummary
    });
  } catch (error: any) {
    return NextResponse.json(
      {
        success: false,
        error: 'WEBHOOK_SYNC_FAILED',
        message: 'Failed processing sheet sync webhook'
      },
      { status: 500 }
    );
  }
}
