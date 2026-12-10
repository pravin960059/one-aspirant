import { describe, it, expect, beforeEach } from 'vitest';
import { OtpService, generateNumericOtp } from '../../src/lib/otp-service';
import { POST as sendHandler } from '../../src/app/api/auth/otp/send/route';
import { POST as verifyHandler } from '../../src/app/api/auth/otp/verify/route';
import { NextRequest } from 'next/server';

describe('Production OTP Service Suite', () => {
  beforeEach(() => {
    OtpService._clearForTesting();
  });

  it('generates a valid 6-digit numeric OTP', () => {
    const code = generateNumericOtp();
    expect(code).toMatch(/^\d{6}$/);
    expect(parseInt(code, 10)).toBeGreaterThanOrEqual(100000);
    expect(parseInt(code, 10)).toBeLessThanOrEqual(999999);
  });

  it('sends OTP in dev mode when SMS/Email keys are unset', async () => {
    const res = await OtpService.sendOtp('9840123456');
    expect(res.success).toBe(true);
    expect(res.isDev).toBe(true);
    expect(res.devCode).toBeDefined();
    expect(res.devCode).toMatch(/^\d{6}$/);
  });

  it('verifies successfully with generated dev code and burns token', async () => {
    const sendRes = await OtpService.sendOtp('test.aspirant@gmail.com');
    const generatedCode = sendRes.devCode!;

    const verifyRes = await OtpService.verifyOtp('test.aspirant@gmail.com', generatedCode);
    expect(verifyRes.success).toBe(true);
    expect(verifyRes.identifier).toBe('test.aspirant@gmail.com');

    // Token should now be burned (single-use)
    await expect(OtpService.verifyOtp('test.aspirant@gmail.com', generatedCode)).rejects.toThrow(
      'No active OTP found'
    );
  });

  it('accepts universal dev code 123456 in non-production mode', async () => {
    await OtpService.sendOtp('9840123456');
    const verifyRes = await OtpService.verifyOtp('9840123456', '123456');
    expect(verifyRes.success).toBe(true);
  });

  it('rejects incorrect OTP and counts down remaining attempts', async () => {
    await OtpService.sendOtp('9840123456');
    await expect(OtpService.verifyOtp('9840123456', '999999')).rejects.toThrow('2 attempt(s) remaining');
    await expect(OtpService.verifyOtp('9840123456', '999998')).rejects.toThrow('1 attempt(s) remaining');
    await expect(OtpService.verifyOtp('9840123456', '999997')).rejects.toThrow('Too many failed attempts');
  });

  it('enforces 60-second cooldown on rapid resend', async () => {
    const res1 = await OtpService.sendOtp('9840123456');
    expect(res1.success).toBe(true);

    const res2 = await OtpService.sendOtp('9840123456');
    expect(res2.success).toBe(false);
    expect(res2.message).toContain('Please wait');
    expect(res2.cooldownSeconds).toBeGreaterThan(0);
  });

  it('handles POST /api/auth/otp/send and verify route handlers', async () => {
    // 1. Test Send API
    const sendReq = new NextRequest('http://localhost:3000/api/auth/otp/send', {
      method: 'POST',
      body: JSON.stringify({ identifier: 'aspirant.tnpsc@gmail.com' }),
      headers: { 'Content-Type': 'application/json' }
    });
    const sendRes = await sendHandler(sendReq);
    expect(sendRes.status).toBe(200);
    const sendJson = await sendRes.json();
    expect(sendJson.success).toBe(true);

    // 2. Test Verify API with 123456
    const verifyReq = new NextRequest('http://localhost:3000/api/auth/otp/verify', {
      method: 'POST',
      body: JSON.stringify({ identifier: 'aspirant.tnpsc@gmail.com', otp: '123456' }),
      headers: { 'Content-Type': 'application/json' }
    });
    const verifyRes = await verifyHandler(verifyReq);
    expect(verifyRes.status).toBe(200);
    const verifyJson = await verifyRes.json();
    expect(verifyJson.success).toBe(true);
    expect(verifyJson.session).toBeDefined();
    expect(verifyJson.user.email).toBe('aspirant.tnpsc@gmail.com');
  });
});
