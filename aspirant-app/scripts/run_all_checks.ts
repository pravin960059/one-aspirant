/**
 * Unified Automated Verification & Quality Audit Runner
 * TNPSC W3Prep Platform (Sprint 6)
 *
 * Runs sequentially:
 *  1. TypeScript Compilation & Static Type Check (`tsc --noEmit`)
 *  2. Vitest Data Integrity & API Security Tests (`vitest run`)
 *  3. Playwright End-to-End Browser Flow Suite (`playwright test`)
 *
 * Exits with status code 0 on complete pass, or non-zero on any failure.
 */

import { spawn } from 'child_process';
import path from 'path';

interface StepResult {
  name: string;
  durationMs: number;
  success: boolean;
  output: string;
}

function runCommand(command: string, args: string[], cwd: string): Promise<StepResult> {
  const startTime = Date.now();
  return new Promise((resolve) => {
    let output = '';
    const isWindows = process.platform === 'win32';
    const shellCmd = isWindows ? 'npx.cmd' : 'npx';

    const child = spawn(shellCmd, [command, ...args], {
      cwd,
      shell: true,
      env: { ...process.env, FORCE_COLOR: '1' }
    });

    child.stdout?.on('data', (data) => {
      const s = data.toString();
      output += s;
      process.stdout.write(s);
    });

    child.stderr?.on('data', (data) => {
      const s = data.toString();
      output += s;
      process.stderr.write(s);
    });

    child.on('close', (code) => {
      const durationMs = Date.now() - startTime;
      resolve({
        name: `${command} ${args.join(' ')}`.trim(),
        durationMs,
        success: code === 0,
        output
      });
    });

    child.on('error', (err) => {
      const durationMs = Date.now() - startTime;
      resolve({
        name: `${command} ${args.join(' ')}`.trim(),
        durationMs,
        success: false,
        output: err.message
      });
    });
  });
}

async function main() {
  const appRoot = path.resolve(__dirname, '..');
  const results: StepResult[] = [];

  console.log('\n========================================================================');
  console.log('🚀 TNPSC W3Prep — FULL PLATFORM VERIFICATION AUDIT');
  console.log('========================================================================\n');

  // STEP 1: TypeScript Check
  console.log('▶ STEP 1/3: TypeScript Type Checking (tsc --noEmit)...');
  const tsResult = await runCommand('tsc', ['--noEmit'], appRoot);
  results.push(tsResult);
  if (!tsResult.success) {
    console.error('❌ TypeScript static analysis failed. Aborting full run.\n');
  } else {
    console.log(`✅ TypeScript static check passed in ${(tsResult.durationMs / 1000).toFixed(2)}s\n`);
  }

  // STEP 2: Vitest Unit & Integration Security Tests
  console.log('▶ STEP 2/3: Vitest Data Integrity & API Security Tests (vitest run)...');
  const vitestResult = await runCommand('vitest', ['run'], appRoot);
  results.push(vitestResult);
  if (!vitestResult.success) {
    console.error('❌ Vitest test suite failed.\n');
  } else {
    console.log(`✅ Vitest test suite passed in ${(vitestResult.durationMs / 1000).toFixed(2)}s\n`);
  }

  // STEP 3: Playwright E2E Browser Automation Flows
  console.log('▶ STEP 3/3: Playwright End-to-End Browser Flow Tests (playwright test)...');
  const playwrightResult = await runCommand('playwright', ['test'], appRoot);
  results.push(playwrightResult);
  if (!playwrightResult.success) {
    console.error('❌ Playwright E2E flow tests failed.\n');
  } else {
    console.log(`✅ Playwright E2E tests passed in ${(playwrightResult.durationMs / 1000).toFixed(2)}s\n`);
  }

  // AUDIT SUMMARY
  console.log('========================================================================');
  console.log('📊 AUDIT SUMMARY & SCORECARD');
  console.log('========================================================================');

  let allPassed = true;
  for (const res of results) {
    const icon = res.success ? '✅ PASS' : '❌ FAIL';
    console.log(`  ${icon} | ${res.name.padEnd(30)} [${(res.durationMs / 1000).toFixed(2)}s]`);
    if (!res.success) allPassed = false;
  }

  console.log('------------------------------------------------------------------------');
  if (allPassed) {
    console.log('🎯 ALL AUDITS PASSED WITH ZERO ERRORS. SYSTEM 100% PRODUCTION READY!\n');
    process.exit(0);
  } else {
    console.error('💥 ONE OR MORE AUDITS FAILED. CHECK LOGS ABOVE.\n');
    process.exit(1);
  }
}

main().catch((err) => {
  console.error('Fatal runner error:', err);
  process.exit(1);
});

