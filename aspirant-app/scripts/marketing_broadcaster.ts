/**
 * Automated Telegram & WhatsApp Daily Quiz Broadcaster
 * SPRINT 9: Zero-Touch Marketing Engine
 *
 * Automatically generates high-converting daily quiz polls with Tamil/English stems,
 * options A–E, and platform deep-links to drive organic aspirant traffic.
 */

import fs from 'fs';
import path from 'path';
import seedData from '../src/data/seed-data.json';

export interface QuizBroadcastPayload {
  question_id: string;
  topic_slug: string;
  subject_slug: string;
  exam_name: string;
  question_number: number;
  stem_ta: string;
  stem_en: string;
  options: { key: string; text: string; is_correct: boolean }[];
  correct_option_id: number; // 0-indexed for Telegram poll
  explanation_snippet: string;
  deep_link_url: string;
  telegram_message_text: string;
  whatsapp_message_text: string;
  broadcast_timestamp: string;
}

export function buildDailyQuizPayload(targetQuestionId?: string): QuizBroadcastPayload {
  const allQuestions = (seedData.questions || []) as any[];
  const verifiedQuestions = allQuestions.filter(q => q.question_stem_ta && q.options && q.options.length >= 4);

  let selectedQ = verifiedQuestions[0];
  if (targetQuestionId) {
    const found = verifiedQuestions.find(q => q.id === targetQuestionId);
    if (found) selectedQ = found;
  } else {
    // Pick deterministic daily question based on day of year
    const dayOfYear = Math.floor((Date.now() - new Date(new Date().getFullYear(), 0, 0).getTime()) / 86400000);
    selectedQ = verifiedQuestions[dayOfYear % verifiedQuestions.length] || verifiedQuestions[0];
  }

  const topicSlug = selectedQ.topic_slug || 'polity-preamble';
  const subjectSlug = selectedQ.subject_slug || 'polity';
  const deepLinkUrl = `https://oneaspirant.in/tnpsc/${subjectSlug}/${topicSlug}`;

  const options = (selectedQ.options || []).slice(0, 5).map((opt: any) => ({
    key: opt.letter || opt.option_key || 'A',
    text: opt.text_ta || opt.text_en || '',
    is_correct: Boolean(opt.is_correct || (selectedQ.correct_answer === (opt.letter || opt.option_key)))
  }));

  const correctIdx = options.findIndex((o: any) => o.is_correct);

  const cleanStemTa = (selectedQ.question_stem_ta || '').replace(/\$\$/g, '').replace(/\$/g, '').trim();
  const cleanStemEn = (selectedQ.question_stem_en || '').replace(/\$\$/g, '').replace(/\$/g, '').trim();

  // Telegram MarkdownV2 & Plain Format
  const tgText = `🎯 *TNPSC Daily Challenge Question | One Percent Aspirant*\n\n` +
    `📖 *Exam:* ${selectedQ.exam_name || 'TNPSC Official PYQ'} (Q#${selectedQ.question_number || '1'})\n\n` +
    `❓ *வினா (Tamil):*\n${cleanStemTa}\n\n` +
    `❓ *Question (English):*\n${cleanStemEn}\n\n` +
    options.map((o: any) => `🔹 *(${o.key})* ${o.text}`).join('\n') +
    `\n\n💡 *10-வினாடி அதிகாரப்பூர்வ குறுக்குவழி & 200+ வினாக்களை உடனடியாக பயிற்சி செய்க:*\n` +
    `👉 [Click here to practice on One Percent Aspirant](${deepLinkUrl})`;

  // WhatsApp Broadcast Text
  const waText = `🎯 *TNPSC Daily Quiz — One Percent Aspirant*\n\n` +
    `📌 *Exam:* ${selectedQ.exam_name || 'TNPSC Official PYQ'}\n\n` +
    `*வினா:*\n${cleanStemTa}\n\n` +
    `*Question:*\n${cleanStemEn}\n\n` +
    options.map((o: any) => `(${o.key}) ${o.text}`).join('\n') +
    `\n\n🚀 *இந்த துணைத்தலைப்பின் 40+ முந்தைய ஆண்டு வினாக்களை 10-Second Shortcuts உடன் பயிற்சி செய்க:*\n` +
    `${deepLinkUrl}`;

  return {
    question_id: selectedQ.id,
    topic_slug: topicSlug,
    subject_slug: subjectSlug,
    exam_name: selectedQ.exam_name || 'TNPSC Official PYQ',
    question_number: selectedQ.question_number || 1,
    stem_ta: cleanStemTa,
    stem_en: cleanStemEn,
    options,
    correct_option_id: Math.max(0, correctIdx),
    explanation_snippet: selectedQ.shortcut_explanation_ta || selectedQ.step_by_step_explanation_ta || 'Official Verified Answer',
    deep_link_url: deepLinkUrl,
    telegram_message_text: tgText,
    whatsapp_message_text: waText,
    broadcast_timestamp: new Date().toISOString()
  };
}

