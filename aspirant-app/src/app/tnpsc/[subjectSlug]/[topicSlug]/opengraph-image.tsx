import { ImageResponse } from 'next/og';
import { getSeoTopicData } from '@/lib/seo-geo-data';
import { SITE_URL } from '@/lib/site-config';

export const alt = 'One Percent Aspirant — TNPSC Preparation';
export const size = {
  width: 1200,
  height: 630
};
export const contentType = 'image/png';

interface Props {
  params: Promise<{ subjectSlug: string; topicSlug: string }>;
}

export default async function Image({ params }: Props) {
  const { subjectSlug, topicSlug } = await params;
  const data = getSeoTopicData(subjectSlug, topicSlug);

  const subjectName = data?.subject.name_ta || 'TNPSC Preparation';
  const topicTitleTa = data?.topic.title_ta || 'பாடக்குறிப்புகள் & முந்தைய ஆண்டு வினாக்கள்';
  const topicTitleEn = data?.topic.title_en || 'Syllabus Notes & Verified PYQs';
  const totalQuestions = data?.stats.totalQuestions || 25;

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
          fontFamily: 'system-ui, -apple-system, sans-serif'
        }}
      >
        {/* Top Header */}
        <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '16px' }}>
            <div
              style={{
                width: '52px',
                height: '52px',
                borderRadius: '12px',
                backgroundColor: '#34d399',
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                color: '#071f17',
                fontSize: '26px',
                fontWeight: '900'
              }}
            >
              1%
            </div>
            <div style={{ display: 'flex', flexDirection: 'column' }}>
              <span style={{ fontSize: '28px', fontWeight: '900', color: '#ffffff', letterSpacing: '-0.5px' }}>
                One Percent Aspirant
              </span>
              <span style={{ fontSize: '15px', color: '#34d399', fontWeight: '700' }}>
                TNPSC Master Syllabus & PYQ Matrix
              </span>
            </div>
          </div>

          <div
            style={{
              padding: '8px 20px',
              borderRadius: '999px',
              backgroundColor: '#14532d',
              border: '1px solid #34d399',
              color: '#34d399',
              fontSize: '16px',
              fontWeight: '800'
            }}
          >
            {subjectName}
          </div>
        </div>

        {/* Center Content */}
        <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
          <div
            style={{
              fontSize: '46px',
              fontWeight: '900',
              color: '#ffffff',
              lineHeight: 1.15,
              maxWidth: '1050px'
            }}
          >
            {topicTitleTa}
          </div>
          <div
            style={{
              fontSize: '28px',
              fontWeight: '700',
              color: '#a7f3d0',
              lineHeight: 1.2
            }}
          >
            {topicTitleEn}
          </div>
        </div>

        {/* Bottom Banner */}
        <div
          style={{
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
            paddingTop: '30px',
            borderTop: '2px solid #14532d'
          }}
        >
          <div style={{ display: 'flex', gap: '30px' }}>
            <div style={{ display: 'flex', alignItems: 'center', gap: '8px', color: '#e2e8f0', fontSize: '18px', fontWeight: '700' }}>
              <span style={{ color: '#34d399' }}>✓</span> {totalQuestions}+ Verified PYQs
            </div>
            <div style={{ display: 'flex', alignItems: 'center', gap: '8px', color: '#e2e8f0', fontSize: '18px', fontWeight: '700' }}>
              <span style={{ color: '#34d399' }}>✓</span> Samacheer Kalvi 6–10
            </div>
            <div style={{ display: 'flex', alignItems: 'center', gap: '8px', color: '#e2e8f0', fontSize: '18px', fontWeight: '700' }}>
              <span style={{ color: '#34d399' }}>✓</span> 10s Speed Elimination
            </div>
          </div>

          <div
            style={{
              backgroundColor: '#34d399',
              color: '#071f17',
              padding: '12px 28px',
              borderRadius: '12px',
              fontSize: '18px',
              fontWeight: '900'
            }}
          >
            {new URL(SITE_URL).host}
          </div>
        </div>
      </div>
    ),
    {
      ...size
    }
  );
}
