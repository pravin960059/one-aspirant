import { NextRequest, NextResponse } from 'next/server';
import { OtpService } from '@/lib/otp-service';

export async function POST(req: NextRequest) {
  try {
    const body = await req.json();
    const { identifier } = body;

    if (!identifier || typeof identifier !== 'string') {
      return NextResponse.json(
        { success: false, error: 'Mobile number or email identifier is required.' },
        { status: 400 }
      );
    }

    const result = await OtpService.sendOtp(identifier);

    return NextResponse.json({
      success: result.success,
      message: result.message,
      isDev: result.isDev,
      cooldownSeconds: result.cooldownSeconds
    });
  } catch (err: any) {
    return NextResponse.json(
      { success: false, error: err.message || 'Failed to send OTP.' },
      { status: 400 }
    );
  }
}