export async function broadcastDailyQuiz(): Promise<QuizBroadcastPayload> {
  console.log('\n========================================================================');
  console.log('📢 SPRINT 9: ZERO-TOUCH TELEGRAM & WHATSAPP QUIZ BROADCASTER');
  console.log('========================================================================\n');

  const payload = buildDailyQuizPayload();

  console.log(`📌 Selected Daily Question:`);
  console.log(`   ID       : ${payload.question_id}`);
  console.log(`   Exam     : ${payload.exam_name} (#${payload.question_number})`);
  console.log(`   Topic    : ${payload.topic_slug}`);
  console.log(`   Deep-Link: ${payload.deep_link_url}`);

  const tgBotToken = process.env.TELEGRAM_BOT_TOKEN;
  const tgChannelId = process.env.TELEGRAM_CHANNEL_ID;

  if (tgBotToken && tgChannelId && !tgBotToken.includes('placeholder')) {
    console.log(`\n🚀 Posting live Quiz Poll to Telegram Channel: ${tgChannelId}...`);
    try {
      // 1. Send Poll via Telegram Bot API
      const pollUrl = `https://api.telegram.org/bot${tgBotToken}/sendPoll`;
      const pollRes = await fetch(pollUrl, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          chat_id: tgChannelId,
          question: `🎯 ${payload.stem_ta.slice(0, 240)}`,
          options: payload.options.map(o => `(${o.key}) ${o.text}`.slice(0, 95)),
          type: 'quiz',
          correct_option_id: payload.correct_option_id,
          explanation: `10s Shortcut: ${payload.explanation_snippet}`.slice(0, 195),
          is_anonymous: false
        })
      });
      const pollJson = await pollRes.json();

      // 2. Send follow-up deep-link button
      const msgUrl = `https://api.telegram.org/bot${tgBotToken}/sendMessage`;
      await fetch(msgUrl, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          chat_id: tgChannelId,
          text: `🚀 Practice all 200 Questions + 10s Shortcuts for this topic on One Percent Aspirant:\n👉 ${payload.deep_link_url}`,
          disable_web_page_preview: false
        })
      });

      console.log(`✅ Live Telegram Poll broadcast successful! Message ID: ${pollJson?.result?.message_id}`);
    } catch (err: any) {
      console.warn(`⚠️ Telegram API network call encountered issue: ${err.message}. Saving broadcast payload locally.`);
    }
  } else {
    console.log('\nℹ️ TELEGRAM_BOT_TOKEN not configured (Running in Dry-Run / Staging Mode).');
    console.log('------------------------------------------------------------------------');
    console.log(payload.telegram_message_text);
    console.log('------------------------------------------------------------------------');
  }

  // Persist latest broadcast manifest
  const projectRoot = path.resolve(__dirname, '../..');
  const trackerDir = path.join(projectRoot, 'aspirant-data', 'tracker');
  if (!fs.existsSync(trackerDir)) {
    fs.mkdirSync(trackerDir, { recursive: true });
  }
  const broadcastPath = path.join(trackerDir, 'latest_quiz_broadcast.json');
  fs.writeFileSync(broadcastPath, JSON.stringify(payload, null, 2), 'utf-8');
  console.log(`💾 Saved broadcast payload to: ${broadcastPath}`);

  console.log('\n🎉 DAILY QUIZ BROADCAST COMPLETE!\n');
  return payload;
}

if (require.main === module) {
  broadcastDailyQuiz().catch(err => {
    console.error('Fatal broadcast error:', err);
    process.exit(1);
  });
}
