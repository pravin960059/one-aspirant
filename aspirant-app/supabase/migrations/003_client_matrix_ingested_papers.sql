--
-- SPRINT 7: Client PYQ Matrix Ingested Papers & 1:1 Syllabus Structure
-- Generated: 2026-12-09T17:23:39.686Z
-- Deterministic UUIDv5 idempotent upsert migration
--

-- 1. UPSERT SUBJECTS
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('dbc571eb-d82f-596a-92de-e24155ab607d', 'general-tamil', 'General Tamil', 'பொதுத் தமிழ்', 'book-open', 1)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('45fa9d44-512f-5eed-ae41-e014c0be1e51', 'general-science', 'General Science', 'பொது அறிவியல்', 'atom', 2)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('15ceea10-aa7c-58ec-83df-9198ca559844', 'geography', 'Geography', 'புவியியல்', 'globe-2', 3)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('4f8b88c6-c924-5092-a0c4-9cb24f5d0ebd', 'inm', 'Indian National Movement (INM)', 'இந்திய தேசிய இயக்கம்', 'flag', 4)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('a236603c-9b0b-5cd9-a958-0463231e4a88', 'polity', 'Indian Polity', 'இந்திய ஆட்சியியல்', 'landmark', 5)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('55e406fa-aa97-5c60-896a-e04aadc36e84', 'tn-admin', 'TN Administration', 'தமிழக நிர்வாகம்', 'building-2', 6)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('8742b21e-edb6-554f-b189-4ea1d936d0f8', 'economics', 'Indian Economy', 'இந்தியப் பொருளாதாரம்', 'trending-up', 7)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('fb99b333-3b21-5d2d-829d-6dbf307a9825', 'tn-culture', 'TN History & Culture', 'தமிழ்நாட்டின் வரலாறு, மரபு மற்றும் பண்பாடு', 'scroll', 8)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('ac58aa1a-c9d0-52ce-9952-84de649e41c7', 'tn-history', 'TN Socio-Political Movements', 'தமிழ்நாட்டு வரலாறு மற்றும் சமூக இயக்கங்கள்', 'users-2', 9)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('1f104fe6-2af1-5027-abc6-037a79baa813', 'aptitude', 'Aptitude & Mental Ability', 'திறனறிவும் மனக்கணக்கும் (கணிதம்)', 'calculator', 10)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;
INSERT INTO public.subjects (id, slug, name_en, name_ta, icon_name, display_order)
VALUES ('5faef0a5-5bef-5af7-b4cc-9dfefcd6eb3e', 'reasoning', 'Logical Reasoning', 'தர்க்க அறிவு மற்றும் பகுப்பாய்வு', 'brain', 11)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_ta = EXCLUDED.name_ta,
  icon_name = EXCLUDED.icon_name,
  display_order = EXCLUDED.display_order;

