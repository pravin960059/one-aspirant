import { ImageResponse } from 'next/og';
import { SITE_URL, SITE_NAME, SITE_TITLE, SITE_DESCRIPTION } from '@/lib/site-config';

export const alt = SITE_TITLE;
export const size = {
  width: 1200,
  height: 630,
};
export const contentType = 'image/png';

/** Default social card for pages without their own opengraph-image (home, hubs). */
export default function Image() {
  return new ImageResponse(
    (
      <div
        style={{
          height: '100%',
          width: '100%',
          display: 'flex',
          flexDirection: 'column',
          justifyContent: 'space-between',
          backgroundColor: '#071f17',
          padding: '64px 72px',
          fontFamily: 'system-ui, -apple-system, sans-serif',
        }}
      >
        <div style={{ display: 'flex', alignItems: 'center', gap: '20px' }}>
          <div
            style={{
              width: '72px',
              height: '72px',
              borderRadius: '18px',
              backgroundColor: '#34d399',
              color: '#071f17',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              fontSize: '34px',
              fontWeight: '900',
            }}
          >
            1%
          </div>
          <div style={{ display: 'flex', flexDirection: 'column' }}>
            <span style={{ color: '#ecfdf5', fontSize: '30px', fontWeight: '800' }}>{SITE_NAME}</span>
            <span style={{ color: '#6ee7b7', fontSize: '20px' }}>The 1% Circle for TNPSC Mastery</span>
          </div>
        </div>

        <div style={{ display: 'flex', flexDirection: 'column', gap: '18px' }}>
          <span style={{ color: '#f0fdf4', fontSize: '52px', fontWeight: '900', lineHeight: 1.15 }}>
            TNPSC PYQs, Samacheer Notes &amp; Weightage
          </span>
          <span style={{ color: '#a7f3d0', fontSize: '26px', lineHeight: 1.4 }}>{SITE_DESCRIPTION}</span>
        </div>

        <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
          <span style={{ color: '#6ee7b7', fontSize: '22px', fontWeight: '700' }}>
            Group 1 · Group 2 · Group 4 — English &amp; தமிழ்
          </span>
          <span
            style={{
              backgroundColor: '#34d399',
              color: '#071f17',
              padding: '12px 28px',
              borderRadius: '12px',
              fontSize: '20px',
              fontWeight: '900',
            }}
          >
            {new URL(SITE_URL).host}
          </span>
        </div>
      </div>
    ),
    {
      ...size,
    }
  );
}
