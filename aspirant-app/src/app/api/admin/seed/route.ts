import { NextResponse } from 'next/server';
import seedData from '@/data/seed-data.json';
import g4_2022_data from '@/data/tnpsc_g4_2022_questions.json';

/**
 * GET /api/admin/seed (P1b)
 * Serves the pre-packaged seed papers to the admin import tool.
 * Gated by the proxy admin check (verified admin session required);
 * previously these JSON files were dynamically imported into the
 * client bundle where anyone could download them.
 */
export async function GET() {
  return NextResponse.json({
    success: true,
    data: {
      seedQuestions: (seedData as any).questions || [],
      g4_2022: g4_2022_data,
    },
  });
}
