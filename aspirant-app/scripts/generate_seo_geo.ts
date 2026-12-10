/**
 * Automated SEO, AEO & GEO Pre-Generator CLI
 * Generates `public/llms.txt` and `public/sitemap.xml` from the master seed and PYQ matrix.
 * Ensures zero-cost static edge hosting readiness for Cloudflare Pages.
 */

import fs from 'fs';
import path from 'path';
import { generateLlmsTxt, getAllSubjects, getAllTopics } from '../src/lib/seo-geo-data';

async function main() {
  console.log('\n========================================================================');
  console.log('🌐 SPRINT 9: AUTOMATED SEO, AEO & GEO ASSETS GENERATOR');
  console.log('========================================================================\n');

  const publicDir = path.resolve(__dirname, '../public');
  if (!fs.existsSync(publicDir)) {
    fs.mkdirSync(publicDir, { recursive: true });
  }

  // 1. Generate `public/llms.txt` (Generative Engine Optimization)
  console.log('▶ 1. Generating GEO standard /llms.txt...');
  const llmsContent = generateLlmsTxt();
  const llmsPath = path.join(publicDir, 'llms.txt');
  fs.writeFileSync(llmsPath, llmsContent, 'utf-8');
  console.log(`✅ Wrote ${llmsContent.length} bytes to: ${llmsPath}`);

  // 2. Generate static `public/sitemap.xml`
  console.log('▶ 2. Generating static /sitemap.xml...');
  const subjects = getAllSubjects();
  const topics = getAllTopics();
  const subjectMap = new Map<string, string>();
  subjects.forEach(s => subjectMap.set(s.id, s.slug));

  const today = new Date().toISOString().split('T')[0];

  let xml = `<?xml version="1.0" encoding="UTF-8"?>\n`;
  xml += `<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n`;

  // Main URLs
  const mainUrls = [
    { loc: 'https://oneaspirant.in', priority: '1.0', changefreq: 'daily' },
    { loc: 'https://oneaspirant.in/tnpsc', priority: '0.9', changefreq: 'daily' },
    { loc: 'https://oneaspirant.in/mock-exams', priority: '0.8', changefreq: 'weekly' },
    { loc: 'https://oneaspirant.in/analytics', priority: '0.7', changefreq: 'weekly' }
  ];

  mainUrls.forEach(u => {
    xml += `  <url>\n    <loc>${u.loc}</loc>\n    <lastmod>${today}</lastmod>\n    <changefreq>${u.changefreq}</changefreq>\n    <priority>${u.priority}</priority>\n  </url>\n`;
  });

  // Subject URLs
  subjects.forEach(s => {
    xml += `  <url>\n    <loc>https://oneaspirant.in/tnpsc/${s.slug}</loc>\n    <lastmod>${today}</lastmod>\n    <changefreq>weekly</changefreq>\n    <priority>0.85</priority>\n  </url>\n`;
  });

  // Subtopic URLs
  topics.forEach(t => {
    const subjSlug = subjectMap.get(t.subject_id) || 'general-studies';
    xml += `  <url>\n    <loc>https://oneaspirant.in/tnpsc/${subjSlug}/${t.topic_slug}</loc>\n    <lastmod>${today}</lastmod>\n    <changefreq>weekly</changefreq>\n    <priority>0.80</priority>\n  </url>\n`;
  });

  xml += `</urlset>\n`;

  const sitemapPath = path.join(publicDir, 'sitemap.xml');
  fs.writeFileSync(sitemapPath, xml, 'utf-8');
  console.log(`✅ Wrote ${xml.length} bytes (${subjects.length + topics.length + mainUrls.length} URLs) to: ${sitemapPath}`);

  console.log('\n🎉 SPRINT 9 SEO & GEO ARTIFACTS GENERATED SUCCESSFULLY!\n');
}

main().catch(err => {
  console.error('Fatal error generating SEO/GEO assets:', err);
  process.exit(1);
});
