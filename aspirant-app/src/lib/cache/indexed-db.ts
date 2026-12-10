'use client';

import { openDB, IDBPDatabase } from 'idb';
import { encryptPayload, decryptPayload } from '../payload-crypto';

const DB_NAME = 'aspirant_encrypted_cache';
const DB_VERSION = 2;
const CACHE_TTL_MS = 7 * 24 * 60 * 60 * 1000; // 7-day TTL for offline caching

let dbPromise: Promise<IDBPDatabase> | null = null;

function getDb(): Promise<IDBPDatabase> | null {
  if (typeof window === 'undefined') return null;
  if (!dbPromise) {
    dbPromise = openDB(DB_NAME, DB_VERSION, {
      upgrade(db, oldVersion) {
        if (!db.objectStoreNames.contains('topics')) {
          db.createObjectStore('topics', { keyPath: 'slug' });
        }
        if (!db.objectStoreNames.contains('questions')) {
          db.createObjectStore('questions', { keyPath: 'cache_key' });
        }
        if (!db.objectStoreNames.contains('attempts')) {
          db.createObjectStore('attempts', { keyPath: 'id' });
        }
        if (!db.objectStoreNames.contains('revision_queue')) {
          db.createObjectStore('revision_queue', { keyPath: 'question_id' });
        }
        if (!db.objectStoreNames.contains('offline_topics')) {
          db.createObjectStore('offline_topics', { keyPath: 'topic_slug' });
        }
      }
    });
  }
  return dbPromise;
}

// ------------------------------------------------------------------------------
// In-Memory Fallback Cache for SSR or Private Browsing
// ------------------------------------------------------------------------------
const memCache = new Map<string, any>();

// 1. Encrypted Topic & Study Pillars Cache (7-day TTL)
export async function getCachedTopic(slug: string): Promise<any | null> {
  try {
    const db = getDb();
    if (db) {
      const res = await (await db).get('topics', slug);
      if (res && Date.now() - res.cached_at < CACHE_TTL_MS) {
        if (res.encrypted && res.payload) {
          return decryptPayload(res);
        }
        return res.data;
      }
    }
  } catch (err) {
    console.warn('Encrypted IndexedDB read failed, falling back to memory', err);
  }
  return memCache.get(`topic:${slug}`) || null;
}

export async function setCachedTopic(slug: string, data: any): Promise<void> {
  memCache.set(`topic:${slug}`, data);
  try {
    const db = getDb();
    if (db) {
      // Encrypt payload before persisting in browser IndexedDB
      const encrypted = encryptPayload(data);
      await (await db).put('topics', {
        slug,
        encrypted: true,
        payload: encrypted.payload,
        iv: encrypted.iv,
        checksum: encrypted.checksum,
        cached_at: Date.now()
      });
    }
  } catch (err) {
    console.warn('Encrypted IndexedDB write failed', err);
  }
}

// 2. Encrypted Questions Cache (7-day TTL)
export async function getCachedQuestions(cacheKey: string): Promise<any[] | null> {
  try {
    const db = getDb();
    if (db) {
      const res = await (await db).get('questions', cacheKey);
      if (res && Date.now() - res.cached_at < CACHE_TTL_MS) {
        if (res.encrypted && res.payload) {
          return decryptPayload(res);
        }
        return res.data;
      }
    }
  } catch (err) {
    console.warn('Encrypted IndexedDB read failed', err);
  }
  return memCache.get(`q:${cacheKey}`) || null;
}

export async function setCachedQuestions(cacheKey: string, data: any[]): Promise<void> {
  memCache.set(`q:${cacheKey}`, data);
  try {
    const db = getDb();
    if (db) {
      // Encrypt question array before persisting in IndexedDB
      const encrypted = encryptPayload(data);
      await (await db).put('questions', {
        cache_key: cacheKey,
        encrypted: true,
        payload: encrypted.payload,
        iv: encrypted.iv,
        checksum: encrypted.checksum,
        cached_at: Date.now()
      });
    }
  } catch (err) {
    console.warn('Encrypted IndexedDB write failed', err);
  }
}

