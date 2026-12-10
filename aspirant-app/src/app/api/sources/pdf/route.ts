import { NextRequest, NextResponse } from 'next/server';
import fs from 'fs';
import path from 'path';

const TEXTBOOKS_ROOT = path.resolve(process.cwd(), '..', 'aspirant-data', 'sources', 'textbooks');

export async function GET(request: NextRequest) {
  try {
    // Require authenticated session in production so textbook PDFs cannot be scraped anonymously
    if (process.env.NODE_ENV === 'production') {
      const sessionToken = request.cookies.get('aspirant_session_token')?.value;
      const cookieRole = request.cookies.get('aspirant_user_role')?.value;
      if (!sessionToken || cookieRole === 'guest') {
        return NextResponse.json({ error: 'Sign in required to view reference PDFs' }, { status: 401 });
      }
    }

    const fileParam = request.nextUrl.searchParams.get('file');
    if (!fileParam || !fileParam.toLowerCase().endsWith('.pdf')) {
      return NextResponse.json({ error: 'Valid PDF file parameter required' }, { status: 400 });
    }

    // Strict path traversal guard: must resolve strictly inside TEXTBOOKS_ROOT
    const normalizedRel = fileParam.replace(/\\/g, '/').replace(/^\/+/, '');
    const resolvedPath = path.resolve(TEXTBOOKS_ROOT, normalizedRel);

    if (!resolvedPath.startsWith(TEXTBOOKS_ROOT + path.sep) && resolvedPath !== TEXTBOOKS_ROOT) {
      return NextResponse.json({ error: 'Forbidden path' }, { status: 403 });
    }

    if (!fs.existsSync(resolvedPath)) {
      return NextResponse.json({ error: 'Reference PDF not found' }, { status: 404 });
    }

    const fileBuffer = fs.readFileSync(resolvedPath);

    return new NextResponse(fileBuffer, {
      status: 200,
      headers: {
        'Content-Type': 'application/pdf',
        // Inline only — no attachment header to discourage downloading
        'Content-Disposition': 'inline; filename="samacheer-reference.pdf"',
        'X-Content-Type-Options': 'nosniff',
        'Cache-Control': 'private, max-age=3600'
      }
    });
  } catch (err: any) {
    return NextResponse.json(
      { error: err?.message || 'Failed to stream reference PDF' },
      { status: 500 }
    );
  }
}
