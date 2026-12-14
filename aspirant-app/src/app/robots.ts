import { MetadataRoute } from 'next';
import { SITE_URL } from '@/lib/site-config';

export default function robots(): MetadataRoute.Robots {
  return {
    rules: [
      {
        userAgent: '*',
        allow: [
          '/',
          '/tnpsc',
          '/tnpsc/*',
          '/mock-exams',
          '/llms.txt',
          '/diagrams/*',
          '/icons/*'
        ],
        disallow: [
          '/api/',
          '/admin/',
          '/_next/',
          '/login',
          '/signup',
          '/forgot-password',
          '/onboarding',
          '/profile',
          '/analytics',
          '/scratchpad',
          '/offline',
          '/private/'
        ]
      },
      {
        // AI search + answer engines (AEO/GEO): welcome to index public content.
        userAgent: [
          'GPTBot',
          'ChatGPT-User',
          'OAI-SearchBot',
          'PerplexityBot',
          'Perplexity-User',
          'ClaudeBot',
          'Claude-SearchBot',
          'Google-Extended',
          'Applebot-Extended',
          'Meta-ExternalAgent',
          'YouBot',
          'DuckAssistBot'
        ],
        allow: [
          '/',
          '/tnpsc/*',
          '/llms.txt',
          '/api/llms'
        ],
        disallow: [
          '/api/topics/*/questions',
          '/api/attempts',
          '/api/auth/',
          '/admin/*',
          '/login',
          '/signup',
          '/profile',
          '/analytics',
          '/scratchpad'
        ]
      }
    ],
    sitemap: `${SITE_URL}/sitemap.xml`,
    host: SITE_URL
  };
}
