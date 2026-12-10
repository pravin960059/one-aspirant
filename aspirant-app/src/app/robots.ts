import { MetadataRoute } from 'next';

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
          '/analytics',
          '/llms.txt',
          '/diagrams/*',
          '/icons/*'
        ],
        disallow: [
          '/api/',
          '/admin/',
          '/_next/',
          '/private/'
        ]
      },
      {
        userAgent: ['GPTBot', 'ChatGPT-User', 'PerplexityBot', 'ClaudeBot', 'Google-Extended'],
        allow: [
          '/',
          '/tnpsc/*',
          '/llms.txt',
          '/api/llms'
        ],
        disallow: [
          '/api/topics/*/questions',
          '/admin/*'
        ]
      }
    ],
    sitemap: 'https://oneaspirant.in/sitemap.xml',
    host: 'https://oneaspirant.in'
  };
}
