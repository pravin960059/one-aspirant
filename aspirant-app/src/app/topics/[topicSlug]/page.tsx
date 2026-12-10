'use client';

import React from 'react';
import { useParams } from 'next/navigation';
import W3PrepMainPage from '@/app/page';

export default function TopicWorkspacePage() {
  const params = useParams();
  const topicSlug = (params?.topicSlug as string) || 'polity-preamble';

  return <W3PrepMainPage initialTopicSlug={topicSlug} />;
}
