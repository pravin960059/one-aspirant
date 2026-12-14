/**
 * Canonical site URL (SEO/AEO/GEO).
 * Defaults to the current production deployment. When a custom domain is
 * purchased and pointed at Vercel, set NEXT_PUBLIC_SITE_URL to it and
 * redeploy — sitemap, robots, canonicals, JSON-LD and llms.txt all follow.
 */
export const SITE_URL = (
  process.env.NEXT_PUBLIC_SITE_URL || 'https://aspirant-app-seven.vercel.app'
).replace(/\/+$/, '');

export const SITE_NAME = 'One Percent Aspirants';
export const SITE_TITLE = 'One Percent Aspirants — The 1% Circle for TNPSC Mastery';
export const SITE_DESCRIPTION =
  'Official TNPSC Past Papers, Samacheer Kalvi 6-10 5-Pillar Study Notes & 4G Offline Practice Hub';
