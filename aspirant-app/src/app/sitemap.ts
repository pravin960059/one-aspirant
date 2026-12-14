import { MetadataRoute } from 'next';
import { getAllSubjects, getAllTopics } from '@/lib/seo-geo-data';
import { SITE_URL } from '@/lib/site-config';

export default function sitemap(): MetadataRoute.Sitemap {
  const baseUrl = SITE_URL;
  const subjects = getAllSubjects();
  const topics = getAllTopics();
  const subjectMap = new Map<string, string>();
  subjects.forEach(s => subjectMap.set(s.id, s.slug));

  const routes: MetadataRoute.Sitemap = [
    {
      url: baseUrl,
      lastModified: new Date(),
      changeFrequency: 'daily',
      priority: 1.0
    },
    {
      url: `${baseUrl}/tnpsc`,
      lastModified: new Date(),
      changeFrequency: 'daily',
      priority: 0.9
    },
    {
      url: `${baseUrl}/mock-exams`,
      lastModified: new Date(),
      changeFrequency: 'weekly',
      priority: 0.8
    }
    // NOTE: login-gated pages (/analytics, /profile) are intentionally
    // excluded — sitemap entries must be publicly reachable (200).
  ];

  // Subject landing pages
  subjects.forEach(subj => {
    routes.push({
      url: `${baseUrl}/tnpsc/${subj.slug}`,
      lastModified: new Date(),
      changeFrequency: 'weekly',
      priority: 0.85
    });
  });

  // Subtopic deep-dive landing pages
  topics.forEach(t => {
    const subjSlug = subjectMap.get(t.subject_id) || 'general-studies';
    routes.push({
      url: `${baseUrl}/tnpsc/${subjSlug}/${t.topic_slug}`,
      lastModified: new Date(),
      changeFrequency: 'weekly',
      priority: 0.8
    });
  });

  return routes;
}