-- 2. UPSERT SYLLABUS TOPICS (Mirrored from Client PYQ Sheet)
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('82def11d-038b-5afe-bbb4-642d252cf785', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkanam', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'tamil-ilakkanam-root-words', 'Root Words & Verb Conjugation', 'வேர்ச்சொல்லை தேர்வு செய்தல் & வினைமுற்று', '[6,7,8,9,10]'::int[], 1)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('04fd98e4-3eb2-5cbb-81fa-a264c1bea968', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkanam', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'tamil-ilakkanam-sentence-types', 'Sentence Types & Transformations', 'எவ்வகைத் தொடர் & வாக்கிய அமைப்பை கண்டறிதல்', '[7,8,9,10]'::int[], 2)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('2312b683-10e7-5e92-b88c-b324d56b1f81', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkanam', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'tamil-ilakkanam-sandhi', 'Sandhi Rules, Separation & Combination', 'பிரித்தெழுதுக & சந்திப்பிழை நீக்குதல்', '[6,7,8,9,10]'::int[], 3)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('13d70ff1-2431-566f-b8ed-17e56a11f17c', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkanam', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'tamil-ilakkanam-prosody', 'Alliteration & Rhyme (Monai, Ethugai, Iyaibu)', 'மோனை, எதுகை, இயைபு தொடைகள்', '[6,7,8,9,10]'::int[], 4)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('ba1e53c4-ed78-554a-8090-b74b6ba41f86', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkanam', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'tamil-ilakkanam-alphabetical-order', 'Alphabetical Ordering & Vocabulary', 'அகரவரிசைப்படுத்துதல் & சொல் பொருள்', '[6,7,8,9,10]'::int[], 5)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('336bc3f6-00a1-5945-9d51-ecd0324fc7e2', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkanam', 'Grammar (Ilakkanam)', 'பகுதி (அ) - இலக்கணம்', 'tamil-ilakkanam-single-letter-words', 'Single Letter Words & Homophones', 'ஓரெழுத்து ஒருமொழி & ஒலி வேறுபாடு', '[7,8,9,10]'::int[], 6)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('df12ed08-0c1e-549c-9781-fbd9361e9469', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkiyam', 'Literature (Ilakkiyam)', 'பகுதி (ஆ) - இலக்கியம்', 'tamil-ilakkiyam-thirukkural', 'Thirukkural', 'திருக்குறள் தொடர்பான செய்திகள் & மேற்கோள்கள்', '[6,7,8,9,10]'::int[], 7)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('10f33552-1e99-5e8f-afb6-b836386d81bc', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkiyam', 'Literature (Ilakkiyam)', 'பகுதி (ஆ) - இலக்கியம்', 'tamil-ilakkiyam-pathinenkeelkanakku', 'Eighteen Lesser Texts (Pathinenkeelkanakku)', 'பதினெண்கீழ்க்கணக்கு நூல்கள் (நாலடியார், திரிகடுகம், இன்னா நாற்பது)', '[6,7,8,9,10]'::int[], 8)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('93be5162-d6bc-5a0b-85e4-fb5594ab1361', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkiyam', 'Literature (Ilakkiyam)', 'பகுதி (ஆ) - இலக்கியம்', 'tamil-ilakkiyam-sangam-literature', 'Ten Idylls & Eight Anthologies (Sangam Literature)', 'பத்துப்பாட்டு & எட்டுத்தொகை (புறநானூறு, அகநானூறு, குறுந்தொகை)', '[8,9,10]'::int[], 9)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('6c81c41f-45c7-5e6e-90e3-1ab4af53a91c', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkiyam', 'Literature (Ilakkiyam)', 'பகுதி (ஆ) - இலக்கியம்', 'tamil-ilakkiyam-major-epics', 'Twin Epics & Major Epics (Silappathikaram & Manimekalai)', 'ஐம்பெருங்காப்பியங்கள் & ஐஞ்சிறுங்காப்பியங்கள்', '[8,9,10]'::int[], 10)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('504849cf-6581-5d4f-b7d1-4f4d33f4fced', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-ilakkiyam', 'Literature (Ilakkiyam)', 'பகுதி (ஆ) - இலக்கியம்', 'tamil-ilakkiyam-devotional', 'Devotional Literature (Thevaram, Thiruvasagam, Divya Prabandham)', 'பக்தி இலக்கியம் (தேவாரம், திருவாசகம், நாலாயிர திவ்வியப் பிரபந்தம்)', '[7,8,9]'::int[], 11)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('4a049c6e-7921-5efe-a43c-07a3ed5949fa', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-scholars', 'Tamil Scholars & Services to Tamil', 'பகுதி (இ) - தமிழ் அறிஞர்களும் தமிழ்த் தொண்டும்', 'tamil-scholars-modern-poets', 'Bharathiyar, Bharathidasan & Namakkal Kavignar', 'பாரதியார், பாரதிதாசன், நாமக்கல் கவிஞர்', '[6,7,8,9,10]'::int[], 12)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('2ab6b5e0-21ef-5a4b-a432-07a7d51a0423', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-scholars', 'Tamil Scholars & Services to Tamil', 'பகுதி (இ) - தமிழ் அறிஞர்களும் தமிழ்த் தொண்டும்', 'tamil-scholars-foreign-contributors', 'Foreign Scholars (G.U. Pope, Veeramamunivar, Caldwell)', 'ஜி.யு. போப், வீரமாமுனிவர், கால்டுவெல் தமிழ்த்தொண்டு', '[7,8,9,10]'::int[], 13)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('17970263-213f-52d0-bbc9-996ae9f8750d', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-scholars', 'Tamil Scholars & Services to Tamil', 'பகுதி (இ) - தமிழ் அறிஞர்களும் தமிழ்த் தொண்டும்', 'tamil-scholars-reformers-prose', 'Social Reformers & Tamil Prose (Periyar, Anna, Ambedkar)', 'பெரியார், அண்ணா, அம்பேத்கார் மற்றும் உரைநடை வளர்ச்சி', '[8,9,10]'::int[], 14)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('5a3eb4e2-97ee-5a7c-91ae-5ba65ddf3f05', 'dbc571eb-d82f-596a-92de-e24155ab607d', 'tamil-scholars', 'Tamil Scholars & Services to Tamil', 'பகுதி (இ) - தமிழ் அறிஞர்களும் தமிழ்த் தொண்டும்', 'tamil-scholars-arts-drama', 'Tamil Drama, Cinema & Folk Arts', 'நாடகக்கலை, திரைப்படக்கலை & நாட்டுப்புறக்கலைகள்', '[7,8,9,10]'::int[], 15)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('dacd94ff-e338-5f6f-94e6-bc2c702d3bde', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-physics', 'Physics & Scientific Laws', 'இயற்பியல் விதிகள் மற்றும் பயன்பாடுகள்', 'science-physics-measurements-units', 'Nature of Universe, Measurements & Units', 'அளவீடுகள், அலகுகள் மற்றும் பிரபஞ்சத்தின் கட்டமைப்பு', '[6,7,8,9,10]'::int[], 16)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('154a581b-1f4b-576d-8c7a-e0bc38c9d0f9', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-physics', 'Physics & Scientific Laws', 'இயற்பியல் விதிகள் மற்றும் பயன்பாடுகள்', 'science-physics-mechanics-motion', 'Mechanics, Laws of Motion & Gravitation', 'விசையியல், இயக்க விதிகள் மற்றும் ஈர்ப்பு', '[8,9,10]'::int[], 17)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('42aa1dae-82ab-5e1b-b7c0-6cc667005374', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-physics', 'Physics & Scientific Laws', 'இயற்பியல் விதிகள் மற்றும் பயன்பாடுகள்', 'science-physics-electricity-magnetism', 'Electricity, Magnetism & Electronics', 'மின்னியல், காந்தவியல் மற்றும் மின்னணுவியல்', '[7,8,9,10]'::int[], 18)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('55155e51-f226-5544-b729-dd25122afdf9', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-physics', 'Physics & Scientific Laws', 'இயற்பியல் விதிகள் மற்றும் பயன்பாடுகள்', 'science-physics-optics-sound', 'Optics, Sound & Doppler Effect', 'ஒளியியல், ஒலியியல் மற்றும் டாப்ளர் விளைவு', '[8,9,10]'::int[], 19)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('73ef176f-a9da-52f1-814f-bb80d1ab4067', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-physics', 'Physics & Scientific Laws', 'இயற்பியல் விதிகள் மற்றும் பயன்பாடுகள்', 'science-physics-heat-nuclear', 'Heat, Thermodynamics & Nuclear Physics', 'வெப்பவியல் மற்றும் அணுக்கரு இயற்பியல்', '[7,8,9,10]'::int[], 20)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('34eb7f90-1e73-5327-846a-382999f9f46d', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-chemistry', 'Chemistry', 'வேதியியல்', 'science-chemistry-acids-bases-salts', 'Elements, Compounds, Acids, Bases & Salts', 'தனிமங்கள், சேர்மங்கள், அமிலங்கள், காரங்கள் மற்றும் உப்புகள்', '[7,8,9,10]'::int[], 21)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('df314c87-e451-5452-9125-07e7afc181d3', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-chemistry', 'Chemistry', 'வேதியியல்', 'science-chemistry-periodic-classification', 'Periodic Classification & Chemical Bonding', 'தனிம வரிசை வகைப்பாடு மற்றும் வேதிப்பிணைப்பு', '[8,9,10]'::int[], 22)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('6576107d-a733-5f6f-9823-735d06b4f627', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-chemistry', 'Chemistry', 'வேதியியல்', 'science-chemistry-carbon-polymers', 'Carbon, Organic Chemistry & Polymers', 'கார்பன், கரிம வேதியியல் மற்றும் பலபடிகள்', '[9,10]'::int[], 23)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('105ca697-69bb-5d9c-82a0-5923d966014b', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-chemistry', 'Chemistry', 'வேதியியல்', 'science-chemistry-daily-fertilizers', 'Fertilizers, Pesticides & Daily Chemistry', 'உரங்கள், பூச்சிக்கொல்லிகள் மற்றும் அன்றாட வேதியியல்', '[7,8,9,10]'::int[], 24)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('4e89272a-500c-5913-99b7-e36db8674375', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-biology', 'Biology & Ecology', 'உயிரியல் மற்றும் சூழ்நிலையியல்', 'science-biology-cell-genetics', 'Cell Biology, Genetics & Evolution', 'செல் உயிரியல், மரபியல் மற்றும் பரிணாமம்', '[7,8,9,10]'::int[], 25)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('97f9cd8b-bb6e-5163-a282-190df95a4153', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-biology', 'Biology & Ecology', 'உயிரியல் மற்றும் சூழ்நிலையியல்', 'science-biology-human-physiology', 'Human Physiology, Nervous System & Organs', 'மனித உடலியங்கியல், நரம்பு மண்டலம் மற்றும் உறுப்பு மண்டலங்கள்', '[8,9,10]'::int[], 26)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('b16fdf57-bc23-5371-95ae-81d4a3d2b266', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-biology', 'Biology & Ecology', 'உயிரியல் மற்றும் சூழ்நிலையியல்', 'science-biology-nutrition-health-diseases', 'Nutrition, Health, Diseases & Immunity', 'ஊட்டச்சத்து, உடல்நலம், நோய்கள் மற்றும் நோய் எதிர்ப்பு', '[6,7,8,9,10]'::int[], 27)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('94034792-ead9-57f9-9483-f37db9ac47bb', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-biology', 'Biology & Ecology', 'உயிரியல் மற்றும் சூழ்நிலையியல்', 'science-biology-plant-physiology', 'Plant Physiology & Photosynthesis', 'தாவர உடலியங்கியல் மற்றும் ஒளிச்சேர்க்கை', '[7,8,9,10]'::int[], 28)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('762b66d8-8328-5d48-a0e7-cdb339e87a69', '45fa9d44-512f-5eed-ae41-e014c0be1e51', 'science-biology', 'Biology & Ecology', 'உயிரியல் மற்றும் சூழ்நிலையியல்', 'science-biology-ecology-environment', 'Ecology, Biodiversity & Environmental Management', 'சுற்றுச்சூழல், பல்லுயிர் பெருக்கம் மற்றும் சுற்றுச்சூழல் மேலாண்மை', '[6,7,8,9,10]'::int[], 29)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('499baa8b-0996-5671-b554-e04b586b5f5a', '15ceea10-aa7c-58ec-83df-9198ca559844', 'geography-physical', 'Physical Geography & Climate', 'இயற்கை அமைவிடங்கள் மற்றும் காலநிலைகள்', 'geography-solar-system-earth', 'Solar System, Universe & Earth Structure', 'சூரிய குடும்பம், பேரண்டம் மற்றும் புவி அமைப்பு', '[6,7,8,9]'::int[], 30)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('5f2fc5a4-da6e-5639-8d70-946f327c5a08', '15ceea10-aa7c-58ec-83df-9198ca559844', 'geography-physical', 'Physical Geography & Climate', 'இயற்கை அமைவிடங்கள் மற்றும் காலநிலைகள்', 'geography-physiography-india-tn', 'Physiography of India & Tamil Nadu', 'இந்தியா மற்றும் தமிழ்நாட்டின் நிலத்தோற்றங்கள்', '[8,9,10]'::int[], 31)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('c0599a6e-700c-5a76-94f6-6742a6f9b5b4', '15ceea10-aa7c-58ec-83df-9198ca559844', 'geography-physical', 'Physical Geography & Climate', 'இயற்கை அமைவிடங்கள் மற்றும் காலநிலைகள்', 'geography-monsoon-climate', 'Monsoon, Rainfall & Climate', 'பருவமழை, மழைப்பொழிவு மற்றும் காலநிலை', '[8,9,10]'::int[], 32)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('a4d78a09-0781-5748-994a-57389b016615', '15ceea10-aa7c-58ec-83df-9198ca559844', 'geography-physical', 'Physical Geography & Climate', 'இயற்கை அமைவிடங்கள் மற்றும் காலநிலைகள்', 'geography-rivers-water-resources', 'Water Resources & Rivers of India and TN', 'நீர்வளங்கள் மற்றும் ஆறுகள்', '[7,8,9,10]'::int[], 33)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('a37b0c5b-a38d-5b57-8888-3347a1e95944', '15ceea10-aa7c-58ec-83df-9198ca559844', 'geography-resources', 'Resources, Transport & Demography', 'வளங்கள், போக்குவரத்து மற்றும் மக்கள்தொகை', 'geography-soil-minerals-resources', 'Soil, Minerals, Energy & Natural Resources', 'மண், கனிமங்கள், ஆற்றல் மற்றும் இயற்கை வளங்கள்', '[7,8,9,10]'::int[], 34)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('fb392f5b-b826-56e6-a80f-244aef06fa73', '15ceea10-aa7c-58ec-83df-9198ca559844', 'geography-resources', 'Resources, Transport & Demography', 'வளங்கள், போக்குவரத்து மற்றும் மக்கள்தொகை', 'geography-agriculture-crops', 'Agriculture Patterns & Crops', 'வேளாண்மை முறைகள் மற்றும் பயிர்கள்', '[8,9,10]'::int[], 35)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('16952545-2a4c-5a55-9b1d-e994fcd67b85', '15ceea10-aa7c-58ec-83df-9198ca559844', 'geography-resources', 'Resources, Transport & Demography', 'வளங்கள், போக்குவரத்து மற்றும் மக்கள்தொகை', 'geography-transport-trade', 'Transport, Communication & Trade', 'போக்குவரத்து, தகவல் தொடர்பு மற்றும் வர்த்தகம்', '[8,9,10]'::int[], 36)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('c53bb5d6-f02f-537b-8871-17f703d96400', '15ceea10-aa7c-58ec-83df-9198ca559844', 'geography-resources', 'Resources, Transport & Demography', 'வளங்கள், போக்குவரத்து மற்றும் மக்கள்தொகை', 'geography-population-demography', 'Population Density & Demography', 'மக்கள்தொகை அடர்த்தி மற்றும் பரவல்', '[8,9,10]'::int[], 37)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('dbc96ae6-749c-506d-af14-dd46bbc77771', '4f8b88c6-c924-5092-a0c4-9cb24f5d0ebd', 'inm-freedom-struggle', 'Freedom Struggle & National Leaders', 'விடுதலைப் போராட்டமும் தேசியத் தலைவர்களும்', 'inm-early-uprisings-revolts', 'Early Uprisings (1806 Vellore, 1857 Revolt)', 'ஆரம்பகால கிளர்ச்சிகள் (வேலூர் சிப்பாய் புரட்சி, 1857 பெரும் புரட்சி)', '[8,10]'::int[], 38)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('2b2c5e7e-ddf6-51cb-a080-93660ac758aa', '4f8b88c6-c924-5092-a0c4-9cb24f5d0ebd', 'inm-freedom-struggle', 'Freedom Struggle & National Leaders', 'விடுதலைப் போராட்டமும் தேசியத் தலைவர்களும்', 'inm-inc-moderates-extremists', 'Indian National Congress & Moderate/Extremist Era', 'இந்திய தேசிய காங்கிரஸ், மிதவாதிகள் மற்றும் தீவிரவாதிகள்', '[8,10]'::int[], 39)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('37f6fa27-dd22-5563-88a0-9493c3ba5a99', '4f8b88c6-c924-5092-a0c4-9cb24f5d0ebd', 'inm-freedom-struggle', 'Freedom Struggle & National Leaders', 'விடுதலைப் போராட்டமும் தேசியத் தலைவர்களும்', 'inm-gandhian-era-movements', 'Gandhian Era & Mass Movements (Non-Cooperation, Civil Disobedience, Quit India)', 'காந்திய சகாப்தம் மற்றும் மக்கள் இயக்கங்கள்', '[8,10]'::int[], 40)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('8e8ada1d-4ecc-5749-beac-8ac8dfd2f227', '4f8b88c6-c924-5092-a0c4-9cb24f5d0ebd', 'inm-freedom-struggle', 'Freedom Struggle & National Leaders', 'விடுதலைப் போராட்டமும் தேசியத் தலைவர்களும்', 'inm-national-leaders', 'National Leaders (Bhagat Singh, Subhas Bose, Patel, Nehru, Ambedkar)', 'தேசியத் தலைவர்கள் (பகத் சிங், போஸ், படேல், நேரு, அம்பேத்கர்)', '[8,9,10]'::int[], 41)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('80473b48-98b5-5684-babf-2fc403476323', '4f8b88c6-c924-5092-a0c4-9cb24f5d0ebd', 'inm-freedom-struggle', 'Freedom Struggle & National Leaders', 'விடுதலைப் போராட்டமும் தேசியத் தலைவர்களும்', 'inm-tamilnadu-freedom-struggle', 'Role of Tamil Nadu in Freedom Movement (VOC, Bharathi, Rajaji, Kamaraj)', 'விடுதலைப் போராட்டத்தில் தமிழ்நாட்டின் பங்கு (வ.உ.சி, பாரதி, ராஜாஜி, காமராஜர்)', '[8,10]'::int[], 42)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('d648deec-0307-5c66-8c03-ccad3b7d75d3', 'a236603c-9b0b-5cd9-a958-0463231e4a88', 'polity-constitutional-framework', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'polity-constitutional-laws', 'Constitutional Laws & Historical Background', 'அரசியலமைப்பு சட்டங்கள் மற்றும் வரலாற்றுப் பின்னணி', '[8,9,10]'::int[], 43)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('e76f988e-c52e-5992-b260-0ff85068b77c', 'a236603c-9b0b-5cd9-a958-0463231e4a88', 'polity-constitutional-framework', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'polity-making-of-constitution', 'Making of the Constitution & Constituent Assembly', 'அரசியலமைப்பு உருவாக்கம் & அரசியல் நிர்ணய சபை', '[8,9,10]'::int[], 44)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('abe1436c-1fed-570d-9534-9328f34df247', 'a236603c-9b0b-5cd9-a958-0463231e4a88', 'polity-constitutional-framework', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'polity-preamble', 'Preamble to the Constitution', 'அரசியலமைப்பின் முகப்புரை', '[8,9,10]'::int[], 45)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('446b47a4-4180-54cd-8fcd-96668153f2f4', 'a236603c-9b0b-5cd9-a958-0463231e4a88', 'polity-constitutional-framework', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'polity-union-territories', 'Union & its Territories & Reorganization', 'இந்திய ஒன்றியம் மற்றும் அதன் நிலப்பரப்பு', '[9,10]'::int[], 46)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('91860720-87dc-564f-8a42-8dd25e3acb1c', 'a236603c-9b0b-5cd9-a958-0463231e4a88', 'polity-constitutional-framework', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'polity-citizenship', 'Citizenship (Articles 5-11)', 'குடியுரிமை (சரத்துகள் 5-11)', '[8,9,10]'::int[], 47)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('8601c84c-e215-571d-9df9-f2ae4c8e29e6', 'a236603c-9b0b-5cd9-a958-0463231e4a88', 'polity-constitutional-framework', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'polity-fundamental-rights', 'Fundamental Rights (Articles 12-35)', 'அடிப்படை உரிமைகள் (சரத்துகள் 12-35)', '[8,9,10]'::int[], 48)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('a81e1186-ad12-5c81-8f48-0666f98b464b', 'a236603c-9b0b-5cd9-a958-0463231e4a88', 'polity-constitutional-framework', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'polity-dpsp', 'Directive Principles of State Policy (DPSP, Articles 36-51)', 'அரசு வழிகாட்டு நெறிமுறைகள் (சரத்துகள் 36-51)', '[8,9,10]'::int[], 49)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;
INSERT INTO public.syllabus_topics (id, subject_id, chapter_slug, chapter_title_en, chapter_title_ta, topic_slug, title_en, title_ta, samacheer_classes, display_order)
VALUES ('6c3c00f0-e21b-534d-99c1-373d9efa053b', 'a236603c-9b0b-5cd9-a958-0463231e4a88', 'polity-constitutional-framework', 'Constitutional Framework & Principles', 'அரசியலமைப்பு கட்டமைப்பு மற்றும் கோட்பாடுகள்', 'polity-fundamental-duties', 'Fundamental Duties (Article 51A)', 'அடிப்படைக் கடமைகள் (சரத்து 51A)', '[8,9,10]'::int[], 50)
ON CONFLICT (topic_slug) DO UPDATE SET
  title_en = EXCLUDED.title_en,
  title_ta = EXCLUDED.title_ta;

-- 3. UPSERT SAMPLE QUESTIONS (Deterministic ID on Conflict Do Update)
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('81094eeb-5941-5edb-928a-48151c70e9f8', 'wisdom_pyq_2020_2023', 'TNPSC PYQ (2020-2023)', 1, 'polity-preamble', 'polity', 'easy', 1, 'undefined', false, NULL, 'கூற்று மற்றும் காரணம்:
கூற்று [A]: அரசியலமைப்பின் முன்னுரை முகப்புரை ஆகும்.
காரணம் [R]: அதன்படி, இந்தியா ஒரு இறையாண்மை, சமதர்ம, மதச்சார்பற்ற, மக்களாட்சி, குடியரசு ஆகும்.', 'Reason and Assertion type:
Assertion [A]: The preface of the Constitution is the preamble.
Reason [R]: According to it, India is a sovereign, socialist, secular, democratic republic.', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('5a7db387-4a8a-5b83-938c-174164a4c2de', 'wisdom_pyq_2020_2023', 'TNPSC PYQ (2020-2023)', 2, 'polity-preamble', 'polity', 'easy', 1, 'undefined', false, NULL, 'இந்திய அரசியலமைப்பில் ''மதச்சார்பற்ற அரசு'' என்பதன் பொருள்:
(1) அரசு அனைத்து மதங்களையும் சமமாகப் பாதுகாக்கிறது
(2) அரசு எந்த மதத்தையும் அரசு மதமாக ஆதரிக்காது
(3) மதச்சார்பின்மை இந்திய அரசியலமைப்பின் அடிப்படைக் கட்டமைப்பாகும்
(4) அரசு அனைத்து மதங்களையும் புறக்கணிக்கிறது', 'In Indian Constitution ''Secular State'' means:
(1) State protects all religions equally
(2) State shall not uphold any religion as the State religion
(3) Secularism is the basic structure of the Indian Constitution
(4) State neglects all religions', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('74a79b15-43da-57f4-b34d-05e6e4637fb3', 'wisdom_pyq_2020_2023', 'TNPSC PYQ (2020-2023)', 3, 'polity-preamble', 'polity', 'easy', 1, 'undefined', false, NULL, 'இந்திய அரசியலமைப்பின் முகப்புரையில் "மதச்சார்பற்ற" (Secular) என்ற சொல் எந்த சட்டத்திருத்தத்தின்படி சேர்க்கப்பட்டது?', 'The word "Secular" added to the Preamble of Indian Constitution is according to which of the following Amendments?', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('dfc53aed-0920-5998-9720-30030bdee49f', 'wisdom_pyq_2020_2023', 'TNPSC PYQ (2020-2023)', 4, 'polity-preamble', 'polity', 'easy', 1, 'undefined', false, NULL, 'இந்திய அரசியலமைப்பு முகப்புரையில் உள்ள ''சகோதரத்துவம்'' என்ற சொல் குறித்த சரியான கூற்று(கள்) எவை?
(a) இது பிராந்தியவாதத்திற்கு இடமளிக்காது
(b) இது வகுப்புவாதத்திற்கு இடமளிக்கும்
(c) இது சாதியத்திற்கு இடமளிக்காது', 'Regarding the word ''Fraternity'' in the Preamble of the Indian Constitution, choose the correct statement(s):
(a) It leaves no room for regionalism
(b) It leaves room for communalism
(c) It leaves no room for casteism', 'A')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('84f35d2d-8ab4-5012-95a7-d37c08836f6a', 'wisdom_pyq_2020_2023', 'TNPSC PYQ (2020-2023)', 5, 'polity-preamble', 'polity', 'easy', 1, 'undefined', false, NULL, 'பொருத்துக:
(a) அரசியல் ஜாதகம் - 1. கே.எம். முன்ஷி
(b) அரசியலமைப்பின் திறவுகோல் - 2. எர்னஸ்ட் பார்க்கர்
(c) அரசியலமைப்பின் ஆன்மா - 3. தாகுர்தாஸ் பார்கவா
(d) அரசியலமைப்பின் அடையாள அட்டை - 4. என்.ஏ. பல்கிவாலா', 'Match the following:
(a) Political Horoscope - 1. K.M. Munshi
(b) Keynote to the Constitution - 2. Ernest Barker
(c) Soul of the Constitution - 3. Thakurdas Bhargava
(d) Identity Card of the Constitution - 4. N.A. Palkhivala', 'A')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('f7ee68d3-6f26-57e0-b664-ce7dd78b1874', 'wisdom_pyq_2020_2023', 'TNPSC PYQ (2020-2023)', 6, 'polity-preamble', 'polity', 'normal', 1, 'undefined', false, NULL, 'கேசவானந்த பாரதி வழக்கில் (1973) உச்சநீதிமன்றம் அறிவித்தது:
(i) முகப்புரை அரசியலமைப்பின் ஒரு பகுதி அல்ல
(ii) முகப்புரை அதிகாரத்தின் மூலமும் கட்டுப்பாட்டின் மூலமும் ஆகும்
(iii) முகப்புரை இந்திய அரசியலமைப்பின் ஒருங்கிணைந்த பகுதியாகும்', 'In the Kesavananda Bharati Case (1973), the Supreme Court declared that:
(i) The Preamble to the Constitution of India is not a part of the Constitution
(ii) The Preamble is a source of power and a source of limitation
(iii) The Preamble is an integral part of the Indian Constitution', 'C')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('1a602c8f-d5ac-5439-b5b7-59b748add254', 'wisdom_pyq_2020_2023', 'TNPSC PYQ (2020-2023)', 7, 'polity-preamble', 'polity', 'normal', 1, 'undefined', false, NULL, 'பொருத்துக:
(a) இறையாண்மை - 1. வெளிநாட்டுக் கட்டுப்பாடற்ற உயர்ந்த அதிகாரம்
(b) சமதர்மம் - 2. ஏற்றத்தாழ்வுகளை நீக்கும் சமூக மாற்றம்
(c) மதச்சார்பின்மை - 3. அனைத்து மதங்களுக்கும் சம மரியாதை
(d) மக்களாட்சி - 4. மக்களால் மக்களுக்காக மக்களே நடத்தும் ஆட்சி', 'Match the following:
(a) Sovereignty - 1. Supreme power free from external control
(b) Socialism - 2. Promoting social change to end inequalities
(c) Secularism - 3. Equal respect for all religions
(d) Democracy - 4. Government of the people, by the people, for the people', 'A')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('09364da5-7929-5640-a5bc-865f235b983a', 'wisdom_pyq_2020_2023', 'TNPSC PYQ (2020-2023)', 8, 'polity-preamble', 'polity', 'normal', 1, 'undefined', false, NULL, 'முகப்புரை குறித்த பின்வரும் கூற்றுகளைக் கவனியுங்கள்:
1. ஜவஹர்லால் நேரு இதனை "அரசியலமைப்பின் அடையாள அட்டை" என அழைத்தார்
2. இது அரசியலமைப்பின் அதிகார மூலத்தை வெளிப்படுத்துகிறது
3. இது இந்திய அரசின் தன்மையை வெளிப்படுத்துகிறது
4. இது இந்திய அரசியலமைப்பின் நோக்கங்களை வெளிப்படுத்துகிறது
கொடுக்கப்பட்ட கூற்றுகளில் எது தவறானது?', 'Consider the following statements about the Preamble:
1. Jawaharlal Nehru called it the "Identity Card of the Constitution"
2. It reveals the source of authority of the Constitution
3. It reveals the nature of Indian State
4. It reveals the objectives of the Indian Constitution
Which of the given statements is/are WRONG?', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('0243311b-7054-5966-b7a4-06f464d8c5cc', 'wisdom_pyq_2020_2023', 'TNPSC PYQ (2020-2023)', 9, 'polity-preamble', 'polity', 'normal', 1, 'undefined', false, NULL, 'நமது அரசியலமைப்பு முகப்புரையில் முக்கியத்துவம் அளிக்கப்பட்டுள்ள "சுதந்திரம், சமத்துவம், சகோதரத்துவம்" என்ற முழக்கங்கள் எந்தப் புரட்சியின் முழக்கங்களாகும்?', '"Liberty, Equality and Fraternity" are the slogans given importance in the Preamble of our Constitution. These were slogans of which Revolution?', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('04d101d1-3f9b-55c8-a95e-adf07708555a', 'wisdom_pyq_2020_2023', 'TNPSC PYQ (2020-2023)', 10, 'polity-preamble', 'polity', 'normal', 1, 'undefined', false, NULL, '1976-ஆம் ஆண்டில் முகப்புரை திருத்தப்பட்டு ______, ______ மற்றும் ______ ஆகிய சொற்கள் சேர்க்கப்பட்டன.', 'The Preamble was amended in 1976 to include the terms ______, ______ and ______.', 'C')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('2bb87738-628e-52d3-80a6-369326a218d7', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 1, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, '''வர'' என்ற வேர்ச்சொல்லின் வினைமுற்று', 'The finite verb form of the root word ''var''', 'A')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('408d0233-5746-52cf-92c8-752c9da14ab8', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 2, 'tamil-ilakkanam-sentence-types', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'ராமன் வந்தான் - எவ்வகைத் தொடர் என அறிந்து எழுது.', 'Identify the type of sentence: ''Raman came''.', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('a86a6547-5ea3-5c49-9b6e-0951455d7781', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 3, 'tamil-ilakkanam-prosody', 'general-tamil', 'medium', 1, 'mcq', false, NULL, 'ஓர் அடியுள் முதல், மூன்று, நாலாம் சீர்களில் முதலெழுத்து அளவொத்து நிற்க, இரண்டாம் எழுத்து ஒன்றிவரத் தொடுப்பது _______ எதுகை ஆகும்.', 'When the first letter of the first, third, and fourth feet in a line are in harmony, and the second letter rhymes, it is called a _______ rhyme.', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('86d7b81e-5964-5596-aa1e-70f3be626011', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 4, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'இச்சொல்லின் பொருள் நனைந்தலை உலகம்', 'The meaning of this word is ''wet world''', 'A')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('dbff401c-09f6-5cb6-8521-66e531384d6d', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 5, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'பழுமொழியினை நிறைய செய்க.
மரத்தை இலை காக்கும்', 'Complete the proverb. Leaves protect the tree.', 'C')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('df454dce-bfa1-5165-b5b8-12f76aee5475', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 6, 'tamil-ilakkanam-prosody', 'general-tamil', 'medium', 1, 'mcq', false, NULL, 'மோனைச் சொல்லைக் கண்டறி.
நந்தவனம் கண் திறந்தது
நற்றமிழ்ப் பூ எடுத்தது
பண்ணோடு பாடிசைத்துப்
பார் போற்ற வந்தாயோ!', 'Identify the alliterative word. Nandavanam opened its eyes, took Tamil flowers, with song and music, have you come to be praised by the world!', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('9e7c1f18-16d7-5662-8e82-4b65ce9df079', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 7, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'பொருத்தமான பொருளைத் தேர்வு செய்க.
''நெல்விோக்காய் மூட்டையைக் கொட்டினார் போல''', 'Choose the appropriate meaning. ''Like a man who poured out a sack of paddy''', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('ef981673-cc85-555d-84fc-ced6deffd9bc', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 8, 'tamil-ilakkanam-root-words', 'general-tamil', 'medium', 1, 'mcq', false, NULL, 'மீனாட்சி சுந்தரனார் தல புராணங்களைப் பாடுவதில் சிறந்தவர்.
(A) தல புராணங்கள் என்றால் என்ன?
(B) தல புராணங்கள் எத்தனை வகைப்படும்?
(C) மீனாட்சி சுந்தரனார் தல புராணங்களை எப்படிப் பாடினார்?
(D) தல புராணங்களைப் பாடுவதில் சிறந்தவர் யார்?
(E) விடை தெரியவில்லை', 'Meenakshi Sundaranar is a specialist in singing hymns about temples.
(A) What are temple hymns?
(B) How many types of temple hymns are there?
(C) How did Meenakshi Sundaranar sing temple hymns?
(D) Who is a specialist in singing temple hymns?
(E) Don''t know the answer', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('5ca47c2e-d8b3-5d3e-a873-0b76d894c92d', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 9, 'tamil-ilakkanam-root-words', 'general-tamil', 'medium', 1, 'mcq', false, NULL, 'செந்தமிழ் - இலக்கணக் குறிப்பு தருக.
(A) ஒன்றன் பால் வினைமுற்று விதி
(B) இரண்டாடம் வேற்றுமைத் தொகை
(C) பண்புத் தொகை
(D) வினையத் தொகை
(E) விடை தெரியவில்லை', 'Senthamizh - Give the grammatical note.
(A) Rule for singular gender verb
(B) Second case compound
(C) Quality compound
(D) Verb compound
(E) Don''t know the answer', 'C')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('62ad75d5-2271-55d1-97d9-e540578717be', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 10, 'tamil-ilakkanam-root-words', 'general-tamil', 'medium', 1, 'mcq', false, NULL, '''காவ்ய தரிசனம்'' எனும் வடமொழி நூலின் தமிழ் நூலாக அமைந்தது.
(A) மாறவளையாரை
(B) தண்டியலங்காரம்
(C) திவாகர நிகண்டு
(D) பிங்கல நிகண்டு
(E) விடை தெரியவில்லை', '''Kavya Darshanam'' is a Tamil translation of the Sanskrit work.
(A) Maravalaiyarai
(B) Thandiyalangaram
(C) Divakara Nikandu
(D) Pingala Nikandu
(E) Don''t know the answer', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('0156c351-6e69-5aa3-99cc-3de1affe6659', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 11, 'polity-making-of-constitution', 'polity', 'medium', 1, 'mcq', false, NULL, 'சொற்களை ஒழுங்குப்படுத்தி சொற்றொடர் ஆக்குக.
(A) வேந்தர்சேர்ந்து ஒழுகுவார் இதல்
(B) இகல்வேந்தர் சேர்ந்து ஒழுகு வார்
(C) இகல்சேர்ந்து வேந்தர் ஒழுகு
(D) வேந்தர்சேர்ந்து இதல் ஒழுகு
(E) விடை தெரியவில்லை', 'Arrange the words to form a sentence.
(A) Kings join and flow the beginning
(B) Enemies kings join and flow
(C) Enemies join kings flow
(D) Kings join the beginning flow
(E) Don''t know the answer', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('52549f68-725f-50e3-94d5-17c26f11c5be', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 12, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'மரபுப் பிழைகளை நீக்கி எழுதுக.
இல்லத்தின் அருகே புதிதாகக் கூரை போட்டனர்', 'Remove the traditional errors and write.
They thatched the house nearby.', 'A')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('26801dda-bc59-599b-a597-11df979d3810', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 13, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'பொருந்தாத சொல்லைக் கண்டறிக.', 'Find the unsuitable word.', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('0cbc7761-d7f5-5d29-934c-5e00d6532252', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 14, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'எதிர்ச்சொல் அறிதல் :
ஊக்கம்', 'Knowing the opposite word:
Inspiration', 'C')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('80924f67-0f16-58e0-baac-0176b7ae0441', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 15, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'பிரித்து எழுதுக :
''நீர்மழை'' என்பதைப் பிரித்து எழுதுக.', 'Separate and write:
Separate and write the word ''Neermozhi''.', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('06c2c905-e3ff-5405-85bf-8b82b6da8931', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 16, 'tamil-ilakkanam-prosody', 'general-tamil', 'medium', 1, 'mcq', false, NULL, 'பறவைகள் கோடியில் எக்குறிகளை அன்று ஈயில் நடமாடக் கோடியில் நும்பிற்கு அங்கு ஆக்காநடமாடக் கோடியில் நும்பிற்கு அன்று ஈயில்
- ஒப்படைவில் பயின்று வந்துள்ள மோனை

(A) இ D னை மோனை
(C) பொnப்பு மோனை
(E) டை தெளியவில்லை
(B) 2 மோனை
(D) 5 மோனை', 'Birds in the first line, in the second line, in the third line, in the fourth line -
Which type of alliteration is used in the given text?

(A) Initial alliteration
(C) Rhyming alliteration
(E) Not sure
(B) Second letter alliteration
(D) Fifth letter alliteration', 'C')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('ab9f6b25-d4f5-56be-b8a1-847a429bd648', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 17, 'tamil-ilakkanam-sentence-types', 'general-tamil', 'medium', 1, 'mcq', false, NULL, 'எவ்வகை வாக்கியம் என அறிக.

பக்கணைப் பற்க்கா

(A) செய்தி வாக்கியம்
(C) வினா வாக்கியம்
(E) டை தெளியவில்லை
(B) கட்டளை வாக்கியம்
(D) பிறவினை வாக்கியம்', 'Identify the type of sentence.

(A) Declarative sentence
(C) Interrogative sentence
(E) Not sure
(B) Imperative sentence
(D) Causative sentence', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('c7df8a97-ff90-5b87-87f7-530a9e1c27f7', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 18, 'tamil-ilakkanam-root-words', 'general-tamil', 'medium', 1, 'mcq', false, NULL, 'இமிழ்நிலை - இலக்கணக் குறிப்பு அறிக.

(A) பண்புத் தொகை
(C) வினையாலணயும் பெயர்
(E) டை தெளியவில்லை
(B) வினைத் தொகை
(D) வினையமுற்று', 'Identify the grammatical description of ''இமிழ்நிலை''.

(A) Adjectival compound
(C) Adverbial participle noun
(E) Not sure
(B) Verbal compound
(D) Finite verb', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('70703bad-ab32-5e91-9be6-20511f71854d', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 19, 'tamil-ilakkanam-root-words', 'general-tamil', 'medium', 1, 'mcq', false, NULL, 'மழ்ல்கை குபுள்எள் என்பது

(A) பண்பாகு பெயர்
(C) பொருளாகு பெயர்
(E) டை தெளியவில்லை
(B) தொழிற்பெயரகு பெயர்
(D) காலவாகு பெயர்', '''மழ்ல்கை குபுள்எள்'' is a type of:

(A) Metonymy (Substance noun)
(C) Metonymy (Object noun)
(E) Not sure
(B) Metonymy (Action noun)
(D) Metonymy (Time noun)', 'C')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('55f93a91-d3b0-538f-a305-21a45b8f0637', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 20, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'பயனிலலாத கனாநிகலத்திற்கு ஒப்பனவர்கள்', 'Who are the ones who are compared to a useless dream?', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('cba401cf-a370-5474-8f5d-2c6408d55d68', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 21, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'திருக்குறளின் வழியில் துப்படுபவர்', 'Who acts according to the principles of Thirukkural?', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('5b8f5986-65d3-5d46-9084-27ed00fc7685', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 22, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'நச்சுப் படாதவன் செயல்டும் நடுவனூறு', 'The action of one who is not poisoned and the middle ground', 'A')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('caac188c-05d3-551e-89ea-0cb32eb7a54e', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 23, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'கீழ்க்கண்டவற்றில் ஒன்றனையாளர் இயற்றிய நூல்', 'Which of the following is a book authored by Onranayar?', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('91857325-f874-5b83-962a-244ac86f348f', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 24, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'தரைமொழி - இலக்கணக் குறிப்பு வரைக.', 'Analyze the grammatical form of ''தரைமொழி''.', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('af589b93-292b-509f-bcf9-1c9aac7834be', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 25, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'புறநானூற்றின் சில பாடல்களை ஆங்கிலத்தில் மொழிபெயர்த்தவர் யார்?', 'Who translated some of the songs of Purananuru into English?', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('ed3371c6-ff7e-53bf-8cde-af46c4f796f2', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 26, 'polity-making-of-constitution', 'polity', 'easy', 1, 'mcq', false, NULL, '“வலவனொ வாவா வாருதிரி” – எனும் பாடல் வரி இடம் பெற்ற நூல்', '''Valavano Vaa Vaa Varuthiri'' - the poem containing this line is from which book?', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('e777b240-8020-519c-8cd5-4eaa21a631a5', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 27, 'tamil-ilakkanam-root-words', 'general-tamil', 'medium', 1, 'mcq', false, NULL, 'புறநானூறு - இந்நூலை The Four Hundred Songs of War and Wisdom : An Anthology of poems from Classical Tamil, the Purananuru என்னும் தலைப்பில் மொழிபெயர்த்தவர்', 'Who translated Purananuru under the title "The Four Hundred Songs of War and Wisdom: An Anthology of poems from Classical Tamil"?', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('b7338b47-a2a4-550d-aba6-ec04ecb0f08f', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 28, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'கிறிஸ்துவின் வருணனை அறிர்ந்த முன்னோர்', 'The ancestors who knew the description of Christ', 'A')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('e6e27a05-c66e-5aa4-8118-b0b3624a4b2b', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 29, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'தேம்பாவணியின் பாதிடைத் தலைவன் யார்?', 'Who is the protagonist of Thembavani?', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('cb6c5cd3-3773-5ce5-a6ba-bfa5fbaa894b', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 30, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'முத்தொள்ளாயிரப் பாடல்கள் சிறப்படைய நட்டு', 'The songs of Mutthollayiram excel by the country', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('be3581dc-ef28-522d-b5dd-604db8dd67d9', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 31, 'tamil-ilakkanam-root-words', 'general-tamil', 'medium', 1, 'mcq', false, NULL, '“சேரிமொழியாற் செயலிதிற் கிளைந்து
தேர்தல் வேண்டாது குறித்தது தோன்றிற்
புலனொ மன மொழிப் புலனுணர்ந் தோரே” -
தொல்காப்பியரின் இவ்விடிகள் குறிப்பிடும் இலக்கியம்', '"Those who understand the intellect through the language of the street,
Without seeking, when it appears to be the reason,
And understand the senses" - This verse from Tolkappiyam refers to the literature of', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('99964396-7a74-5925-b8cf-4aed4f367301', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 32, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', true, '/diagrams/tnpsc_g4_2024_q32.png', 'சந்து இலக்கியம் (அ) வாயில் இலக்கியம் என்று அழைக்கப்படுவது', 'The literature called ''Santhu Ilakkiyam'' (or) ''Vayil Ilakkiyam'' is', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('73c4e899-83e1-5cc5-97ec-835d44ed7da9', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 33, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'சங்க இலக்கியங்களில் ''காரணம்'' எவ்வாறு அழைக்கப்படுகிறது?', 'How is ''reason'' referred to in Sangam literature?', 'A')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('c1f3f82b-a38d-592c-a061-030c89410b02', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 34, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, '"யோக சமாதி உகந்தவர் சித்தரே" என்றவர்', 'Who said, "The one who attained Yoga Samadhi is a Siddhar"?', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('2ac2abbd-97ac-57d6-8833-eab91d06f12b', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 35, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'வெட்ட வெளியைக் கடவுளாக வழிடுபவர்', 'Who worships the open space as God?', 'D')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('df52458b-ea85-5a45-adb3-2125cb0b6013', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 36, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, '''புலமைப் பெருங்கடல்'' என அழைக்கப் பெற்றவர்.', 'Who is called ''Pulamai Perunkadal''?', 'A')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('e379acc4-277d-5629-8523-a8a0be9ea710', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 37, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, 'காந்தியடிகள் தமிழகம் வந்தபோதெல்லாம் அவரது மேடைப் பேச்சினை மொழிபெயர்த்தவர்.', 'Who translated Gandhiji''s stage speeches whenever he visited Tamil Nadu?', 'C')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('0e2b3fd7-5def-5c06-8cbd-aa5641189df4', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 38, 'tamil-ilakkanam-root-words', 'general-tamil', 'medium', 1, 'mcq', false, NULL, 'தமிழ் வடமொழியின் மகளன்று; அது தனிக் குடும்பத்திற்கு உரிய மொழி; சமஸ்கிருதக் கலப்பின்றி அது தனித்தியங்கும் ஆற்றல் பெற்ற மொழி - எனக் கூறியவர்', 'Who stated that ''Tamil is not the daughter of Sanskrit; it belongs to an independent language family; it is a language capable of independent existence without Sanskrit mixture''?', 'C')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('5ec802b6-7383-5dd1-b275-e82d47625a4c', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 39, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, '"தாதாசாகேப் பால்கே" விருது முதன்முதலில் தொடங்கப்பட்ட ஆண்டு எது?', 'In which year was the ''Dadasaheb Phalke'' Award first instituted?', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
INSERT INTO public.questions (id, exam_id, exam_name, question_number, topic_slug, subject_slug, difficulty_tier, test_hub_level, question_type, has_diagram, diagram_url, question_stem_ta, question_stem_en, correct_answer)
VALUES ('50b3f974-0a8c-5eef-9738-d5b0be50650b', 'TNPSC_G4_2024', 'TNPSC Group 4 (2024)', 40, 'tamil-ilakkanam-root-words', 'general-tamil', 'easy', 1, 'mcq', false, NULL, '"நாடகக்கலையை மீட்டெடுப்பதே தமது குறிக்கோள்" என்றவர்', 'Who stated "Reviving the art of drama is my goal"?', 'B')
ON CONFLICT (id) DO UPDATE SET
  topic_slug = EXCLUDED.topic_slug,
  difficulty_tier = EXCLUDED.difficulty_tier,
  test_hub_level = EXCLUDED.test_hub_level,
  diagram_url = EXCLUDED.diagram_url,
  has_diagram = EXCLUDED.has_diagram;