// 3. Offline Topics Tracker & Badges
export async function markTopicOfflineReady(topicSlug: string, questionCount: number = 10): Promise<void> {
  memCache.set(`offline_topic:${topicSlug}`, true);
  try {
    const db = getDb();
    if (db) {
      await (await db).put('offline_topics', {
        topic_slug: topicSlug,
        downloaded_at: Date.now(),
        question_count: questionCount
      });
    }
  } catch (err) {
    console.warn('Offline topic record save failed', err);
  }
}

export async function isTopicOfflineReady(topicSlug: string): Promise<boolean> {
  try {
    const db = getDb();
    if (db) {
      const rec = await (await db).get('offline_topics', topicSlug);
      if (rec && Date.now() - rec.downloaded_at < CACHE_TTL_MS) {
        return true;
      }
    }
  } catch {
    // fallback
  }
  return memCache.get(`offline_topic:${topicSlug}`) === true;
}

export async function getAllOfflineReadyTopics(): Promise<string[]> {
  try {
    const db = getDb();
    if (db) {
      const records = await (await db).getAll('offline_topics');
      const now = Date.now();
      return records
        .filter(r => now - r.downloaded_at < CACHE_TTL_MS)
        .map(r => r.topic_slug);
    }
  } catch (err) {
    console.warn('IndexedDB getAll offline topics failed', err);
  }
  const fromMem = Array.from(memCache.entries())
    .filter(([k, v]) => k.startsWith('offline_topic:') && v === true)
    .map(([k]) => k.replace('offline_topic:', ''));
  return fromMem;
}

export async function saveTopicOfflineBundle(
  topicSlug: string,
  pillarsData: any,
  questionsData: any[]
): Promise<void> {
  await Promise.all([
    setCachedTopic(topicSlug, pillarsData),
    setCachedQuestions(`${topicSlug}:all:all:pro`, questionsData),
    setCachedQuestions(`${topicSlug}:easy:all:free`, questionsData),
    markTopicOfflineReady(topicSlug, questionsData.length)
  ]);
}

// 4. User Attempts & Spaced Repetition Queue
export interface RevisionQueueItem {
  question_id: string;
  question_number: number;
  exam_name?: string;
  question_stem_ta: string;
  question_stem_en: string;
  correct_answer: string;
  selected_wrong_option: string;
  trap_type: string;
  mistake_explanation_ta: string;
  mistake_explanation_en: string;
  times_mistaken: number;
  last_attempted_at: string;
  mastered: boolean;
}

export async function recordMistakeToRevisionQueue(item: Omit<RevisionQueueItem, 'times_mistaken' | 'last_attempted_at' | 'mastered'>): Promise<void> {
  const existing = await getRevisionQueueItem(item.question_id);
  const updated: RevisionQueueItem = {
    ...item,
    times_mistaken: (existing?.times_mistaken || 0) + 1,
    last_attempted_at: new Date().toISOString(),
    mastered: false
  };

  memCache.set(`rev:${item.question_id}`, updated);
  try {
    const db = getDb();
    if (db) {
      await (await db).put('revision_queue', updated);
    }
  } catch (err) {
    console.warn('IndexedDB revision queue save failed', err);
  }
}

export async function markQuestionMastered(questionId: string): Promise<void> {
  const item = await getRevisionQueueItem(questionId);
  if (!item) return;
  item.mastered = true;
  memCache.set(`rev:${questionId}`, item);
  try {
    const db = getDb();
    if (db) {
      await (await db).put('revision_queue', item);
    }
  } catch (err) {
    console.warn('IndexedDB update failed', err);
  }
}

export async function getRevisionQueueItem(questionId: string): Promise<RevisionQueueItem | null> {
  try {
    const db = getDb();
    if (db) {
      return (await (await db).get('revision_queue', questionId)) || null;
    }
  } catch (err) {
    console.warn('IndexedDB read failed', err);
  }
  return memCache.get(`rev:${questionId}`) || null;
}

export async function getAllRevisionItems(): Promise<RevisionQueueItem[]> {
  try {
    const db = getDb();
    if (db) {
      return await (await db).getAll('revision_queue');
    }
  } catch (err) {
    console.warn('IndexedDB getAll failed', err);
  }
  return Array.from(memCache.values()).filter(v => v.question_id);
}
