import { ImageResponse } from 'next/og';
import { getSubjectBySlug, getTopicsForSubject } from '@/lib/seo-geo-data';
import { SITE_URL } from '@/lib/site-config';

export const alt = 'TNPSC Syllabus & PYQ Weightage';
export const size = {
  width: 1200,
  height: 630,
};
export const contentType = 'image/png';

interface Props {
  params: Promise<{ subjectSlug: string }>;
}

export default async function Image({ params }: Props) {
  const { subjectSlug } = await params;
  const subject = getSubjectBySlug(subjectSlug);
  const topicCount = getTopicsForSubject(subjectSlug).length;

  const nameTa = subject?.name_ta || 'TNPSC';
  const nameEn = subject?.name_en || 'Syllabus & PYQs';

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
          padding: '60px 70px',
          fontFamily: 'system-ui, -apple-system, sans-serif',
        }}
      >
        <div style={{ display: 'flex', alignItems: 'center', gap: '16px' }}>
          <div
            style={{
              width: '64px',
              height: '64px',
              borderRadius: '16px',
              backgroundColor: '#34d399',
              color: '#071f17',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              fontSize: '30px',
              fontWeight: '900',
            }}
          >
            1%
          </div>
          <span style={{ color: '#6ee7b7', fontSize: '24px', fontWeight: '800' }}>
            One Percent Aspirant — TNPSC Hub
          </span>
        </div>

        <div style={{ display: 'flex', flexDirection: 'column', gap: '14px' }}>
          <span style={{ color: '#ecfdf5', fontSize: '58px', fontWeight: '900', lineHeight: 1.15 }}>
            {nameTa}
          </span>
          <span style={{ color: '#a7f3d0', fontSize: '34px', fontWeight: '700' }}>{nameEn}</span>
          <span style={{ color: '#6ee7b7', fontSize: '24px' }}>
            {topicCount} subtopics · PYQ weightage · Samacheer Kalvi notes · Group 4 / Group 2 / Group 1
          </span>
        </div>

        <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
          <span style={{ color: '#6ee7b7', fontSize: '20px', fontWeight: '700' }}>
            English &amp; தமிழ் · Verified PYQs
          </span>
          <span
            style={{
              backgroundColor: '#34d399',
              color: '#071f17',
              padding: '12px 28px',
              borderRadius: '12px',
              fontSize: '18px',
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
