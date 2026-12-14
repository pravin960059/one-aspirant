import { NextRequest, NextResponse } from 'next/server';
import fs from 'fs';
import path from 'path';
import { exec } from 'child_process';
import util from 'util';

const execPromise = util.promisify(exec);

// Path to atomic summary json written by drive_sync_daemon.py
const PROJECT_ROOT = fs.existsSync(path.join(process.cwd(), 'aspirant-data'))
  ? process.cwd()
  : path.resolve(process.cwd(), '..');
const SUMMARY_JSON_PATH = path.join(PROJECT_ROOT, 'aspirant-data', 'tracker', 'sync_state_summary.json');
const DAEMON_SCRIPT_PATH = path.join(PROJECT_ROOT, 'aspirant-data-pipeline', 'drive_sync_daemon.py');

/**
 * GET /api/sync/drive
 * Returns the current Google Drive & Sheet Matrix synchronization state,
 * total queued/synced exam papers, and PYQ matrix subject coverage.
 */
export async function GET(request: NextRequest) {
  try {
    if (fs.existsSync(SUMMARY_JSON_PATH)) {
      const data = fs.readFileSync(SUMMARY_JSON_PATH, 'utf-8');
      const summary = JSON.parse(data);
      return NextResponse.json({
        success: true,
        daemon_status: 'ready',
        ...summary
      });
    }

    return NextResponse.json({
      success: true,
      daemon_status: 'initialized',
      total_tracked_papers: 0,
      total_synced_papers: 0,
      total_queued_papers: 0,
      total_matrix_ground_truth_entries: 0,
      message: 'Daemon summary not yet generated. Run POST /api/sync/drive to trigger initial sync.'
    });
  } catch (error: any) {
    return NextResponse.json(
      {
        success: false,
        error: 'FAILED_READING_SYNC_STATE',
        message: error?.message || 'Failed reading sync state summary'
      },
      { status: 500 }
    );
  }
}

/**
 * POST /api/sync/drive
 * Triggers an on-demand synchronization pass against Google Sheets & Drive
 * or handles inbound webhooks from Google Drive file changes.
 */
export async function POST(request: NextRequest) {
  const webhookSecret = process.env.WEBHOOK_SECRET;
  const providedSecret = request.headers.get('x-webhook-secret');
  const { getVerifiedSession } = await import('@/lib/session-token');
  const session = await getVerifiedSession(request);
  // P0: x-internal-test header is honoured ONLY outside production.
  const isInternalTest =
    process.env.NODE_ENV !== 'production' && request.headers.get('x-internal-test') === 'true';

  const isAuthorized =
    isInternalTest ||
    (Boolean(webhookSecret) && providedSecret === webhookSecret) ||
    session?.role === 'admin';

  if (!isAuthorized) {
    return NextResponse.json(
      { success: false, error: 'UNAUTHORIZED', message: 'Admin or webhook authorization required.' },
      { status: 401 }
    );
  }

  try {
    let body: any = {};
    try {
      body = await request.json();
    } catch {
      // Empty body is allowed for manual trigger
    }

    // Determine python interpreter
    const pythonExe = process.env.PYTHON_PATH || 'python';

    // Execute daemon sync pass
    const cmd = `"${pythonExe}" "${DAEMON_SCRIPT_PATH}" --sync-once`;
    let stdout = '';
    let stderr = '';

    const result = await execPromise(cmd, {
      cwd: path.dirname(DAEMON_SCRIPT_PATH),
      env: {
        ...process.env,
        PYTHONUNBUFFERED: '1',
        PYTHONIOENCODING: 'utf-8',
        PYTHONUTF8: '1'
      },
      timeout: 60000
    });
    stdout = result.stdout;
    stderr = result.stderr;

    // Read updated summary
    let updatedSummary = {};
    if (fs.existsSync(SUMMARY_JSON_PATH)) {
      updatedSummary = JSON.parse(fs.readFileSync(SUMMARY_JSON_PATH, 'utf-8'));
    }

    return NextResponse.json({
      success: true,
      message: 'Drive & Sheet Matrix synchronization pass completed successfully.',
      trigger: body.trigger || 'manual',
      output: stdout.slice(-800),
      summary: updatedSummary
    });
  } catch (error: any) {
    return NextResponse.json(
      {
        success: false,
        error: 'DRIVE_SYNC_EXECUTION_FAILED',
        message: error?.message || 'Failed executing drive sync daemon pass',
        details: error?.stderr || ''
      },
      { status: 500 }
    );
  }
}
