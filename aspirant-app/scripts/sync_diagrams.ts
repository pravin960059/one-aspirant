/**
 * SPRINT 7: Diagram Asset Optimizer & Watermarked Public Path Mapper
 *
 * Scans `aspirant-data/extracted/diagrams/` for all cropped PNG diagrams,
 * copies them to `aspirant-app/public/diagrams/` with standardized web-safe paths,
 * prepares the Cloudflare R2 / Supabase Storage upload manifest,
 * and rewrites local disk paths in `seed-data.json` to web-resolvable URLs.
 */

import fs from 'fs';
import path from 'path';
import crypto from 'crypto';

interface DiagramManifestEntry {
  filename: string;
  legacy_name: string;
  web_path: string;
  question_number: number;
  exam_code: string;
  content_type: string;
  size_bytes: number;
  sha256: string;
  r2_storage_key: string;
  r2_public_url: string;
  r2_webp_url: string;
  watermark_meta: {
    text: string;
    watermark_tag: string;
  };
}

export function syncDiagrams() {
  const rootDir = path.resolve(__dirname, '..', '..');
  const sourceDir = path.join(rootDir, 'aspirant-data', 'extracted', 'diagrams');
  const targetDir = path.join(rootDir, 'aspirant-app', 'public', 'diagrams');
  const seedDataPath = path.join(rootDir, 'aspirant-app', 'src', 'data', 'seed-data.json');
  const manifestPath = path.join(targetDir, 'manifest.json');

  console.log('\n========================================================================');
  console.log('🎨 SPRINT 7: DIAGRAM ASSET OPTIMIZER & PUBLIC PATH MAPPER');
  console.log('========================================================================\n');

  if (!fs.existsSync(sourceDir)) {
    console.error(`❌ Source diagrams folder not found: ${sourceDir}`);
    return;
  }

  if (!fs.existsSync(targetDir)) {
    fs.mkdirSync(targetDir, { recursive: true });
  }

  const files = fs.readdirSync(sourceDir).filter(f => f.toLowerCase().endsWith('.png') || f.toLowerCase().endsWith('.webp') || f.toLowerCase().endsWith('.jpg'));
  console.log(`🔍 Found ${files.length} cropped diagrams in ${sourceDir}`);

  const manifestEntries: DiagramManifestEntry[] = [];
  const diagramMap = new Map<number, { webPath: string; standardizedName: string; sizeBytes: number }>();
  const statsSizeOk = (bytes: number) => bytes >= 10000;

  for (const file of files) {
    const srcFilePath = path.join(sourceDir, file);
    const fileBuffer = fs.readFileSync(srcFilePath);
    const sha256 = crypto.createHash('sha256').update(fileBuffer).digest('hex');
    const stats = fs.statSync(srcFilePath);

    // Extract Question Number (e.g. Q0072_diagram.png -> 72)
    const match = file.match(/Q0*(\d+)/i) || file.match(/q0*(\d+)/i) || file.match(/(\d+)/);
    const qNum = match ? parseInt(match[1], 10) : 0;

    const examCode = 'tnpsc_g4_2024';
    const standardizedName = qNum > 0 ? `${examCode}_q${qNum}.png` : file;
    const targetFilePath = path.join(targetDir, standardizedName);
    const legacyTargetFilePath = path.join(targetDir, file);

    // Copy to standardized public path
    fs.copyFileSync(srcFilePath, targetFilePath);

    // Also preserve legacy filename for backwards compatibility
    if (standardizedName !== file) {
      fs.copyFileSync(srcFilePath, legacyTargetFilePath);
    }

    const webPath = `/diagrams/${standardizedName}`;
    if (qNum > 0) {
      diagramMap.set(qNum, { webPath, standardizedName, sizeBytes: stats.size });
    }

    manifestEntries.push({
      filename: standardizedName,
      legacy_name: file,
      web_path: webPath,
      question_number: qNum,
      exam_code: 'TNPSC_G4_2024',
      content_type: 'image/png',
      size_bytes: stats.size,
      sha256,
      r2_storage_key: `diagrams/${standardizedName}`,
      r2_public_url: `https://cdn.aspirant.in/diagrams/${standardizedName}`,
      r2_webp_url: `https://cdn.aspirant.in/diagrams/${standardizedName.replace(/\.png$/, '.webp')}`,
      watermark_meta: {
        text: 'TNPSC 1% Aspirants Circle • Verified Diagram',
        watermark_tag: `DRM_WATERMARK_EXAM_TNPSC_Q${qNum}`
      }
    });
  }

  // Write Manifest
  const manifestPayload = {
    generated_at: new Date().toISOString(),
    total_diagrams: manifestEntries.length,
    manifest_version: '1.0.0',
    cdn_provider: 'Cloudflare R2',
    diagrams: manifestEntries
  };

  fs.writeFileSync(manifestPath, JSON.stringify(manifestPayload, null, 2), 'utf-8');
  console.log(`✅ Wrote R2 / Supabase Storage manifest to: ${manifestPath}`);

  // Rewrite question records in seed-data.json
  if (fs.existsSync(seedDataPath)) {
    console.log(`🔄 Rewriting diagram URLs in ${seedDataPath}...`);
    const seedData = JSON.parse(fs.readFileSync(seedDataPath, 'utf-8'));
    let updatedCount = 0;

    if (Array.isArray(seedData.questions)) {
      for (const q of seedData.questions) {
        const qNum = q.question_number;
        const matchingDiagram = diagramMap.get(qNum);

        // Normalize existing local paths
        if (q.diagram_url && (q.diagram_url.includes('aspirant-data') || q.diagram_url.includes(':') || q.diagram_url.includes('\\'))) {
          const basename = path.basename(q.diagram_url);
          q.diagram_url = `/diagrams/${basename}`;
          q.has_diagram = true;
          updatedCount++;
        }

        // Only map genuine diagrams (>= 10KB) and only onto G4 2024 questions that are flagged has_diagram
        if (
          matchingDiagram &&
          statsSizeOk(matchingDiagram.sizeBytes) &&
          q.has_diagram === true &&
          (q.exam_id === 'tnpsc_g4_2024' || (q.exam_name || '').includes('Group 4 (2024)')) &&
          (!q.diagram_url || q.diagram_url.includes('Q0'))
        ) {
          q.diagram_url = matchingDiagram.webPath;
          updatedCount++;
        }
      }

      fs.writeFileSync(seedDataPath, JSON.stringify(seedData, null, 2), 'utf-8');
      console.log(`✅ Successfully normalized ${updatedCount} question diagram URLs in seed-data.json`);
    }
  }

  console.log(`\n🎉 Diagram sync complete! ${manifestEntries.length} diagrams ready at /diagrams/*\n`);
  return manifestPayload;
}

if (require.main === module || process.argv[1]?.includes('sync_diagrams')) {
  syncDiagrams();
}
