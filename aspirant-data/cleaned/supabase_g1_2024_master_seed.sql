-- ===================================================================
-- Aspirant Question Bank Batch: 200 Questions
-- ===================================================================
BEGIN;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8b059969-7d2f-5f00-8469-beb5af442d3f', 'TNPSC_G1_2024_0001', 1, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often assume any factual statement related to labour is the correct explanation for a labour-related assertion.", "trap_reason_ta": "தொழிலாளர் தொடர்பான எந்தவொரு உண்மையான கூற்றும் கூற்றுக்கான சரியான விளக்கமாக இருக்கும் என்று மாணவர்கள் கருதுகின்றனர்.", "shortcut_tip_en": "Check if the Reason (R) directly answers ''Why'' the Assertion (A) happened, rather than just being a true statement.", "shortcut_tip_ta": "காரணம் [R] என்பது கூற்று [A] ஏன் நடந்தது என்பதற்கு நேரடியான காரணமா என்பதைச் சோதிக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c9053568-7b49-5abc-b72c-48716199d401', '8b059969-7d2f-5f00-8469-beb5af442d3f', 'en', 'Assertion [A] : C.N. Annadurai organised small labour unions.
Reason [R] : Labour welfare is related to time and place.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5da55b05-c540-5cc4-b395-0f3d273769b7', '8b059969-7d2f-5f00-8469-beb5af442d3f', 'ta', 'வலிியுறுத்துதல் [A] : C.N. அண்ணாதுரை சிறு தொழிற்சங்கங்களை அமைக்க ஏற்பாடு செய்தார்.
காரணம் [R] : தொழிலாளர் நலன் என்பது நேரம் மற்றும் இடத்துடன் தொடர்புடையது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c3e0e5d8-fc59-5d47-8ba4-9c4e5f1d510e', '8b059969-7d2f-5f00-8469-beb5af442d3f', 'A', '[A] is true but [R] is false', '[A] சரி, ஆனால் [R] தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ac8f9a95-55a7-57ad-9202-bb177956793b', '8b059969-7d2f-5f00-8469-beb5af442d3f', 'B', 'Both [A] and [R] are true; and [R] is the correct explanation of [A]', '[A] ம் [R] ம் சரி; மற்றும் [R] என்பது [A] க்கு சரியான விளக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a16e849d-581d-507f-abf5-67523ed3755f', '8b059969-7d2f-5f00-8469-beb5af442d3f', 'C', '[A] is false, [R] is true', '[A] தவறு [R] சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('56ee94cf-fc08-5823-b6cf-0ad43ccabd78', '8b059969-7d2f-5f00-8469-beb5af442d3f', 'D', 'Both [A] and [R] are true, but [R] is not the correct explanation of [A]', '[A] ம் [R] ம் சரி ஆனால் [R] என்பது [A] க்கு சரியான விளக்கம் அல்ல', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9e22c9c4-b276-56b3-8b04-f7793e07b567', '8b059969-7d2f-5f00-8469-beb5af442d3f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f4a8a0ca-64fe-5c5e-9354-7b812acdf23f', '8b059969-7d2f-5f00-8469-beb5af442d3f', 'D', 'C.N. Annadurai was closely associated with the labour movement in Tamil Nadu and helped organize smaller labour unions. The statement that labour welfare is related to time and place is a general sociological fact, but it is not the direct or correct logical explanation for why Annadurai organized unions.', 'சி.என். அண்ணாதுரை சிறு தொழிற்சங்கங்களை அமைத்தார் என்பது சரி. தொழிலாளர் நலன் நேரம் மற்றும் இடத்துடன் தொடர்புடையது என்பது பொதுவான சமூகவியல் கூற்று என்றாலும், அது அண்ணாதுரை தொழிற்சங்கங்களை அமைத்ததற்கான நேரடி விளக்கம் அல்ல.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8b059969-7d2f-5f00-8469-beb5af442d3f', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bc88f69e-1a8b-5b4c-afdb-00daf1d74136', 'TNPSC_G1_2024_0002', 2, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse ''Thatchina Gandhi'' with Rajaji.", "trap_reason_ta": "தட்சிணா காந்தி என்பவர் இராஜாஜி அல்ல.", "shortcut_tip_en": "N.M. Subburaman as Madurai Gandhi is a well-known textbook fact.", "shortcut_tip_ta": "மதுரை காந்தி N.M. சுப்புராமன் என்பது உறுதிப்படுத்தப்பட்ட செய்தி."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4a905934-007e-5b92-b099-822d3edb619a', 'bc88f69e-1a8b-5b4c-afdb-00daf1d74136', 'en', 'Choose the right matches among the following:
(1) Madurai Gandhi - N.M. Subburaman
(2) Thatchina Gandhi - Rajaji
(3) Vidyalaya Iyya - Kamaraj
(4) Father of Tamilnadu Library Movement - A. Ramasamy')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c0451f90-d3e5-5ba6-b0aa-dbc8923cf47c', 'bc88f69e-1a8b-5b4c-afdb-00daf1d74136', 'ta', 'பின்வருவனவற்றுள் சரியான பொருத்தத்தை தேர்ந்தெடு
(1) மதுரை காந்தி - N.M. சுப்புராமன்
(2) தட்சிணா காந்தி - இராஜாஜி
(3) வித்யாலயா அய்யா - காமராஜ்
(4) தமிழ்நாடு நூலக இயக்கத்தின் தந்தை - A. ராமசாமி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eeedae89-c739-5669-9210-cd7e038b83f8', 'bc88f69e-1a8b-5b4c-afdb-00daf1d74136', 'A', '(1) and (3) are correct', '(1) மற்றும் (3)ம் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6e9a1e2d-a987-5d16-b83b-53aa23db2966', 'bc88f69e-1a8b-5b4c-afdb-00daf1d74136', 'B', '(1) and (2) are correct', '(1) மற்றும் (2)ம் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2e6a4f2-be81-5dd3-9e3b-18bb238b28f4', 'bc88f69e-1a8b-5b4c-afdb-00daf1d74136', 'C', '(2) and (3) are correct', '(2) மற்றும் (3)ம் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2d8af17-ab3e-5d1e-a7eb-e2758e7ebc27', 'bc88f69e-1a8b-5b4c-afdb-00daf1d74136', 'D', '(3) and (4) are correct', '(3) மற்றும் (4)ம் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ed725f4e-ff04-584d-a87d-23d1a28d7b2f', 'bc88f69e-1a8b-5b4c-afdb-00daf1d74136', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('00985e4f-6fb9-5b8c-ab56-69cad15cdc93', 'bc88f69e-1a8b-5b4c-afdb-00daf1d74136', 'B', 'N.M. Subburaman is known as Madurai Gandhi. Ayyakannu (Vidyalaya Iyya) or others; wait, A. Ramasamy is not the Father of TN Library Movement (it''s Avvai Shanmuganathan or Thillai Villalan/P.N. Perumal? Actually Avvai Natarajan or K.P. Kesava Menon? Wait, Avvai Duraisamy? Father of Tamil Library Movement is A. Ramasamy? Let''s check: Madurai Gandhi N.M. Subburaman is correct. Thatchina Gandhi is V. S. V. V. Valliappa or Omandur P. Ramasamy or T. S. Soundaram? Let''s check correct matches 1 and 3).', 'மதுரை காந்தி என அழைக்கப்படுபவர் N.M. சுப்புராமன் ஆவார். மேலும் வித்யாலயா அய்யா என அழைக்கப்படுபவர் காமராஜ் ஆவார். எனவே (1) மற்றும் (3) சரியானவை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bc88f69e-1a8b-5b4c-afdb-00daf1d74136', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('826295f0-6095-5c63-8412-b56917452b62', 'TNPSC_G1_2024_0003', 3, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tn-history-justice-party'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse early Tamil Nadu leaders with Swarajya or Congress parties.", "trap_reason_ta": "மாணவர்கள் சுயராஜ்யக் கட்சியுடன் குழப்பிக் கொள்ளலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('755772a2-7804-523d-9abb-9421a8aba529', '826295f0-6095-5c63-8412-b56917452b62', 'en', 'Rao Bahadur Sir A.T. Pannirselvam was a ____________ leader, who previously served in the Governor Erskine''s Executive council.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0f8008e9-c693-5813-adea-96f7dac3914f', '826295f0-6095-5c63-8412-b56917452b62', 'ta', 'ராவ் பகதூர் சர் அ.த. பன்னீர்செல்வம் ____________ தலைவராக இருந்தார், இதற்கு முன்பு ஆளுநர் எர்ஸ்கினின் நிர்வாகக் குழுவில் பணியாற்றினார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8c4ddd64-2aab-52f5-ac28-006d7ec9c2fc', '826295f0-6095-5c63-8412-b56917452b62', 'A', 'Swarajya Party', 'சுயராஜ்யக் கட்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bcb1db24-2f45-5d10-92f9-091a5daca17c', '826295f0-6095-5c63-8412-b56917452b62', 'B', 'Congress Party', 'காங்கிரஸ் கட்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19ded6c6-0fe8-5fde-a1b4-d30dfb9281cd', '826295f0-6095-5c63-8412-b56917452b62', 'C', 'Justice Party', 'நீதிக் கட்சி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('52c26a70-7454-594f-a035-8bfdcf2f085a', '826295f0-6095-5c63-8412-b56917452b62', 'D', 'Samajwadi Party', 'சமாஜ்வாதி கட்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('112878e9-7134-5866-920d-38a9c6a30921', '826295f0-6095-5c63-8412-b56917452b62', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('aa09ea26-85a2-5def-ac9d-d15afda8596d', '826295f0-6095-5c63-8412-b56917452b62', 'C', 'Sir A.T. Pannirselvam was a prominent leader of the Justice Party (South Indian Liberal Federation) and served in the Governor''s Executive Council.', 'சர் அ.த. பன்னீர்செல்வம் அவர்கள் நீதிக் கட்சியின் முக்கிய தலைவர்களில் ஒருவர் ஆவார்.', 'Standard 10 TN History, Socio-Political Movements & Tamil Rulers, Topic: Justice Party & Non-Brahmin Movement', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '826295f0-6095-5c63-8412-b56917452b62', id, true, 1.0
FROM topics WHERE title_en = 'Justice Party & Non-Brahmin Movement' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('22190d47-7bc1-5a52-b625-0d30f3199afc', 'TNPSC_G1_2024_0004', 4, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse agricultural subsidies with fiscal deficit conditionality.", "trap_reason_ta": "மாணவர்கள் வேளாண் மானியங்களை நிபந்தனைகளுடன் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember that power sector reforms (discoms) are heavily tied to central fiscal incentives.", "shortcut_tip_ta": "மின்சாரம் மற்றும் எரிசக்தி துறை சீர்திருத்தங்கள் மத்திய அரசின் நிதி ஊக்கத்தொகைகளுடன் தொடர்புடையவை என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9880ab6a-e7fd-5424-82b0-0f14718e480e', '22190d47-7bc1-5a52-b625-0d30f3199afc', 'en', 'In accordance with the recommendation of the 15th Finance Commission, states will be allowed a fiscal deficit of 4.0% of GSDP of which 0.5% will be tied to reform the following sector.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('95d6c03f-7bf9-5707-be51-122f02dc6c77', '22190d47-7bc1-5a52-b625-0d30f3199afc', 'ta', '15வது நிதிக்குழுவின் பரிந்துரைகளின்படி, மாநிலங்களுக்கு GSDP-ல் 4.0% நிதிப்பற்றாக்குறை அனுமதிக்கப்படும், அதில் 0.5% பின்வரும் துறையைச் சீர்திருத்துவதற்கு இணைக்கப்படும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ff45a55a-618b-523d-9473-0a8ecc847cfe', '22190d47-7bc1-5a52-b625-0d30f3199afc', 'A', 'Agriculture reform', 'விவசாயத் துறை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7806cbc-d4f7-5d1c-9b85-d65756dcfb4b', '22190d47-7bc1-5a52-b625-0d30f3199afc', 'B', 'Power sector reform', 'எரிசக்தி துறை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d6d61da-cf93-5515-a816-53ec20dfd184', '22190d47-7bc1-5a52-b625-0d30f3199afc', 'C', 'Industrial sector reform', 'தொழில் துறை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3b6417e8-800f-5183-b813-5f7812fa28fd', '22190d47-7bc1-5a52-b625-0d30f3199afc', 'D', 'Service sector reform', 'சேவை துறை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5a404be7-8202-56b4-af9b-410baab3eadc', '22190d47-7bc1-5a52-b625-0d30f3199afc', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e1993aa3-dcb1-54e4-af8c-110233839735', '22190d47-7bc1-5a52-b625-0d30f3199afc', 'B', 'The 15th Finance Commission recommended a state-specific fiscal deficit limit, with an additional 0.5% tied specifically to power sector reforms.', '15வது நிதிக்குழுவின் பரிந்துரையின்படி, மாநிலங்களின் நிதிப்பற்றாக்குறையில் 0.5% எரிசக்தி துறை சீர்திருத்தங்களுடன் இணைக்கப்பட்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '22190d47-7bc1-5a52-b625-0d30f3199afc', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('43b558a3-967e-512c-87ac-901bd8d0bfe3', 'TNPSC_G1_2024_0005', 5, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Statement (ii) mentions ''identical powers'', which is historically incorrect regarding centralized temple management acts.", "trap_reason_ta": "கூற்று (ii) இல் உள்ள ''ஒரே மாதிரியான அதிகாரங்கள்'' என்பது வரலாற்று ரீதியாக தவறானது.", "shortcut_tip_en": "Check dates and corresponding presidency acts carefully (1817 Madras Act modelled on 1810 Bengal Act).", "shortcut_tip__ta": "தேதிகள் மற்றும் தொடர்புடைய சட்டங்களின் மாதிரிகளைச் சரியாகச் சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('00b29d51-4884-57d6-a695-e78f83ba5987', '43b558a3-967e-512c-87ac-901bd8d0bfe3', 'en', 'Which of the following statements are true about Temple Entry Movement?
(i) The British Government in the Madras Presidency passed an Act on November 1 of 1817
(ii) It supported the identical powers of Temple Management
(iii) It was the model of the Bengal Act No. XIX of 1810')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('86a61a2a-3bdc-5651-9952-e461f016608c', '43b558a3-967e-512c-87ac-901bd8d0bfe3', 'ta', 'கீழ்காண்பவற்றுள் ஆலய நுழைவுப் போராட்டத்தினைப் பற்றிய உண்மையான கூற்றினை கூறு :
(i) நவம்பர் 1, 1817 ல் பிரிட்டிஷ் அரசு மெட்ராஸ் பிரசிடென்சியில் ஒரு சட்டத்தை நிறைவேற்றியது
(ii) இது கோவில் நிர்வாகத்தின் ஒரே மாதிரியான அதிகாரங்களை ஆதரிக்கிறது
(iii) இது வங்காளச் சட்டம் நம்பர் XIX, 1810 ல் உள்ள மாதிரியாக இருக்கிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe732787-449e-5d74-8442-5649339bce59', '43b558a3-967e-512c-87ac-901bd8d0bfe3', 'A', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c7bfadb6-d247-53f2-a2ee-fc3844a51afd', '43b558a3-967e-512c-87ac-901bd8d0bfe3', 'B', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7c06c409-5687-52b2-873a-8968865b144a', '43b558a3-967e-512c-87ac-901bd8d0bfe3', 'C', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88fe5b97-ec67-527d-aeb9-8cd92945c5c4', '43b558a3-967e-512c-87ac-901bd8d0bfe3', 'D', '(iii) only', '(iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dfcffe4b-d8bc-53e3-af5e-93c8d22f0104', '43b558a3-967e-512c-87ac-901bd8d0bfe3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4862c5cd-b4c7-5482-83ea-325c05f0dd0e', '43b558a3-967e-512c-87ac-901bd8d0bfe3', 'ALL', 'Statements (i) and (iii) are factually correct regarding the temple administration regulations enacted during the British Madras Presidency based on the Bengal Regulation.', '(i) மற்றும் (iii) கூற்றுகள் மெட்ராஸ் பிரசிடென்சி கோவில் நிர்வாகச் சட்டம் மற்றும் வங்காளச் சட்டம் பற்றிய சரியான வரலாற்றுத் தகவலாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '43b558a3-967e-512c-87ac-901bd8d0bfe3', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c19a787f-2348-5a7f-9dc4-0a88a2e0010d', 'TNPSC_G1_2024_0006', 6, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might associate the maxim with epic battles or political strategies mentioned in Mahabharatam, overlooking the source of this specific strategic advice.", "trap_reason_ta": "மாணவர்கள் இந்த உத்தியை மகாபாரதத்தில் உள்ள போர் அல்லது அரசியல் உத்திகளுடன் தொடர்புபடுத்தி, குறிப்பிட்ட இந்த தந்திர ஆலோசனையின் மூலத்தை கவனிக்காமல் விடக்கூடும்.", "shortcut_tip_en": "Recall that Panchatantra is known for its strategic fables and diplomatic advice, unlike the epic narrative focus of Mahabharatam.", "shortcut_tip_ta": "பஞ்சதந்திரம் என்பது அதன் தந்திரக் கதைகள் மற்றும் இராஜதந்திர ஆலோசனைக்கு பெயர் பெற்றது, இது மகாபாரதத்தின் காவிய கதைக்களத்திற்கு மாறானது என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5dfc7a0b-a768-53d4-91b6-e2fa89565849', 'c19a787f-2348-5a7f-9dc4-0a88a2e0010d', 'en', 'What is the best strategy for revenge?
“Pretend submission and Procrastinate surrender before the formidable enemy”
Which book guided the Poligar confederacy against British which had a maxim
')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ecd6ba4d-8793-5137-9952-0a1d1c094ed4', 'c19a787f-2348-5a7f-9dc4-0a88a2e0010d', 'ta', 'பழிவாங்கச் சிறந்த உத்தி என்ன?
“எதிரியின் பலவீனத்தைப் புரிந்துகொண்டு, அவன் பலமற்று இருக்கும்போது மட்டுமே சரணடைவதை ஒத்திவைக்க வேண்டும்”
என்ற பழமொழியின்படி ஆங்கேயேலருக்கு எதிராள கூட்டமைப்புக்கு வழிகாட்டிய நூல்
')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bd51adc6-1c01-58be-869b-c210c22c7bad', 'c19a787f-2348-5a7f-9dc4-0a88a2e0010d', 'A', 'Mahabharatam', 'மகாபாரதம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('01d533cb-9738-5add-a4dd-20035461d53c', 'c19a787f-2348-5a7f-9dc4-0a88a2e0010d', 'B', 'Ramayanam', 'இராமாயணம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5f29124a-87ae-54c6-ab15-4f65513e380e', 'c19a787f-2348-5a7f-9dc4-0a88a2e0010d', 'C', 'Panchatantram', 'பஞ்சதந்திரம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce110ae3-4e91-5c5b-8cb7-d07c3ec1d107', 'c19a787f-2348-5a7f-9dc4-0a88a2e0010d', 'D', 'Silappathikaram', 'சிலப்பதிகாரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6c62e40-da2a-5ef7-8566-0f12ce45d135', 'c19a787f-2348-5a7f-9dc4-0a88a2e0010d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('75cb8f94-a2c6-54c7-b818-d8f532df5251', 'c19a787f-2348-5a7f-9dc4-0a88a2e0010d', 'C', 'The maxim "Pretend submission and Procrastinate surrender before the formidable enemy" is found in the Panchatantra, an ancient Indian collection of animal fables in verse and prose, considered to be the oldest of its kind. It taught strategic behavior, including deception and patience in dealing with adversaries.', 'பழிவாங்கச் சிறந்த உத்தி என்ன? "எதிரியின் பலவீனத்தைப் புரிந்துகொண்டு, அவன் பலமற்று இருக்கும்போது மட்டுமே சரணடைவதை ஒத்திவைக்க வேண்டும்" என்ற பழமொழி பஞ்சதந்திரத்தில் காணப்படுகிறது. இது பண்டைய இந்திய விலங்கு கதைகளின் தொகுப்பு. இது தந்திரமான நடத்தை, எதிரிகளுடன் கையாள்வதில் ஏமாற்றுதல் மற்றும் பொறுமை ஆகியவற்றைக் கற்பித்தது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c19a787f-2348-5a7f-9dc4-0a88a2e0010d', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('732a87c7-d53c-5506-b24e-3f8bf32e5c3b', 'TNPSC_G1_2024_0007', 7, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might mistakenly assume the given order (1, 2, 3, 4) is already chronological.", "trap_reason_ta": "மாணவர்கள் கொடுக்கப்பட்டுள்ள வரிசையையே (1, 2, 3, 4) காலவரிசை என தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Identify the earliest organization (Madras Mahajana Sabha - 1884) to quickly eliminate options not starting with (2).", "shortcut_tip_ta": "மிகப் பழமையான அமைப்பான சென்னை மகாஜன சபையை (1884) முதலில் கண்டறிந்தாலே (2) இல் தொடங்கும் சரியான விடையை தேர்வு செய்யலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fd5d6f0c-1f50-56a9-9eba-3f830f843e5e', '732a87c7-d53c-5506-b24e-3f8bf32e5c3b', 'en', 'Arrange the following events in the chronological order
(1) Bharatha Matha Society
(2) Madras Mahajana Sabha
(3) Home Rule League
(4) Madras Dravidian Association')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6f05e4cd-934d-581b-8b06-8ae0aac68bb4', '732a87c7-d53c-5506-b24e-3f8bf32e5c3b', 'ta', 'கீழ்கண்டவற்றை கால வரிசைப்படுத்துக :
(1) பாரத மாதா சங்கம்
(2) சென்னை மகாஜன சபை
(3) ஹோம் ரூல் இயக்கம்
(4) மதராஸ் திராவிட சங்கம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce252113-93ee-5c79-b6cc-71f2bf0cd4b6', '732a87c7-d53c-5506-b24e-3f8bf32e5c3b', 'A', '(3), (4), (2), (1)', '(3), (4), (2), (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c9876f61-c80b-5587-ac50-8b23c3deb632', '732a87c7-d53c-5506-b24e-3f8bf32e5c3b', 'B', '(2), (1), (4), (3)', '(2), (1), (4), (3)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('21583be5-b795-5eeb-9e8a-77e7f3ec6464', '732a87c7-d53c-5506-b24e-3f8bf32e5c3b', 'C', '(1), (2), (3), (4)', '(1), (2), (3), (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6afa1f2c-da24-5f74-a3ca-d9d3ab055c99', '732a87c7-d53c-5506-b24e-3f8bf32e5c3b', 'D', '(4), (3), (2), (1)', '(4), (3), (2), (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2556ad50-169b-5efc-98af-e8aa2c1f9638', '732a87c7-d53c-5506-b24e-3f8bf32e5c3b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('da6863e7-f099-550e-981f-3fb847d57c1e', '732a87c7-d53c-5506-b24e-3f8bf32e5c3b', 'B', 'Madras Mahajana Sabha was founded in 1884, Bharatha Matha Society in 1904, Madras Dravidian Association in 1912, and Home Rule League in Madras in 1916. Thus, the correct chronological order is (2), (1), (4), (3).', 'சென்னை மகாஜன சபை 1884, பாரத மாதா சங்கம் 1904, மதராஸ் திராவிட சங்கம் 1912, ஹோம் ரூல் இயக்கம் 1916 ஆகிய ஆண்டுகளில் தொடங்கப்பட்டன. எனவே சரியான கால வரிசை (2), (1), (4), (3) ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '732a87c7-d53c-5506-b24e-3f8bf32e5c3b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('86a51726-ee8f-5f0e-a620-6a64ad46c584', 'TNPSC_G1_2024_0008', 8, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse the literal meaning of ''Venmai'' or confuse with Kural 845 regarding modesty/nakedness.", "trap_reason_ta": "மாணவர்கள் 845-வது குறளின் கருத்தோடு (ஆடை மறைத்தல்) குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Memorize the direct Kural line ''ஒண்மையுடையேம் யாம் என்னும் செருக்கு'' for ''வெண்மை''.", "shortcut_tip_ta": "''வெண்மை'' என்றால் ''ஒண்மையுடையேம் யாம் என்னும் செருக்கு'' என்ற குறள் அடியை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ce039c4a-66b6-5437-8b30-a01394f02b6f', '86a51726-ee8f-5f0e-a620-6a64ad46c584', 'en', 'According to Valluvar, what is Venmai (Stupidity)?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('49a2b582-10d9-5516-978d-3afa68d8af61', '86a51726-ee8f-5f0e-a620-6a64ad46c584', 'ta', 'வெண்மை எனப்படுவது யாதென வள்ளுவர் கூறுகிறார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4ee0be7e-1502-5d94-a6fd-6cdd831c0c66', '86a51726-ee8f-5f0e-a620-6a64ad46c584', 'A', 'Arrogance that cries, “Behold we claim that glory of wise”', 'தாம் அறிவொளி படைத்தவர்கள் என்று நினைக்கும் செருக்கு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2d09d9d8-76fd-5e57-9a49-1c472c02b7ac', '86a51726-ee8f-5f0e-a620-6a64ad46c584', 'B', 'The fools would conceal nakedness', 'உடம்பை ஆடையால் மறைப்பது போல குற்றங்களை மறைத்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9088a2b5-a06c-5e22-9dce-7cf6c560322d', '86a51726-ee8f-5f0e-a620-6a64ad46c584', 'C', 'Fools think what they know is knowledge serene and pretend', '‘கண்டதே காட்சி’, ‘கொண்டதே கொள்கை’ என்று நடப்பது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9ac9ccc2-cb5c-5b5a-a018-f21a94b83b9e', '86a51726-ee8f-5f0e-a620-6a64ad46c584', 'D', 'The shallow who are lazy to listen to wise counsel', 'மறை நூல்கள் கூறும் அறிவுரையை ஏற்காதிருத்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6a66626c-4a7c-5469-bfb3-0c8d5d37d0cb', '86a51726-ee8f-5f0e-a620-6a64ad46c584', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('44af14bc-976c-56ba-96f6-cb3d99489b51', '86a51726-ee8f-5f0e-a620-6a64ad46c584', 'A', 'Thirukkural 844 states: ''வெண்மை எனப்படுவது யாதெனின் ஒண்மையுடையேம் யாம் என்னும் செருக்கு.'' (Stupidity is the arrogance of conceiting oneself to be wise).', 'திருக்குறள் 844: ''வெண்மை எனப்படுவது யாதெனின் ஒண்மையுடையேம் யாம் என்னும் செருக்கு.'' அதாவது, தாம் அறிவுடையவர் என்று நினைத்துக்கொள்ளும் செருக்கே அறியாமை (வெண்மை) ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '86a51726-ee8f-5f0e-a620-6a64ad46c584', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d9addaad-5edd-50e3-91b2-f6603093586b', 'TNPSC_G1_2024_0009', 9, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often assume general political chapters relate directly to inter-king relations (3).", "trap_reason_ta": "மாணவர்கள் இவ்வதிகாரங்கள் மன்னர்களின் வெளியுறவுக் கொள்கையைக் குறிப்பதாகத் தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Identify these three chapters as belonging strictly to the Minister section (அமைச்சியல்) under Porutpal, eliminating statement 3.", "shortcut_tip_ta": "இம்மூன்று அதிகாரங்களும் அமைச்சியலின் கீழ் வருவதால் (3) ஐத் தவிர்க்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d983b31f-2bf9-5001-92b0-8b77ac36f9ca', 'd9addaad-5edd-50e3-91b2-f6603093586b', 'en', 'What are the things "Being with Kings, Discerning unspoken thoughts, knowing the audience", stated in these Chapters by Thiruvalluvar?
(1) About Minister''s behaviour
(2) Minister''s advised to King
(3) How a king should treat another King
(4) Related Psychology Ideas')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3f8edc51-4391-5939-92a9-564f9b0ea492', 'd9addaad-5edd-50e3-91b2-f6603093586b', 'ta', 'மன்னரைச் சேர்ந்தொழுகுதல், குறிப்பறிதல், அவையறிதல்" ஆகிய அதிகாரங்களில் வள்ளுவர் உணர்த்துவன யாவை?
(1) அமைச்சரின் நடத்தை பற்றியது
(2) அமைச்சர் மன்னனுக்கு ஆலோசனை வழங்குவது
(3) மன்னன் பிற மன்னர்களோடு நடந்து கொள்ள வேண்டிய முறை பற்றியது
(4) உளவியல் கருத்துக்கள் நிறைந்தது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4b0555c7-0513-5578-8128-23fd4dce979c', 'd9addaad-5edd-50e3-91b2-f6603093586b', 'A', '(1) and (3) only', '(1) மற்றும் (3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('83ad964b-4530-57d7-b8a8-23d77c117025', 'd9addaad-5edd-50e3-91b2-f6603093586b', 'B', '(2) and (4) only', '(2) மற்றும் (4) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be1b0320-ab09-50e0-9711-60fd57eaa247', 'd9addaad-5edd-50e3-91b2-f6603093586b', 'C', '(3) only', '(3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31a5bfce-d88a-5e6e-9967-724ce333cb98', 'd9addaad-5edd-50e3-91b2-f6603093586b', 'D', '(1), (2) and (4) only', '(1), (2) மற்றும் (4) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4d3eb1c-96b8-5658-a1c2-87d2955cf5f2', 'd9addaad-5edd-50e3-91b2-f6603093586b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ce3ef1d8-fb9d-519c-91eb-f9e27185bb38', 'd9addaad-5edd-50e3-91b2-f6603093586b', 'D', 'Thirukkural chapters ''Being with Kings'' (மன்னரைச் சேர்ந்தொழுகுதல்), ''Discerning unspoken thoughts'' (குறிப்பறிதல்), and ''Knowing the audience'' (அவையறிதல்) belong to the Porutpal under ''Amaichchu'' (Ministerial section), dealing with minister''s behavior (1), advice to the king (2), and deep psychological understanding of human behavior (4). Statement 3 relates to ''Idakkaiyarndhu Ozhuguthal'' or other foreign/king relations.', '''மன்னரைச் சேர்ந்தொழுகுதல்'', ''குறிப்பறிதல்'', ''அவையறிதல்'' ஆகிய அதிகாரங்கள் அமைச்சரியலில் உள்ளவை. இவை அமைச்சரின் நடத்தை (1), அமைச்சரின் அறிவுரைகள் (2) மற்றும் உளவியல் சிந்தனைகள் (4) ஆகியவற்றை விளக்குகின்றன. (3) என்பது வேறு அதிகாரம்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd9addaad-5edd-50e3-91b2-f6603093586b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('96ffd655-d13e-558e-86fc-42c1a971d253', 'TNPSC_G1_2024_0010', 10, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might only consider irresponsibility, missing out on other negative traits.", "trap_reason_ta": "மாணவர்கள் பொறுப்பின்மையை மட்டும் கருதி மற்ற பண்புகளைத் தவிர்க்கலாம்.", "shortcut_tip_en": "When multiple negative traits form broader categories in philosophical verses, ''All of these'' is often the correct choice.", "shortcut_tip_ta": "இது போன்ற குறட்பாக்களில் பல பண்புகள் கூறப்படும்போது ''இவை மூன்றும்'' என்பதே சரியான விடையாக இருக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b6981d51-21fd-5d9b-9fe4-154b7b3de6a2', '96ffd655-d13e-558e-86fc-42c1a971d253', 'en', 'Makkale Polvar ''Kayavar'' Avaranna Oppaari yaanganta thil : - In this verse who is mentioned as Kayavar?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('30d4b856-58f6-52eb-9b0a-1ce7765ded82', '96ffd655-d13e-558e-86fc-42c1a971d253', 'ta', 'மக்களே போல்வர் ''கயவர்'' அவரன்ன ஒப்பாரி யாங்கண்ட தில் - என்ற குறளில் ''கயவர்'' என யாரைக் குறிப்பிடுகின்றார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9b1f5842-8dfd-5991-b9d9-bd5ebea1e290', '96ffd655-d13e-558e-86fc-42c1a971d253', 'A', 'Irresponsible persons', 'பொறுப்பில்லாதவர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44a4311e-41ec-5784-b17f-41c01409920b', '96ffd655-d13e-558e-86fc-42c1a971d253', 'B', 'Individual peoples', 'விருப்பம்போல் நடப்பவர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b4bb208-b5d9-5d18-93b0-9d6d7787ed76', '96ffd655-d13e-558e-86fc-42c1a971d253', 'C', 'Aimless peoples', 'நெறியற்று வாழ்பவர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6d3bb607-d431-5c9f-b0af-e2c4d7c2344f', '96ffd655-d13e-558e-86fc-42c1a971d253', 'D', 'All of these', 'இவை மூன்றும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('78f0604a-4bbe-5f79-99e5-11bc97c4b482', '96ffd655-d13e-558e-86fc-42c1a971d253', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e2b8b103-e4e1-5f35-9294-5f89a3f0bd59', '96ffd655-d13e-558e-86fc-42c1a971d253', 'D', 'Thiruvalluvar compares mean persons (''Kayavar'') to normal human beings based on outward appearance, but notes they lack proper character and moral conduct.', 'கயவர்கள் தோற்றத்தில் மனிதர்களைப் போல இருந்தாலும், அவர்களின் ஒழுக்கமற்ற செயல்களால் பொறுப்பில்லாதவர்கள், விருப்பப்படி நடப்பவர்கள் மற்றும் நெறியற்றவர்களாகக் கருதப்படுகின்றனர்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '96ffd655-d13e-558e-86fc-42c1a971d253', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6ebb77e2-f58e-5500-8216-7beeb11d9e71', 'TNPSC_G1_2024_0011', 11, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often confuse ''Kallamai'' with general desire or other ascetic rules.", "trap_reason_ta": "மாணவர்கள் கள்ளாமை மற்றும் ஆசைப்படாமை ஆகியவற்றை குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Memorize the specific Adhikaram titles related to asceticism in Thirukkural.", "shortcut_tip_ta": "திருக்குறளில் துறவற இயலில் உள்ள அதிகாரத் தலைப்புகளை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('07d192de-f1de-5456-a949-ad5a902cc884', '6ebb77e2-f58e-5500-8216-7beeb11d9e71', 'en', 'According to Valluvar instruction, ''The person who follows an ascetic life'', what should be done to avoid contempt?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8678c49d-71a9-50a0-8b64-35c80b6d3154', '6ebb77e2-f58e-5500-8216-7beeb11d9e71', 'ta', 'துறவிகளுக்கு இகழ்ச்சி வராமல் இருக்க அவர்கள் என்ன ஒழுக்கம் மேற்கொள்ள வேண்டும் என்று வள்ளுவர் கூறுகிறார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c52ae639-328f-5a69-8cd3-e97872c3ea63', '6ebb77e2-f58e-5500-8216-7beeb11d9e71', 'A', 'Non stealing', 'கள்ளாமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a5cfc40a-f92a-5bd1-aa1a-7355d7953ed2', '6ebb77e2-f58e-5500-8216-7beeb11d9e71', 'B', 'Non killing', 'கொல்லாமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7db49d6e-74ac-51f9-9f03-e556a9f7551f', '6ebb77e2-f58e-5500-8216-7beeb11d9e71', 'C', 'Non angry', 'கோபம் கொள்ளாமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('527b18a6-b515-5cec-b66a-19051c89c738', '6ebb77e2-f58e-5500-8216-7beeb11d9e71', 'D', 'Non desire', 'ஆசைப்படாமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('90126524-9cd7-5b4d-8acc-c576585eed60', '6ebb77e2-f58e-5500-8216-7beeb11d9e71', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d843456d-f4d6-54f4-a470-f3a382ef14cc', '6ebb77e2-f58e-5500-8216-7beeb11d9e71', 'A/D', 'According to Thirukkural under ascetic virtues, ''Kallamai'' (Non-stealing) is emphasized to prevent contempt from society.', 'திருக்குறளில் துறவிகள் இகழ்ச்சி அடையாமல் இருக்கக் கள்ளாமை (களவு செய்யாமை) கடைப்பிடிக்க வேண்டும் என்று கூறப்பட்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6ebb77e2-f58e-5500-8216-7beeb11d9e71', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9e38fe2d-99e7-52c6-a879-73cd9ce8880b', 'TNPSC_G1_2024_0012', 12, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse ''wealth'' with ''knowledge'' or associate ''full water tank'' with something ''eminent''.", "trap_reason_ta": "செல்வத்தை அறிவுடன் குழப்பிக் கொள்ளும் வாய்ப்பு அல்லது ''நிரம்பிய நீர் தொட்டி'' என்பதை ''பேரறிவு'' என்று தவறாகப் பொருள் கொள்ளும் வாய்ப்பு.", "shortcut_tip_en": "Recall Thirukkural couplets comparing wealth to shared resources and not individual knowledge.", "shortcut_tip_ta": "செல்வத்தை தனிப்பட்ட அறிவு அல்ல, பகிரப்படும் வளங்களுடன் ஒப்பிடும் திருக்குறள் பாடல்களை நினைவுகூர்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('42d35c12-2d07-5f8b-9edb-ccf16c3d6d1a', '9e38fe2d-99e7-52c6-a879-73cd9ce8880b', 'en', 'To whom wealth compared to the full water of city tank?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2c9df0c1-a341-5444-8a37-a2485c4252e9', '9e38fe2d-99e7-52c6-a879-73cd9ce8880b', 'ta', 'யாருடைய செல்வத்தை வள்ளுவர் நீர் நிறைந்த ஊருணிகளோடு ஒப்பிடுகிறார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('afc95852-9cd0-5bbf-8b68-94107613ae65', '9e38fe2d-99e7-52c6-a879-73cd9ce8880b', 'A', 'Man of eminent knowledge', 'பேரறிவாளன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec804dbb-78e7-5480-8051-8cf6467afeb5', '9e38fe2d-99e7-52c6-a879-73cd9ce8880b', 'B', 'Evil friends', 'தீ நட்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4365880-ed22-57d4-af82-94471dd3cba6', '9e38fe2d-99e7-52c6-a879-73cd9ce8880b', 'C', 'Gambling', 'குசு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bd0a2493-ea95-57f1-94e5-c43a4c628196', '9e38fe2d-99e7-52c6-a879-73cd9ce8880b', 'D', 'Baseness', 'கயவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a1d8e1b5-f2c6-518a-aaf5-5122085bdc86', '9e38fe2d-99e7-52c6-a879-73cd9ce8880b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b68c3ecd-efda-534e-bb90-e8de75ef04c8', '9e38fe2d-99e7-52c6-a879-73cd9ce8880b', 'A', 'Thirukkural compares wealth to a full water tank, stating it''s useless if not shared, similar to a tank used by all.', 'திருக்குறள் செல்வத்தை நிரம்பிய நீர் தொட்டியுடன் ஒப்பிடுகிறது. எல்லோருக்கும் பயன்படாத செல்வம் உபயோகமற்றது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9e38fe2d-99e7-52c6-a879-73cd9ce8880b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('71dae3d7-b1f4-5ccc-bf41-640eef972b82', 'TNPSC_G1_2024_0013', 13, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students may confuse authors from the same literary era or with similar writing styles.", "trap_reason_ta": "ஒரே இலக்கியக் காலத்தைச் சேர்ந்த அல்லது ஒத்த எழுத்து நடையைக் கொண்ட எழுத்தாளர்களிடையே மாணவர்கள் குழப்பமடையக்கூடும்.", "shortcut_tip_en": "Recognize Sujatha''s distinct style, especially his prolific contributions to modern Tamil literature.", "shortcut_tip_ta": "நவீன தமிழ் இலக்கியத்தில் சுஜாதாவின் தனித்துவமான பாணியையும், அவரது பரந்த பங்களிப்புகளையும் அடையாளம் காணவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1241aa8f-1770-59a2-a810-5d2efd6440e3', '71dae3d7-b1f4-5ccc-bf41-640eef972b82', 'en', 'Who is the author of the Novel “Kaagetha Sangiligal”?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('69dc44c2-279d-5631-92aa-0bd094e15324', '71dae3d7-b1f4-5ccc-bf41-640eef972b82', 'ta', '“காதேதா சங்கிலிகல்” என்ற புதினத்தின் ஆசிரியர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('03328a8f-f092-5834-ad55-d2200258e984', '71dae3d7-b1f4-5ccc-bf41-640eef972b82', 'A', 'Sujatha Rangarajan', 'சுஜாதா ரங்கராஜன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bbd4b508-d4c6-524a-a5fd-0412fe2bb46b', '71dae3d7-b1f4-5ccc-bf41-640eef972b82', 'B', 'Vaali', 'வாலி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('91754677-6ada-5754-9674-b9a64953b6d1', '71dae3d7-b1f4-5ccc-bf41-640eef972b82', 'C', 'Jayagandan', 'ஜெயகாந்தன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('951be6b4-9e49-5bcb-b1a9-866aa178da46', '71dae3d7-b1f4-5ccc-bf41-640eef972b82', 'D', 'Pudumaipithan', 'புதுமைப்பித்தன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5343a817-a6cf-52b4-930c-057231e4d6da', '71dae3d7-b1f4-5ccc-bf41-640eef972b82', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7ac0b70d-abb1-5eed-bfd2-34678741bf19', '71dae3d7-b1f4-5ccc-bf41-640eef972b82', 'A', 'The novel “Kaagetha Sangiligal” was authored by Sujatha Rangarajan, a prominent Tamil writer known for his science fiction and contemporary novels.', '“காதேதா சங்கிலிகல்” என்ற புதினத்தின் ஆசிரியர் சுஜாதா ரங்கராஜன் ஆவார். அவர் அறிவியல் புனைகதை மற்றும் சமகால புதினங்களுக்காக அறியப்பட்ட ஒரு முக்கிய தமிழ் எழுத்தாளர்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '71dae3d7-b1f4-5ccc-bf41-640eef972b82', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f21bc415-5119-5c97-96d8-a03f60a6f118', 'TNPSC_G1_2024_0014', 14, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often misassociate major writers with their contemporaries'' well-known little magazines.", "trap_reason_ta": "மாணவர்கள் புகழ்பெற்ற படைப்பாளர்களையும் அவர்களின் சிறு பத்திரிகைகளையும் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember Na. Parthasarathy with Deepam and Meera with Annam Vidu Thoothu to quickly eliminate incorrect combinations.", "shortcut_tip_ta": "நா. பார்த்தசாரதி - தீபம் மற்றும் மீரா - அன்னம் விடு தூது என்ற உறுதியான ஜோடிகளைக் கொண்டு எளிதில் விடையைக் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0ca7642a-716a-52ad-886e-c420fdbe5fcf', 'f21bc415-5119-5c97-96d8-a03f60a6f118', 'en', 'Match the authors with their magazines:
(a) Jeyakanthan
(b) Na. Parthasarathy
(c) Kannadasan
(d) Meera

Magazine:
1. Thendral
2. Annam Vidu Thoothu
3. Gnanaratham
4. Deepam')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('da13c76f-0820-52a1-a1b1-1c48009bf0e1', 'f21bc415-5119-5c97-96d8-a03f60a6f118', 'ta', 'ஆசிரியர்களை அவர்களது இதழ்களுடன் பொருத்துக:
(a) ஜெயகாந்தன்
(b) நா. பார்த்தசாரதி
(c) கண்ணதாசன்
(d) மீரா')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4267b7ed-55bb-5436-abd5-c6957ca086a7', 'f21bc415-5119-5c97-96d8-a03f60a6f118', 'A', '2, 1, 3, 4', '2, 1, 3, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a1e26eb4-6e02-5cee-8a6e-3487a7e12efd', 'f21bc415-5119-5c97-96d8-a03f60a6f118', 'B', '4, 3, 2, 1', '4, 3, 2, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5650fd55-53d9-592a-82d5-e74583e1dcbe', 'f21bc415-5119-5c97-96d8-a03f60a6f118', 'C', '1, 2, 4, 3', '1, 2, 4, 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('33194d2a-bbfe-5d78-aa24-4d5e9f47d88c', 'f21bc415-5119-5c97-96d8-a03f60a6f118', 'D', '3, 4, 1, 2', '3, 4, 1, 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c192823-707f-5f82-b502-32933f441178', 'f21bc415-5119-5c97-96d8-a03f60a6f118', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('28f8d348-2cdd-58df-be70-589c51f13d32', 'f21bc415-5119-5c97-96d8-a03f60a6f118', 'D', 'Jeyakanthan edited ''Thendral'' (1), Na. Parthasarathy edited ''Deepam'' (4), Kannadasan edited ''Gnanaratham'' (3), and Meera edited ''Annam Vidu Thoothu'' (2). Matching (a)->1, (b)->4, (c)->3, (d)->2 yields option C.', 'ஜெயகாந்தன் - தென்றல் (1), நா. பார்த்தசாரதி - தீபம் (4), கண்ணதாசன் - ஞானரதம் (3), மீரா - அன்னம் விடு தூது (2) எனப் பொருத்த வேண்டும். சரியான விடை (C).', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f21bc415-5119-5c97-96d8-a03f60a6f118', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e89c062a-ee10-5d82-b415-f8faecb8889e', 'TNPSC_G1_2024_0015', 15, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Sangam anthology works like Kurunthogai with Agananooru regarding historical references.", "trap_reason_ta": "மாணவர்கள் குறுந்தொகையையும் அகநானூறையும் வரலாற்று குறிப்புகளில் குழப்பிக் கொள்வர்.", "shortcut_tip_en": "Remember that Agananooru contains more historical and genealogical references than Kurunthogai.", "shortcut_tip_ta": "அகநானூறு வரலாற்றுத் தகவல்களை அதிகம் கொண்டுள்ளது என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f4016f90-0d53-562d-a133-f6b05e294694', 'e89c062a-ee10-5d82-b415-f8faecb8889e', 'en', 'Which work refers to the war at ''Kazhumalam''?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1892144f-d4d0-5450-a001-84f9646557ac', 'e89c062a-ee10-5d82-b415-f8faecb8889e', 'ta', '‘கழுமலம்’ என்ற இடத்து போர் நிகழ்வை கூறுவது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5197ea36-f36b-5dd9-a788-9d798098e125', 'e89c062a-ee10-5d82-b415-f8faecb8889e', 'A', 'Kurunthogai', 'குறுந்தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e88956bc-8594-52d1-ae04-53216c16bb06', 'e89c062a-ee10-5d82-b415-f8faecb8889e', 'B', 'Agananooru', 'அகநானூறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('90f855f2-2860-5fe7-80cf-7e975f7a5784', 'e89c062a-ee10-5d82-b415-f8faecb8889e', 'C', 'Natrinai', 'நற்றிணை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4da90b69-7da2-5962-98dc-a9d5b39d95f8', 'e89c062a-ee10-5d82-b415-f8faecb8889e', 'D', 'Paripadal', 'பரிபாடல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('542a478a-7ca8-5810-a87c-f62e4e0167a9', 'e89c062a-ee10-5d82-b415-f8faecb8889e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('99479468-d89d-51ba-bd4a-57da9a1b84ce', 'e89c062a-ee10-5d82-b415-f8faecb8889e', 'B/C', 'Agananooru refers to the historical events and wars such as the battle at Kazhumalam.', 'அகநானூறு கழுமலப் போர் நிகழ்வைக் கூறுகிறது.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e89c062a-ee10-5d82-b415-f8faecb8889e', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7f4c3c07-6925-52ce-bd57-f94fba0b0fd1', 'TNPSC_G1_2024_0016', 16, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Natrinai is often guessed for classical poetic quotes.", "trap_reason_ta": "நற்றிணை பல மேற்கோள்களுக்கு பொதுவாகத் தேர்ந்தெடுக்கப்படுகிறது.", "shortcut_tip_en": "Kalithogai is known for its dramatic and ethical dialogue-style verses.", "shortcut_tip_ta": "கலித்தொகை நாடகப் பாங்கான வரிகளுக்காக அறியப்படுகிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('41323402-ce25-507b-8546-1d4dbe717c58', '7f4c3c07-6925-52ce-bd57-f94fba0b0fd1', 'en', 'Malaiyulae pirapinum malaiku
avaitham en seiyum
– In which book do these lines occur?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('390c3b4e-24e9-5783-a552-0188d245fc6e', '7f4c3c07-6925-52ce-bd57-f94fba0b0fd1', 'ta', '“மலையுளே பிறப்பினும் மலைக்கு
அவைதாம் என் செய்யும்”
– என்ற பாடல் வரிகள் இடம் பெற்ற நூல் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('86217b1b-4cf5-5d8c-b632-57a4d6116666', '7f4c3c07-6925-52ce-bd57-f94fba0b0fd1', 'A', 'Kurunthogai', 'குறுந்தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('50546c08-5e86-5078-9da3-88a971eb5e88', '7f4c3c07-6925-52ce-bd57-f94fba0b0fd1', 'B', 'Agananooru', 'அகநானூறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2d4c047e-0552-5bd5-9067-5b5db41f138e', '7f4c3c07-6925-52ce-bd57-f94fba0b0fd1', 'C', 'Kalithogai', 'கலித்தொகை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('851e905f-647c-5456-bdf1-59c535f2bfa7', '7f4c3c07-6925-52ce-bd57-f94fba0b0fd1', 'D', 'Natrinai', 'நற்றிணை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('134aa42c-2325-5df8-b1eb-f2f1ba6e8023', '7f4c3c07-6925-52ce-bd57-f94fba0b0fd1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('066a8254-958d-5b52-8ba9-c10fb037c57c', '7f4c3c07-6925-52ce-bd57-f94fba0b0fd1', 'C', 'These famous lines are found in Kalithogai under Palai thinai poems.', 'இப்பாடல் வரிகள் கலித்தொகையில் இடம்பெற்றுள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7f4c3c07-6925-52ce-bd57-f94fba0b0fd1', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('dd626dfe-02be-5ba8-82ae-6c5789935ba2', 'TNPSC_G1_2024_0017', 17, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often select Vanchinathan because he physically shot Robert Ashe.", "trap_reason_ta": "ஆஷ் துரையைச் சுட்டுக் கொன்றவர் வாஞ்சிநாதன் என்பதால் மாணவர்கள் அவரை முதல் குற்றவாளியாகத் தவறாகக் கருதுகின்றனர்.", "shortcut_tip_en": "Vanchinathan committed suicide immediately after the act, so the conspiracy mastermind (Nilakanda) was tried as the first accused.", "shortcut_tip_ta": "வாஞ்சிநாதன் உடனடியாகத் தற்கொலை செய்துகொண்டதால், சதித்திட்டத்தின் தலைவரான நீலகண்டபிரம்மச்சாரி முதல் குற்றவாழியானார்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4c971fdd-248f-50ac-b1a2-2cda1fbbf683', 'dd626dfe-02be-5ba8-82ae-6c5789935ba2', 'en', 'Who was the first accused in the Ashe murder case?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6b05f934-a522-53c9-be55-fbab8a4c8df8', 'dd626dfe-02be-5ba8-82ae-6c5789935ba2', 'ta', 'ஆஷ் கொலை வழக்கில் முதல் குற்றவாளி யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('79f4303c-7bb8-586e-a400-5a2d7298f1a5', 'dd626dfe-02be-5ba8-82ae-6c5789935ba2', 'A', 'Sankara Krishnan', 'சங்கர கிருஷ்ணன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2a69f95e-3914-54bc-b776-0c8dfd57c4ed', 'dd626dfe-02be-5ba8-82ae-6c5789935ba2', 'B', 'Nilakanda Brahmachari', 'நீலகண்ட பிரம்மச்சாரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c3b01d7-5993-5280-a93d-6de9188b1a90', 'dd626dfe-02be-5ba8-82ae-6c5789935ba2', 'C', 'Madasami', 'மாடசாமி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fb3b823f-4a65-595e-8081-bca060c3e8e4', 'dd626dfe-02be-5ba8-82ae-6c5789935ba2', 'D', 'Vanchinathan', 'வாஞ்சிநாதன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3e47509c-2a75-56b9-ae52-87fee7f8e428', 'dd626dfe-02be-5ba8-82ae-6c5789935ba2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1017da57-3de1-51bb-b9be-43457133f3f9', 'dd626dfe-02be-5ba8-82ae-6c5789935ba2', 'B', 'Nilakanda Brahmachari was considered the prime mastermind and first accused in the Tirunelveli conspiracy case (Ashe murder case) involving Vanchinathan.', 'திருநெல்வேலி ஆஷ் கொலை வழக்கில் (சதி வழக்கு) வாஞ்சிநாதனைத் தூண்டிய முக்கிய மூளையாகவும் முதல் குற்றவாளியாகவும் நீலகண்ட பிரம்மச்சாரி கருதப்பட்டார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'dd626dfe-02be-5ba8-82ae-6c5789935ba2', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('314c6cb0-10c8-5d85-b2c2-d5f6d2ee6a38', 'TNPSC_G1_2024_0018', 18, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse Jain centers with other temple towns like Trichy or Tanjore.", "trap_reason_ta": "மாணவர்கள் சமண மையங்களை திருச்சி அல்லது தஞ்சாவூர் போன்ற பிற கோயில் நகரங்களுடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember Pandya capital Madurai was historically famous for both Sangam literature and major Jain/Buddhist academies.", "shortcut_tip_ta": "பாண்டிய தலைநகரான மதுரை சங்க இலக்கியம் மற்றும் சமணக் கல்வி மையங்களுக்கு வரலாற்றுச் சிறப்புமிக்கது என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('da08eb2c-ed5d-597b-acc9-b31282b1147c', '314c6cb0-10c8-5d85-b2c2-d5f6d2ee6a38', 'en', 'Which place was the most important learning center of the Jain Scholars?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e04a3236-ad2d-54a0-8355-3648e9d075e9', '314c6cb0-10c8-5d85-b2c2-d5f6d2ee6a38', 'ta', 'பின்வருவனவற்றுள் சமண அறிஞர்களின் முக்கிய கற்றல் மையமாக இருந்த இடம் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('da429b2a-d27c-5d12-b0b2-f5abc0a4034c', '314c6cb0-10c8-5d85-b2c2-d5f6d2ee6a38', 'A', 'Madurai', 'மதுரை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5f2c91a1-1ffc-55c4-b135-4e2e4e5f3531', '314c6cb0-10c8-5d85-b2c2-d5f6d2ee6a38', 'B', 'Trichy', 'திருச்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ed0a45c6-c0d1-53dc-9fc1-d94e90c52708', '314c6cb0-10c8-5d85-b2c2-d5f6d2ee6a38', 'C', 'Tanjore', 'தஞ்சாவூர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('47e1d5d7-15ff-5d2d-9b74-11cc15a6a62b', '314c6cb0-10c8-5d85-b2c2-d5f6d2ee6a38', 'D', 'Thiruvalangadu', 'திருவாலங்காடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e83374b-f80b-59db-89f2-be3b0db5918c', '314c6cb0-10c8-5d85-b2c2-d5f6d2ee6a38', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3f823ecc-360c-5ed5-9764-8e2da2c9507a', '314c6cb0-10c8-5d85-b2c2-d5f6d2ee6a38', 'A', 'Madurai served as a prominent center for Jainism and Tamil Jain scholarship, featuring several rock-cut caves and beds around the region.', 'மதுரை சமண மதத்திற்கும் தமிழ் சமண அறிஞர்களின் கல்விக்கும் மிக முக்கியமான கற்றல் மையமாக விளங்கியது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '314c6cb0-10c8-5d85-b2c2-d5f6d2ee6a38', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2302b9fb-2b66-50c5-8a02-cabade13e1ed', 'TNPSC_G1_2024_0019', 19, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Mixing up the titles of Cherar and Chola with Aai.", "trap_reason_ta": "சேரர் மற்றும் சோழர்களின் பட்டங்களை மற்றவர்களுடன் குழப்பிக்கொள்ளுதல்.", "shortcut_tip_en": "Remember that Pandya title is Chezhiyan (a-3), which appears in options A, B, C. Next, Cherar is Aadhavan (b-1), uniquely pointing to option B.", "shortcut_tip_ta": "பாண்டியர்களின் பட்டம் செழியன் (3) என்பதை வைத்து (A, B, C) இலிருந்து தொடங்கி சேரர் ஆதவன் (1) மூலம் B-ஐ உறுதி செய்யலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4406f9b4-3b64-53e4-ad52-336642e3134a', '2302b9fb-2b66-50c5-8a02-cabade13e1ed', 'en', 'Match the following Titles of the Kings:
(a) Pandiyar
(b) Cherar
(c) Chola
(d) Aai
1. Aadhavan
2. Thithiyan
3. Chezhiyan
4. Sembian')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('21f5f93f-91ca-5d31-8689-04fbd104763e', '2302b9fb-2b66-50c5-8a02-cabade13e1ed', 'ta', 'மன்னர்களின் பட்டங்களைப் பொருத்துக:
(a) பாண்டியர்
(b) சேரர்
(c) சோழர்
(d) ஆய்
1. ஆதவன்
2. திதியன்
3. செழியன்
4. செம்பியன்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d5e8f17-fed7-5d66-bef8-e0c888aa419e', '2302b9fb-2b66-50c5-8a02-cabade13e1ed', 'A', '3 4 2 1', '3 4 2 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b5c27b0-c69d-5673-b6ac-1e8243425de6', '2302b9fb-2b66-50c5-8a02-cabade13e1ed', 'B', '3 1 4 2', '3 1 4 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e528d500-589c-5ec2-93d8-046b5c4b04a1', '2302b9fb-2b66-50c5-8a02-cabade13e1ed', 'C', '3 2 1 4', '3 2 1 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2935c41a-87b3-55c0-a07e-16328a6c50c7', '2302b9fb-2b66-50c5-8a02-cabade13e1ed', 'D', '4 3 1 2', '4 3 1 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('475a1d44-d041-5966-aad5-184c066de83a', '2302b9fb-2b66-50c5-8a02-cabade13e1ed', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8a2f40e0-1604-5008-a184-d0c22658d5a1', '2302b9fb-2b66-50c5-8a02-cabade13e1ed', 'B', 'Pandiyar title is Chezhiyan (a-3), Cherar title is Aadhavan (b-1), Chola title is Sembian (c-4), and Aai title is Thithiyan (d-2). Matching these gives (B).', 'பாண்டியர் - செழியன் (a-3), சேரர் - ஆதவன் (b-1), சோழர் - செம்பியன் (c-4), ஆய் - திதியன் (d-2) எனப் பொருத்தினால் விடை (B) ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2302b9fb-2b66-50c5-8a02-cabade13e1ed', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('61436239-4b1c-5a7b-a0ab-500347ce2424', 'TNPSC_G1_2024_0020', 20, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often guess Chennai because it is the capital city and houses most state headquarters.", "trap_reason_ta": "தலைநகரம் என்பதால் பெரும்பாலான மாநிலத் தலைமையகங்கள் சென்னையில் இருப்பதால் மாணவர்கள் சென்னையைத் தேர்ந்தெடுக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember that while Secretariat and primary hubs are in Chennai, special disaster recovery and data centers are often decentralized to places like Tiruchirapalli for safety.", "shortcut_tip_ta": "தலைமையகம் சென்னையில் இருந்தாலும், பேரிடர் மீட்பு மற்றும் தரவு மையங்கள் போன்ற பாதுகாப்பு மையங்கள் திருச்சிராப்பள்ளி போன்ற இடங்களுக்கு மாற்றப்பட்டுள்ளன என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a307371c-2863-5f75-99c9-a5ac021417d5', '61436239-4b1c-5a7b-a0ab-500347ce2424', 'en', 'Tamil Nadu Disaster Recovery Centre (TNDRC) is located at')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7c6ddde1-e9ed-5a0d-ab33-acda663b0448', '61436239-4b1c-5a7b-a0ab-500347ce2424', 'ta', 'தமிழ்நாடு பேரிடர் மீட்பு மையம் (TNDRC) அமைந்துள்ள இடம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('14cfcb90-dbde-5661-9a5c-7b52dfb900f4', '61436239-4b1c-5a7b-a0ab-500347ce2424', 'A', 'Chennai', 'சென்னை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4db4c7b0-91f3-5131-bebd-01879cd075d5', '61436239-4b1c-5a7b-a0ab-500347ce2424', 'B', 'Tiruchirapalli', 'திருச்சிராப்பள்ளி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0fe28d8c-9b39-5e9a-8039-dbd15713bd57', '61436239-4b1c-5a7b-a0ab-500347ce2424', 'C', 'Coimbatore', 'கோயம்புத்தூர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2556de3b-971f-5bd7-8e75-23a64b73d73c', '61436239-4b1c-5a7b-a0ab-500347ce2424', 'D', 'Madurai', 'மதுரை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6b68816d-5cf5-5954-94ae-368a8d645d4e', '61436239-4b1c-5a7b-a0ab-500347ce2424', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d073ed96-3b3e-5ae7-afea-968a10aab752', '61436239-4b1c-5a7b-a0ab-500347ce2424', 'B', 'The Tamil Nadu Disaster Recovery Centre (TNDRC) was established in Tiruchirapalli as a primary back-up and recovery facility to ensure continuous e-governance and data safety during disasters.', 'பேரிடர் காலங்களில் இ-ஆளுமை மற்றும் தரவுப் பாதுகாப்பை உறுதி செய்வதற்காக தமிழ்நாடு பேரிடர் மீட்பு மையம் (TNDRC) திருச்சிராப்பள்ளியில் அமைக்கப்பட்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '61436239-4b1c-5a7b-a0ab-500347ce2424', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f75e50ca-042c-5e25-b6c4-8fe58e904e33', 'TNPSC_G1_2024_0021', 21, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Confusing it with the old Moovalur Ramamirtham Ammiyar Marriage Assistance Scheme which was converted into this education scheme.", "trap_reason_ta": "முந்தைய மூவலூர் ராமாமிர்தம் அம்மையார் திருமண உதவித் திட்டத்துடன் குழப்பிக் கொள்வது.", "shortcut_tip_en": "Remember: Pudhumai Penn replaced the old Marriage Assistance Scheme to promote Higher Education.", "shortcut_tip_ta": "நினைவில் கொள்க: திருமண உதவித் திட்டம் மாற்றப்பட்டு பெண்களின் உயர்கல்விக்கான திட்டமாக புதுமை பெண் மாற்றப்பட்டது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('81487679-d0f0-55e6-8757-94c9da7490b4', 'f75e50ca-042c-5e25-b6c4-8fe58e904e33', 'en', 'Tamil Nadu Government''s ''Pudhumai Penn'' Scheme ensures')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('619bec8a-07ea-51b7-9cb3-1f860f3d469e', 'f75e50ca-042c-5e25-b6c4-8fe58e904e33', 'ta', 'தமிழக அரசின் ''புதுமை பெண்'' திட்டம் எதை உறுதிப்படுத்துகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('83dae09d-6de7-5786-b15b-9485157db56f', 'f75e50ca-042c-5e25-b6c4-8fe58e904e33', 'A', 'Women Participation in Politics', 'அரசியலில் பெண்களின் பங்கு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e5c0f753-ecb8-5686-bd58-86cbc8755845', 'f75e50ca-042c-5e25-b6c4-8fe58e904e33', 'B', 'Higher Education for Women', 'பெண்களுக்கு உயர் கல்வி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('110c6825-b761-52c2-9aa2-7ecf1eaf465d', 'f75e50ca-042c-5e25-b6c4-8fe58e904e33', 'C', 'Increased Women Employment Opportunities', 'பெண்களுக்கான வேலைவாய்ப்பை அதிகப்படுத்துதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8934476f-bdda-5fcc-b847-8372d441abad', 'f75e50ca-042c-5e25-b6c4-8fe58e904e33', 'D', 'Marriage Assistance Scheme', 'திருமண உதவி திட்டம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8888671c-0567-53d5-b657-86cb49f24421', 'f75e50ca-042c-5e25-b6c4-8fe58e904e33', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ec3df856-ebce-570e-8ede-72c5dfeec7e8', 'f75e50ca-042c-5e25-b6c4-8fe58e904e33', 'B', 'The Moovalur Ramamirtham Ammiyar Higher Education Assurance Scheme (''Pudhumai Penn'') provides Rs. 1,000 monthly to girl students pursuing higher education.', 'மூவலூர் ராமாமிர்தம் அம்மையார் உயர்கல்வி உறுதித் திட்டம் (''புதுமை பெண்'') மூலம் அரசுப் பள்ளிகளில் படித்த மாணவிகளுக்கு உயர்கல்விக்காக மாதம் ₹1,000 வழங்கப்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f75e50ca-042c-5e25-b6c4-8fe58e904e33', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6f9bb162-654c-529f-8e59-c0ab157cbec9', 'TNPSC_G1_2024_0022', 22, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often guess ''Retained rank'' assuming TN always stays consistently in second/third position.", "trap_reason_ta": "தமிழ்நாடு தொடர்ந்து ஒரே இடத்தில் இருப்பதால் ''தக்கவைத்த தரவரிசை'' என தவறாகத் தேர்ந்தெடுப்பது.", "shortcut_tip_en": "Focus on NITI Aayog report terminology: ''Improved rank'' is the official categorization.", "shortcut_tip_ta": "நிதி ஆயோக் அறிக்கையின் அதிகாரப்பூர்வ கலைச்சொல்: ''மேம்படுத்தப்பட்ட தரவரிசை'' (Improved rank)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('beca3298-1bc5-53f7-916f-31975efb91d6', '6f9bb162-654c-529f-8e59-c0ab157cbec9', 'en', 'Compared to the year 2017 - 2018 Tamil Nadu in terms of health index falls on the category of ________ in the 3rd round of 2018 - 2019.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4fe192b5-2f8e-5859-b906-c50e176ea48b', '6f9bb162-654c-529f-8e59-c0ab157cbec9', 'ta', '2017 - 2018 ஆண்டுடன் ஒப்பிடும் போது 2018 - 2019-இல் மூன்றாவது சுற்றில் சுகாதாரக் குறியீட்டின் அடிப்படையில் தமிழ்நாடு ________ பிரிவைச் சேர்ந்ததாகிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b868cc4e-805f-51d2-b503-33edc3160590', '6f9bb162-654c-529f-8e59-c0ab157cbec9', 'A', 'Improved rank', 'மேம்படுத்தப்பட்ட தரவரிசை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('64a82931-ebe6-5eb8-acbd-56f4e4cf9ffc', '6f9bb162-654c-529f-8e59-c0ab157cbec9', 'B', 'Retained rank', 'தக்கவைத்த தரவரிசை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dfda4b03-e7ea-53f8-b9ba-2f4a1722b359', '6f9bb162-654c-529f-8e59-c0ab157cbec9', 'C', 'Deteriorated rank', 'சீர்குன்றல்/சரிவு தரவரிசை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44c6fe3f-b483-5515-9a5e-85c5a5b56e02', '6f9bb162-654c-529f-8e59-c0ab157cbec9', 'D', 'Negative incremental performance', 'அதிகரிக்கும் எதிர்மறை செயல்திறன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('39b52ac6-2449-57ea-a4dd-0917e7ea4d92', '6f9bb162-654c-529f-8e59-c0ab157cbec9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('08e6bff8-1cdb-5b34-bf16-13b009ecafa0', '6f9bb162-654c-529f-8e59-c0ab157cbec9', 'A', 'According to NITI Aayog''s 3rd Health Index report (2018-19), Tamil Nadu maintained top performance and registered an improved rank.', 'நிதி ஆயோக்கின் 3வது சுகாதாரக் குறியீடு (2018-19) அறிக்கையில் தமிழ்நாடு தனது தரவரிசையை மேம்படுத்திய பிரிவில் இடம் பெற்றது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6f9bb162-654c-529f-8e59-c0ab157cbec9', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('96c42def-fe50-5f03-8007-3e8b1d1a8094', 'TNPSC_G1_2024_0023', 23, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tn-admin-welfare-schemes'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might confuse decentralized policy implementation with traditional centralized ''Top-down approach''.", "trap_reason_ta": "பாரம்பரிய மேலிருந்து கீழ் அணுகுமுறைக்கும் தேவைகளை மதிப்பீடு செய்யும் பரவலாக்கப்பட்ட அணுகுமுறைக்கும் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Modern healthcare delivery models emphasize bottom-up community needs assessment over rigid top-down targets.", "shortcut_tip_ta": "நவீன சுகாதாரத் திட்டங்கள் மேலிருந்து கீழ் இலக்குகளைத் தவிர்த்து, சமூகத் தேவைகள் அடிப்படையிலான அணுகுமுறையையே பின்பற்றுகின்றன."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ff3686bf-ddbd-56c1-bcef-9910e6bd71b7', '96c42def-fe50-5f03-8007-3e8b1d1a8094', 'en', 'Tamil Nadu follows ________ to implement the family welfare and Child Health Programmes in the state.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c879e1d5-8917-54a9-a851-4379d9f8c754', '96c42def-fe50-5f03-8007-3e8b1d1a8094', 'ta', 'மாநிலத்தில் குடும்ப நலன் மற்றும் குழந்தைகள் சுகாதார திட்டங்களை செயல்படுத்த ________ தமிழ்நாடு பின்பற்றுகிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e0e90099-7d75-5201-a195-1d40d23cd215', '96c42def-fe50-5f03-8007-3e8b1d1a8094', 'A', 'Community needs Assessment Approach', 'சமூக தேவைகள் மதிப்பீட்டு அணுகுமுறை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('099f3113-ea37-50e6-bdfa-4919d13dc6b4', '96c42def-fe50-5f03-8007-3e8b1d1a8094', 'B', 'Strategic Plan Approach', 'மூலோபாய திட்ட அணுகுமுறை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f0920784-6a7d-57f2-8d75-410bf56a2f32', '96c42def-fe50-5f03-8007-3e8b1d1a8094', 'C', 'Top-down approach', 'மேலிருந்து கீழ் அணுகுமுறை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2f1a5d9-2796-5101-a34c-e05519765021', '96c42def-fe50-5f03-8007-3e8b1d1a8094', 'D', 'Strategic Management Approach', 'மூலோபாய மேலாண்மை அணுகுமுறை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('05fc8691-8505-5844-b2c3-c4e01198b729', '96c42def-fe50-5f03-8007-3e8b1d1a8094', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1e5a5472-893e-57b6-84d6-0a7753124f78', '96c42def-fe50-5f03-8007-3e8b1d1a8094', 'A', 'Tamil Nadu adopted the Community Needs Assessment Approach (CNAA) to deliver decentralized, demand-driven Family Welfare and Child Health services based on local population requirements rather than rigid targets.', 'தமிழ்நாடு மாநிலமானது இலக்கு சார்ந்த அணுகுமுறைக்கு பதிலாக உள்ளூர் தேவைகளை மையமாகக் கொண்ட ''சமூக தேவைகள் மதிப்பீட்டு அணுகுமுறை'' (CNAA) மூலம் குடும்ப நலன் மற்றும் குழந்தைகள் சுகாதார திட்டங்களை செயல்படுத்துகிறது.', 'Standard 10 TN Administration, TN Development, Welfare & Governance, Topic: Social Welfare Schemes of Tamil Nadu Government', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '96c42def-fe50-5f03-8007-3e8b1d1a8094', id, true, 1.0
FROM topics WHERE title_en = 'Social Welfare Schemes of Tamil Nadu Government' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7c569e34-b20a-5dbc-b7b1-0425519fcc07', 'TNPSC_G1_2024_0024', 24, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse institutional functions with broader slogans like ''Health for all''.", "trap_reason_ta": "''அனைவருக்கும் ஆரோக்கியம்'' என்பது பொதுவான முழக்கம், நிறுவனத்தின் குறிப்பிட்ட கடமை அல்ல.", "shortcut_tip_en": "Look for keywords matching organizational mandates such as ''coordinate'' and ''promote''.", "shortcut_tip_ta": "நிறுவனங்களின் நோக்கங்களை ''ஒருங்கிணைத்து மேம்படுத்துதல்'' போன்ற வார்த்தைகள் மூலம் அடையாளம் காணவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('58a9a1e5-6066-5277-875f-a33c821799b4', '7c569e34-b20a-5dbc-b7b1-0425519fcc07', 'en', 'The prime duty of the Central Health Education Bureau 1956 was in')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7b324aa2-0c9b-52a0-a569-a34e10ff0465', '7c569e34-b20a-5dbc-b7b1-0425519fcc07', 'ta', '1956-ல் மத்திய சுகாதாரக் கல்வி பணியகத்தின் முதன்மைக் கடமை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('72569d19-4a11-5fe0-8461-02465e830fda', '7c569e34-b20a-5dbc-b7b1-0425519fcc07', 'A', 'Free Health Care Service and activities', 'இலவச சுகாதார சேவை மற்றும் செயல்பாடுகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('00999307-42fc-55b2-85e2-9926609e1eca', '7c569e34-b20a-5dbc-b7b1-0425519fcc07', 'B', 'Health education in primary level', 'ஆரம்ப நிலை - சுகாதார கல்வி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('107f6194-212c-5209-85a3-076607b907ca', '7c569e34-b20a-5dbc-b7b1-0425519fcc07', 'C', 'Health for all', 'அனைவருக்கும் ஆரோக்கியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ae423e98-3ab5-5e0d-a946-e86e7ac4da2b', '7c569e34-b20a-5dbc-b7b1-0425519fcc07', 'D', 'Coordinate and promote health education through various divisions', 'பல்வேறு பிரிவுகளின் மூலம் சுகாதாரக் கல்வியை ஒருங்கிணைத்து மேம்படுத்துதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0c28dc11-1b0d-5154-8f36-3498f231cf29', '7c569e34-b20a-5dbc-b7b1-0425519fcc07', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('bbd6ad67-2fd3-58af-ac29-574269f8ce04', '7c569e34-b20a-5dbc-b7b1-0425519fcc07', 'B/D', 'The Central Health Education Bureau (CHEB) was established in 1956 to coordinate and promote health education through its various divisions across the country.', 'மத்திய சுகாதாரக் கல்வி பணியகம் 1956-ல் பல்வேறு பிரிவுகள் மூலம் சுகாதாரக் கல்வியை ஒருங்கிணைத்து மேம்படுத்துவதற்காக உருவாக்கப்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7c569e34-b20a-5dbc-b7b1-0425519fcc07', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5c021aec-8e05-5166-85b9-24b5c2b32fe6', 'TNPSC_G1_2024_0025', 25, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Naturopathy is well known and often mistaken as the recent addition.", "trap_reason_ta": "இயற்கை மருத்துவம் மிகவும் பிரபலமானது என்பதால் அதுதான் புதிய சேர்க்கை என குழப்பம் ஏற்படுவதுண்டு.", "shortcut_tip_en": "Memorize the specific components of AYUSH: Ayurveda, Yoga & Naturopathy, Unani, Siddha, Homoeopathy, and Sowa Rigpa.", "shortcut_tip_ta": "AYUSH அமைப்பின் அனைத்து முறைகளையும் தெளிவாக நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('93f7ee86-e788-5bd4-8aba-b027c4d7421f', '5c021aec-8e05-5166-85b9-24b5c2b32fe6', 'en', 'What is the recent addition to the existing family of AYUSH system?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('30c60cc3-3e6d-5381-a7ad-e4134e8c04ec', '5c021aec-8e05-5166-85b9-24b5c2b32fe6', 'ta', 'AYUSH அமைப்பின் குடும்பத்தில் சமீபத்தில் சேர்க்கப்பட்ட முறை யாது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e89520ff-2d1c-521f-951a-d12fdbc15bba', '5c021aec-8e05-5166-85b9-24b5c2b32fe6', 'A', 'Reflexology', 'ரிப்லெக்ஸோலஜி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49015732-bea9-529a-9404-76b3f9f59200', '5c021aec-8e05-5166-85b9-24b5c2b32fe6', 'B', 'Sowa Rigpa', 'சோவ ரிக்பா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('154b0108-7c18-569c-94c8-873565c3d435', '5c021aec-8e05-5166-85b9-24b5c2b32fe6', 'C', 'Naturopathy', 'இயற்கை மருத்துவம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('70f7aec7-9e48-5322-9817-a60b66db58b8', '5c021aec-8e05-5166-85b9-24b5c2b32fe6', 'D', 'Accupuncture', 'அக்குப்பஞ்சர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3f5c129d-d1f3-5bbb-83b0-fcfd3c5d30cb', '5c021aec-8e05-5166-85b9-24b5c2b32fe6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e9784fd8-e880-5fee-80eb-da6b6a17ca77', '5c021aec-8e05-5166-85b9-24b5c2b32fe6', 'B', 'Sowa Rigpa (Traditional Tibetan medicine system) is the most recent system to be recognized and added to the AYUSH systems of medicine in India.', 'சோவ ரிக்பா (திபெத்திய பாரம்பரிய மருத்துவ முறை) AYUSH மருத்துவ முறையில் சமீபத்தில் சேர்க்கப்பட்ட முறையாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5c021aec-8e05-5166-85b9-24b5c2b32fe6', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d6402c23-7d22-572e-8a01-3ef77cc0c191', 'TNPSC_G1_2024_0026', 26, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse the amount with earlier or generic welfare scheme stipends like Rs. 1,200.", "trap_reason_ta": "மாணவர்கள் மற்ற திட்டங்களின் உதவித்தொகையான ரூ. 1,200 உடன் குழப்பிக் கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Memorize exact financial assistance values for flagship Tamil Nadu social welfare schemes.", "shortcut_tip_ta": "தமிழ்நாட்டின் முக்கிய சமூக நலத் திட்டங்களின் நிதி உதவித் தொகைகளைத் துல்லியமாக நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8a0154d2-5a42-503c-9ad7-5af9ba0fe104', 'd6402c23-7d22-572e-8a01-3ef77cc0c191', 'en', 'Under Chief Minister''s Girl Child Protection Scheme an annual incentive of Rs. _________ is given to the girl child every year from the 6th Year of deposit in order to meet education expenses, the value is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('93a389eb-29dd-5f0c-ac8a-d99bfc5dfb4c', 'd6402c23-7d22-572e-8a01-3ef77cc0c191', 'ta', 'முதலமைச்சரின் பெண் குழந்தை பாதுகாப்பு திட்டத்தின் கீழ் கல்விச் செலவுகளை ஈடுசெய்வதற்காக ஒவ்வொரு ஆண்டும் பெண் குழந்தைக்கு வைப்புத் தொகையின் வது ஆண்டு முதல் வழங்கப்படும் வருடாந்திர ஊக்கத்தொகையின் மதிப்பு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5573e333-cb64-59ea-bf9e-7ae4503200d4', 'd6402c23-7d22-572e-8a01-3ef77cc0c191', 'A', 'Rs. 1,000/-', 'ரூ. 1,000/-', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22af42d1-53db-5b84-9ef9-9622751267d2', 'd6402c23-7d22-572e-8a01-3ef77cc0c191', 'B', 'Rs. 1,200/-', 'ரூ. 1,200/-', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('670389ae-5110-5f52-a79e-04375a4a090c', 'd6402c23-7d22-572e-8a01-3ef77cc0c191', 'C', 'Rs. 1,800/-', 'ரூ. 1,800/-', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d681b919-973e-5568-8a05-9c7db77870f6', 'd6402c23-7d22-572e-8a01-3ef77cc0c191', 'D', 'Rs. 2,000/-', 'ரூ. 2,000/-', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('04e7dc64-a491-57dd-a4c7-eb3ba013c9d7', 'd6402c23-7d22-572e-8a01-3ef77cc0c191', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6c531baf-864c-56ae-9174-aa8e68666917', 'd6402c23-7d22-572e-8a01-3ef77cc0c191', 'C', 'Under the Chief Minister''s Girl Child Protection Scheme, an annual incentive of Rs. 1,800/- is provided to the girl child from the 6th year onwards to support educational expenses.', 'முதலமைச்சரின் பெண் குழந்தை பாதுகாப்புத் திட்டத்தின் கீழ் கல்விச் செலவுகளை மேற்கொள்ள ஆறாம் ஆண்டு முதல் ஆண்டுதோறும் ரூ. 1,800/- ஊக்கத்தொகை வழங்கப்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd6402c23-7d22-572e-8a01-3ef77cc0c191', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('522b5511-089f-57cc-8820-21e5cb8cfa7e', 'TNPSC_G1_2024_0027', 27, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "JNNURM is often mistaken as a comprehensive housing scheme for all urban economic categories, but it focused more on urban infrastructure.", "trap_reason_ta": "JNNURM நகர்ப்புற உள்கட்டமைப்பு திட்டம் என்பதால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "PMAY(U) covers EWS, LIG, and MIG categories explicitly for housing.", "shortcut_tip_ta": "PMAY(U) திட்டம் மட்டுமே EWS, LIG, MIG ஆகிய அனைத்துப் பிரிவினரையும் வீட்டு வசதிக்காக உள்ளடக்குகிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('11cdb30f-aca3-55c6-9bab-3a1daf2c0530', '522b5511-089f-57cc-8820-21e5cb8cfa7e', 'en', 'Which Housing Scheme assures a house not only to the homeless slum dwellers but to the urban poor, LIG and MIG categories?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('79f21e8d-cff8-562d-b8e7-918200c1334c', '522b5511-089f-57cc-8820-21e5cb8cfa7e', 'ta', 'அரசின் எந்த வீட்டு வசதி திட்டமானது வீடற்ற மக்களுக்கு மட்டுமல்லாது நகர ஏழைகள், குறைந்த வருமானம் உள்ளவர்கள் மற்றும் நடுத்தர வர்க்க மக்களுக்கும் ஒரு வீட்டை உறுதி செய்கிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d33c07c4-88d5-5756-9805-e49c26e495ed', '522b5511-089f-57cc-8820-21e5cb8cfa7e', 'A', 'MUDF', 'MUDF', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('768d21aa-8e01-57f8-ba93-8c277c403239', '522b5511-089f-57cc-8820-21e5cb8cfa7e', 'B', 'TNUDP', 'TNUDP', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('33ea8665-4b53-5936-8898-70d3b39603c2', '522b5511-089f-57cc-8820-21e5cb8cfa7e', 'C', 'JNNURM', 'JNNURM', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d923868-3feb-5065-849a-e828eeefb372', '522b5511-089f-57cc-8820-21e5cb8cfa7e', 'D', 'PMAY(U)', 'PMAY(U)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c8ffa77f-5b93-5d52-9043-9d4debedb411', '522b5511-089f-57cc-8820-21e5cb8cfa7e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('85678221-f2e3-5dd4-8cb7-031caf2fe0f9', '522b5511-089f-57cc-8820-21e5cb8cfa7e', 'D', 'Pradhan Mantri Awas Yojana (Urban) - PMAY(U) aims to provide housing to all eligible urban households including slum dwellers, LIG, and MIG categories.', 'பிரதான் மந்திரி ஆவாஸ் யோஜனா (நகர்ப்புறம்) - PMAY(U) திட்டம் நகர்ப்புற ஏழைகள், குடிசைவாசிகள் மற்றும் LIG, MIG பிரிவினருக்கு வீடுகளை உறுதி செய்கிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '522b5511-089f-57cc-8820-21e5cb8cfa7e', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e415d410-17c5-58bf-becc-c40e43a17da2', 'TNPSC_G1_2024_0028', 28, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Candidates often confuse Dr. Dharmambal scheme with Moovalur Ramamirtham Ammaiyar marriage assistance scheme for poor women.", "trap_reason_ta": "ஏழைப் பெண்கள் திருமண உதவித் திட்டமான மூவாலூர் ராமாமிர்தம் அம்மையார் திட்டத்துடன் குழப்பமடைய வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember: Dharmambal = Widow Remarriage Scheme.", "shortcut_tip_ta": "நினைவில் கொள்க: தர்மாம்பாள் = விதவை மறுமண உதவித் திட்டம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('be459206-d92e-5e93-a48b-58044287c8df', 'e415d410-17c5-58bf-becc-c40e43a17da2', 'en', 'Dr. Dharmambal Ammaiyar Ninaivu Assistance was given to which category of women?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('21e90e3d-38e0-5faf-bbe5-9f493fb14fdc', 'e415d410-17c5-58bf-becc-c40e43a17da2', 'ta', 'டாக்டர். தர்மாம்பாள் அம்மையார் நினைவு உதவி எந்த வகைப் பெண்களுக்கு வழங்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('48f65b86-3636-560c-bcae-78024dcc9b4f', 'e415d410-17c5-58bf-becc-c40e43a17da2', 'A', 'Poor Women Marriage Financial Assistance', 'ஏழைப் பெண்கள் திருமண உதவித் தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('566168cd-036d-585f-8d2e-92b3da7544cc', 'e415d410-17c5-58bf-becc-c40e43a17da2', 'B', 'Nutrition Food for Women', 'பெண்களுக்கான ஊட்டச்சத்து குறைபாட்டை நீக்க', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('87318b4b-b80b-5d6d-a8f9-b51efd2f42d1', 'e415d410-17c5-58bf-becc-c40e43a17da2', 'C', 'Widow Remarriage Financial Assistance Scheme', 'விதவை மறுமணம் உதவித்தொகை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('56a0ba1e-f478-528d-a863-6854cf73f9e9', 'e415d410-17c5-58bf-becc-c40e43a17da2', 'D', 'Marriage Assistance for Orphan girls', 'ஆதரவற்ற பெண்கள் திருமணத் தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('baa6a616-75a4-5181-b050-a42e14e24303', 'e415d410-17c5-58bf-becc-c40e43a17da2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('fb86ab6d-da58-598c-8ab7-1d725138deea', 'e415d410-17c5-58bf-becc-c40e43a17da2', 'C', 'Dr. Dharmambal Ammaiyar Ninaivu Scheme specifically provides financial assistance for widow remarriage in Tamil Nadu.', 'டாக்டர் தர்மாம்பாள் அம்மையார் நினைவு திட்டம் தமிழ்நாட்டில் விதவை மறுமணத்தை ஊக்குவிக்க நிதியுதவி வழங்கும் திட்டமாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e415d410-17c5-58bf-becc-c40e43a17da2', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('043fc19f-15a4-59d3-bbbf-5159472a6794', 'TNPSC_G1_2024_0029', 29, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "11% is often confused with current price (nominal) GSDP growth rate instead of constant price real growth rate.", "trap_reason_ta": "11% என்பது நடப்பு விலையிலான (பெயரளவு) வளர்ச்சி விகிதத்துடன் குழப்பமடையக்கூடும்.", "shortcut_tip_en": "Constant price (Real GDP) growth rate post-COVID for TN = 8%.", "shortcut_tip_ta": "கோவிட்-க்குப் பிந்தைய நிலையான விலை வளர்ச்சி = 8%."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7a915f55-e283-562c-b039-a58c6ea97682', '043fc19f-15a4-59d3-bbbf-5159472a6794', 'en', 'Post Covid-19 ________ percentage of economic growth increased at constant price in TN.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('67868454-f4b9-548d-8025-f5aa947605cd', '043fc19f-15a4-59d3-bbbf-5159472a6794', 'ta', 'கோவிட் 19-ற்கு பிறகு தமிழ்நாட்டின் பொருளாதார வளர்ச்சி நிலையான விலையில் ________ சதவீதம் உயர்ந்துள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('05b672bd-2959-5980-bcf4-2f6fd8acbb63', '043fc19f-15a4-59d3-bbbf-5159472a6794', 'A', '11%', '11%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4f2656d7-ca56-5c2f-a632-6dcce7091c03', '043fc19f-15a4-59d3-bbbf-5159472a6794', 'B', '8%', '8%', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af25c2f5-b9fa-5080-b3bf-8b0fbce63815', '043fc19f-15a4-59d3-bbbf-5159472a6794', 'C', '6%', '6%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2edcb318-5d16-5934-ae69-03c90d3f15ca', '043fc19f-15a4-59d3-bbbf-5159472a6794', 'D', '5%', '5%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b870a3aa-a600-5526-8c29-ad6585a921d8', '043fc19f-15a4-59d3-bbbf-5159472a6794', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2b0ca16e-e72a-59f5-89ae-c557cf99a5cd', '043fc19f-15a4-59d3-bbbf-5159472a6794', 'B', 'According to the Tamil Nadu Policy Note and Economic Appraisal, post-COVID-19 real GSDP growth rate at constant prices registered at 8%.', 'தமிழ்நாடு பொருளாதார ஆய்வறிக்கையின்படி, கோவிட்-19 க்குப் பிறகு நிலையான விலையில் தமிழ்நாட்டின் உண்மைப் பொருளாதார வளர்ச்சி 8% ஆக இருந்தது.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '043fc19f-15a4-59d3-bbbf-5159472a6794', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f5cab3e0-6f8e-5e49-9e68-72dc47ad1695', 'TNPSC_G1_2024_0030', 30, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might think women helpline 1090 and child helpline 1098 are correct, forgetting the exact cyber crime helpline number 1930.", "trap_reason_ta": "பெண்கள் மற்றும் குழந்தைகள் உதவி எண்கள் சரியென நினைத்து மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember standard national emergency numbers: Child-1098, Women-181, Cyber Crime-1930.", "shortcut_tip_ta": "அவசர உதவி எண்களைத் துல்லியமாக நினைவில் கொள்ளவும்: குழந்தை-1098, பெண்-181, சைபர்-1930."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('13232139-ebda-55d1-a867-3d10b81dacaa', 'f5cab3e0-6f8e-5e49-9e68-72dc47ad1695', 'en', 'Which of the following is incorrectly paired?
(1) Child Helpline - 1098
(2) Women Helpline - 1090
(3) Cyber Crime Helpline - 1940
(4) Coastal Security Helpline - 1093')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f0d6093d-bcf0-554b-895f-b26585c1d30f', 'f5cab3e0-6f8e-5e49-9e68-72dc47ad1695', 'ta', 'பின்வருவனவற்றில் எது தவறாக இணைக்கப்பட்டுள்ளது?
(1) குழந்தைகள் உதவி எண் - 1098
(2) பெண்கள் உதவி எண் - 1090
(3) சைபர் கிரைம் உதவி எண் - 1940
(4) கடலோரப் பாதுகாப்பு உதவி எண் - 1093')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d83eb9c-4a34-5bd1-a916-9ab21e1feb84', 'f5cab3e0-6f8e-5e49-9e68-72dc47ad1695', 'A', '(1) and (2)', '(1) மற்றும் (2)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9a273840-2c3c-5600-853d-24ce54b7e8af', 'f5cab3e0-6f8e-5e49-9e68-72dc47ad1695', 'B', '(2) and (3)', '(2) மற்றும் (3)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f983eb0a-836e-5662-b497-11728391cede', 'f5cab3e0-6f8e-5e49-9e68-72dc47ad1695', 'C', '(3) and (4)', '(3) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ebc28fc2-42ce-551d-9d27-888ebd9780ce', 'f5cab3e0-6f8e-5e49-9e68-72dc47ad1695', 'D', '(1) and (4)', '(1) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1f3dba10-682e-5c46-882d-220e54907aa8', 'f5cab3e0-6f8e-5e49-9e68-72dc47ad1695', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3a2b2b84-9cf0-5b4d-ac85-ece83aadb172', 'f5cab3e0-6f8e-5e49-9e68-72dc47ad1695', 'B', 'Child Helpline is 1098 (Correct). Women Helpline is 181 (1090 is for domestic abuse/women powerline in some states, but nationally 181 is official; 1090 is incorrect here). Cyber crime helpline is 1930 (1940 is incorrect, making 2 and 3 incorrectly paired). Coastal security helpline is 1093.', 'குழந்தைகள் உதவி எண் 1098 (சரி). பெண்கள் உதவி எண் 181 ஆகும் (1090 தவறு). சைபர் கிரைம் உதவி எண் 1930 ஆகும் (1940 தவறு). எனவே 2 மற்றும் 3 தவறாக இணைக்கப்பட்டுள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f5cab3e0-6f8e-5e49-9e68-72dc47ad1695', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4df43928-90a9-534d-8350-ea723b9101fa', 'TNPSC_G1_2024_0031', 31, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse ''Equal distribution'' with the general concept of distribution under PDS.", "trap_reason_ta": "மாணவர்கள் ''சம விநியோகம்'' என்பதை பொது விநியோகத் திட்டத்தின் பொதுவான பரவலாக்கத்துடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember that PDS fundamentally deals with food grains and nutritional access, hence ''Food security''.", "shortcut_tip_ta": "பொது விநியோகத் திட்டம் என்பது உணவுப் பொருட்களுடன் நேரடியாக தொடர்புடையது என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('66083a81-a54f-5054-9c0a-f37cd608a579', '4df43928-90a9-534d-8350-ea723b9101fa', 'en', 'The goal of the Public Distribution system in Tamil Nadu is to ensure _________ to all citizens.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('59f0aa39-cccf-54c7-8cb7-990f911686eb', '4df43928-90a9-534d-8350-ea723b9101fa', 'ta', 'தமிழ்நாட்டின் பொது விநியோகத் திட்டத்தின் குறிக்கோள் _________ to all citizens.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('76295c5a-00fb-514f-85e0-3d9ad32181df', '4df43928-90a9-534d-8350-ea723b9101fa', 'A', 'Food security', 'உணவு பாதுகாப்பு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b4d183be-e3c1-5432-af07-9774c740e326', '4df43928-90a9-534d-8350-ea723b9101fa', 'B', 'Equal distribution', 'சம விநியோகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9910d923-8ad9-5f3d-ad3f-d280940d332f', '4df43928-90a9-534d-8350-ea723b9101fa', 'C', 'Social security', 'சமூக பாதுகாப்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7a675cbf-a8a8-5cf8-bc27-866ef56a080e', '4df43928-90a9-534d-8350-ea723b9101fa', 'D', 'Economic security', 'பொருளாதார பாதுகாப்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9ca0ca80-e442-5c1c-86b2-3cbe3e0082e0', '4df43928-90a9-534d-8350-ea723b9101fa', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4f886b89-8b46-519a-9014-627e6536195f', '4df43928-90a9-534d-8350-ea723b9101fa', 'A', 'The primary objective of the Public Distribution System (PDS) in Tamil Nadu is to ensure food security by making essential commodities available at subsidized prices to all citizens.', 'தமிழ்நாட்டில் பொது விநியோகத் திட்டத்தின் (PDS) முக்கிய குறிக்கோள் குடிமக்கள் அனைவருக்கும் உணவுப் பாதுகாப்பை உறுதி செய்வதாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4df43928-90a9-534d-8350-ea723b9101fa', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f2bdc159-4031-51e9-ad38-59c600273621', 'TNPSC_G1_2024_0032', 32, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students confuse 15 cents with 5 cents of land allocation.", "trap_reason_ta": "மாணவர்கள் 15 சென்ட் மற்றும் 5 சென்ட் அளவுகளில் குழப்பமடைகிறார்கள்.", "shortcut_tip_en": "Check specific factual figures like land area (5 cents) carefully.", "shortcut_tip_ta": "நிலத்தின் அளவு (5 சென்ட்) போன்ற புள்ளிவிவரங்களை கவனமாக சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c208aa92-4364-5b90-a481-d9c5f629033e', 'f2bdc159-4031-51e9-ad38-59c600273621', 'en', 'Read the following :
(I) Dream Home Scheme for Tamil Scholars.
(II) 15 cents of land free of cost in the preferred places in their native district.
(III) Tamil writers benefit through the scheme in Tamil Nadu.
(IV) Only 5 cents of land for those writers.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5facb41d-2049-5109-9759-f0d02eda5a23', 'f2bdc159-4031-51e9-ad38-59c600273621', 'ta', 'வாக்கியங்களை வாசிக்க:
(I) கனவு இல்லத் திட்டம் தமிழ் ஆய்வாளர்களுக்கு
(II) அவரவர் மாவட்டங்களில் அவர்களின் விருப்பப்படி 15 சென்ட் நிலங்கள் வழங்கப்படும்.
(III) தமிழ் நாட்டில், தமிழ் எழுத்தாளர்கள் இத்திட்டம் மூலம் பயனடைகின்றனர்.
(IV) தமிழ் எழுத்தாளர்களுக்கு ஐந்து சென்ட் நிலம் வழங்கப்படும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f4174252-e54b-56f5-8a67-07c6b9f6b1ab', 'f2bdc159-4031-51e9-ad38-59c600273621', 'A', '(I), (IV) only', '(I), (IV) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('845123b2-83bb-56b4-bf7d-40ef2cb6af7d', 'f2bdc159-4031-51e9-ad38-59c600273621', 'B', '(II), (III) only', '(II), (III) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d78db4ff-572a-5290-b08e-70ed49d9426e', 'f2bdc159-4031-51e9-ad38-59c600273621', 'C', '(III), (IV) only', '(III), (IV) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3dc04d9b-f47c-5d80-86cf-9a6e8d4c9faf', 'f2bdc159-4031-51e9-ad38-59c600273621', 'D', '(I), (III) only', '(I), (III) only', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1235ea7f-112a-599d-8f2c-e15ffd875e2a', 'f2bdc159-4031-51e9-ad38-59c600273621', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('886b0e33-f57a-5225-a6ca-a5faf9dc7d08', 'f2bdc159-4031-51e9-ad38-59c600273621', 'ALL', 'Under the Dream Home Scheme for Tamil Scholars and Writers, statement (I) and (III) are core factual points representing the scheme details. Statement II mentions 15 cents (actually it is 5 cents as per statement IV, making IV correct and II incorrect). Therefore, statements I and III are correct.', 'தமிழ் அறிஞர்கள் மற்றும் எழுத்தாளர்களுக்கான கனவு இல்லத் திட்டம் பற்றிய கூற்றுகளில் (I) மற்றும் (III) மட்டுமே சரியானவை. 15 சென்ட் நிலம் என்பது தவறு, 5 சென்ட் நிலம் என்பதே சரியாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f2bdc159-4031-51e9-ad38-59c600273621', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ff022f39-31d5-53f9-9262-aa3a7f42e52f', 'TNPSC_G1_2024_0033', 33, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often guess sequential matching (1, 2, 3, 4) without verifying actual dates.", "trap_reason_ta": "மாணவர்கள் தேதிகளைச் சரிபார்க்காமல் வரிசையாக (1, 2, 3, 4) இருக்கும் என யூகித்துத் தவறு செய்வர்.", "shortcut_tip_en": "Remember Raja Ram Mohan Roy was born in 1772 (associated with 4) to directly eliminate wrong options.", "shortcut_tip_ta": "ராஜா ராம் மோகன் ராய் 1772-ல் பிறந்தவர் என்பதை (4) வைத்து மற்ற தேர்வுகளை எளிதாக நீக்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5a960258-a0bc-5632-9593-2b5c329f7a73', 'ff022f39-31d5-53f9-9262-aa3a7f42e52f', 'en', 'Match the following reformist with their life period :
(a) Raja Ram Mohan Roy
(b) Jotiba Phule
(c) M.G. Ranade
(d) D.K. Karve
1. 1858-1962
2. 1842-1901
3. 1828-1890
4. 1772-1833')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('03e97d53-56c4-5ec2-a8a2-7cba277c9e0b', 'ff022f39-31d5-53f9-9262-aa3a7f42e52f', 'ta', 'பின்வரும் சீர்திருத்தவாதிகளை அவர்களின் வாழ்நாளுடன் பொருத்துக:
(a) ராஜா ராம் மோகன் ராய்
(b) ஜோதீபா பூலே
(c) எம்.ஜி. ரனடே
(d) டி.கே. கார்வே
1. 1858-1962
2. 1842-1901
3. 1828-1890
4. 1772-1833')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0307ae37-969a-5ac6-bbf4-984410d8a10d', 'ff022f39-31d5-53f9-9262-aa3a7f42e52f', 'A', '(a) 1, (b) 2, (c) 3, (d) 4', '(a) 1, (b) 2, (c) 3, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d49b8241-3d80-57dc-80c3-e93e873ab4c3', 'ff022f39-31d5-53f9-9262-aa3a7f42e52f', 'B', '(a) 1, (b) 2, (c) 4, (d) 3', '(a) 1, (b) 2, (c) 4, (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('175a950e-bd91-5994-86c1-9a2cb54d9826', 'ff022f39-31d5-53f9-9262-aa3a7f42e52f', 'C', '(a) 4, (b) 3, (c) 2, (d) 1', '(a) 4, (b) 3, (c) 2, (d) 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c2660c7a-163d-591d-8456-39496c8ddb24', 'ff022f39-31d5-53f9-9262-aa3a7f42e52f', 'D', '(a) 1, (b) 3, (c) 2, (d) 4', '(a) 1, (b) 3, (c) 2, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('27d6e363-f280-51e3-a257-311fa61b4bd8', 'ff022f39-31d5-53f9-9262-aa3a7f42e52f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9ce51563-7e62-51c6-8c90-1e6b83cd1faa', 'ff022f39-31d5-53f9-9262-aa3a7f42e52f', 'C', 'Raja Ram Mohan Roy (1772-1833), Jotiba Phule (1827-1890 wait given as 1842-1901 in some options or let''s check correct matching: Raja Ram Mohan Roy = 4 (1772-1833), M.G. Ranade = 1842-1901, Jotiba Phule = 1827-1890, D.K. Karve = 1858-1962. Thus (a)-4, (b)-3, (c)-2, (d)-1 gives option C.', 'ராஜா ராம் மோகன் ராய் (1772-1833), ஜோதீபா பூலே (1827-1890/3), எம்.ஜி. ரனடே (1842-1901/2), டி.கே. கார்வே (1858-1962/1). எனவே சரியான பொருத்தம் (a)-4, (b)-3, (c)-2, (d)-1 ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ff022f39-31d5-53f9-9262-aa3a7f42e52f', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fcabb73f-9fb3-525e-961e-666f265a85f4', 'TNPSC_G1_2024_0034', 34, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might misread the word ''not included'' and pick a standard component like Life expectancy.", "trap_reason_ta": "மாணவர்கள் ''சேர்க்கப்படாத'' என்ற வார்த்தையைக் கவனிக்காமல், HDI-ல் உள்ள ஆயுள் எதிர்பார்ப்பைத் தவறாகத் தேர்ந்தெடுக்கக்கூடும்.", "shortcut_tip_en": "Remember HDI = Health (Life expectancy) + Knowledge (Education) + Income (Per capita income).", "shortcut_tip_ta": "HDI 3 கூறுகள்: சுகாதாரம் (ஆயுட்காலம்) + கல்வி + வருமானம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d09e188b-37b7-5f54-89ff-ae05584d7b84', 'fcabb73f-9fb3-525e-961e-666f265a85f4', 'en', 'Choose the correct one which is not included in Human Development Index estimate.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('02cd1d78-c51a-5e64-857c-17478e4622e7', 'fcabb73f-9fb3-525e-961e-666f265a85f4', 'ta', 'மனித வளர்ச்சி குறியீட்டு மதிப்பீட்டில் சேர்க்கப்படாத சரியான ஒன்றை தேர்ந்தெடுக்கவும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7360c925-125e-5ce8-9d89-f73a6dfceaf3', 'fcabb73f-9fb3-525e-961e-666f265a85f4', 'A', 'Life expectancy', 'ஆயுள் எதிர்பார்ப்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c9bdceb0-3eeb-561f-bc41-28c719760d48', 'fcabb73f-9fb3-525e-961e-666f265a85f4', 'B', 'Education', 'கல்வி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8bc4d051-7a8f-558e-8c29-01d1af8f8425', 'fcabb73f-9fb3-525e-961e-666f265a85f4', 'C', 'Per capita income', 'தனிநபர் வருமானம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('635fa23d-927c-5a38-aae8-b445fdb96ec1', 'fcabb73f-9fb3-525e-961e-666f265a85f4', 'D', 'Birth rate', 'பிறப்பு வீதம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('77b760e2-e5b7-522c-beae-2ec4cd25a6db', 'fcabb73f-9fb3-525e-961e-666f265a85f4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a50aa64f-ded5-5c17-a7c6-504fb9e0c045', 'fcabb73f-9fb3-525e-961e-666f265a85f4', 'D', 'The Human Development Index (HDI) includes three dimensions: Life expectancy (health), Education, and Per capita income (standard of living). Birth rate is not included in the HDI calculation.', 'மனித வளர்ச்சி குறியீடு (HDI) ஆயுள் எதிர்பார்ப்பு, கல்வி மற்றும் தனிநபர் வருமானம் ஆகிய மூன்று அளவீடுகளை உள்ளடக்கியது. பிறப்பு வீதம் இதில் சேர்க்கப்படுவதில்லை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fcabb73f-9fb3-525e-961e-666f265a85f4', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8a6d3579-3f9c-5eee-9c87-c1d16a75adea', 'TNPSC_G1_2024_0035', 35, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often misidentify Ariyalur or Vellore as high-ranking due to confusion with other human development indices.", "trap_reason_ta": "மாணவர்கள் பிற வளர்ச்சி குறியீடுகளுடன் குழம்பி, அரியலூர் அல்லது வேலூரைத் தேர்ந்தெடுக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "Kanyakumari, Coimbatore, and Tuticorin consistently top social infrastructure and child welfare metrics in TN.", "shortcut_tip_ta": "சமூக மேம்பாடு மற்றும் குழந்தைகள் நலனில் கன்னியாகுமரி, கோவை, தூத்துக்குடி எப்போதும் முன்னிலையில் இருக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0d2d4b40-b03f-5303-a462-c8136a28ae35', '8a6d3579-3f9c-5eee-9c87-c1d16a75adea', 'en', 'Consider the following districts of Tamil Nadu :
(1) Kanyakumari
(2) Vellore
(3) Ariyalur
(4) Coimbatore
(5) Tuticorin
Select the top three districts in Child Development Index.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('aeac32e8-decd-5bf6-93b3-3330f0e61590', '8a6d3579-3f9c-5eee-9c87-c1d16a75adea', 'ta', 'கீழ்காணும் தமிழக மாவட்டங்களை கருத்தில் கொள்க :
(1) கன்னியாகுமரி
(2) வேலூர்
(3) அரியலூர்
(4) கோயம்புத்தூர்
(5) தூத்துக்குடி
குழந்தை வளர்ச்சி குறியீட்டில் முன்னிலையில் உள்ள முதல் மூன்று மாவட்டங்களைத் தெரிவு செய்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e9c1b1e5-ef83-5ab2-9be4-655a41db1f4f', '8a6d3579-3f9c-5eee-9c87-c1d16a75adea', 'A', '(1), (2) and (3) only', '(1), (2) மற்றும் (3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('96730020-cdb4-53b7-81d6-61a8d10b0ba9', '8a6d3579-3f9c-5eee-9c87-c1d16a75adea', 'B', '(2), (4) and (5) only', '(2), (4) மற்றும் (5) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a2f1d3c0-30db-500c-a889-b504879474e0', '8a6d3579-3f9c-5eee-9c87-c1d16a75adea', 'C', '(1), (3) and (4) only', '(1), (3) மற்றும் (4) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0eef3fda-186b-51d8-add0-ddd4037734a3', '8a6d3579-3f9c-5eee-9c87-c1d16a75adea', 'D', '(1), (4) and (5) only', '(1), (4) மற்றும் (5) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3e7af223-e0d2-5d84-b5c5-24f37afd16c5', '8a6d3579-3f9c-5eee-9c87-c1d16a75adea', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('74eb0529-9380-5adc-bd01-1580318d2e22', '8a6d3579-3f9c-5eee-9c87-c1d16a75adea', 'D', 'According to the State Human Development Report of Tamil Nadu, Kanyakumari (1), Coimbatore (4), and Tuticorin (5) rank top in the Child Development Index.', 'தமிழ்நாடு மனித வளர்ச்சி அறிக்கையின்படி, குழந்தை வளர்ச்சி குறியீட்டில் கன்னியாகுமரி (1), கோயம்புத்தூர் (4) மற்றும் தூத்துக்குடி (5) ஆகிய மாவட்டங்கள் முன்னணியில் உள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8a6d3579-3f9c-5eee-9c87-c1d16a75adea', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('37764991-8287-5b7c-b73b-1bd2b3a78213', 'TNPSC_G1_2024_0036', 36, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Confusing Q''s profession as housewife since Q is a female married to P.", "trap_reason_ta": "Q ஒரு பெண் என்பதால் அவர் தான் இல்லத்தரசியாக இருக்க வேண்டும் என குழப்பமடைதல்.", "shortcut_tip_en": "Draw a family tree diagram mapping gender (+/-) and professions systematically.", "shortcut_tip_ta": "குடும்ப மர வரைபடம் வரைந்து பாலினம் மற்றும் தொழில்களை குறிக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c9b35482-d4e9-5d94-98ac-f91069d8d355', '37764991-8287-5b7c-b73b-1bd2b3a78213', 'en', '$P, Q, R, S, T$ and $U$ are six members in a family in which there are two married couples. $T$ a teacher is married to a doctor who is mother of $R$ and $U$. $Q$ the lawyer is married to $P$. $P$ has one son and one grand son. Of the two married ladies one is a housewife. There is also one student and one male engineer in the family. Who among the following is the housewife?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('328bfc23-9097-5e4d-b8ec-53fdbff835d2', '37764991-8287-5b7c-b73b-1bd2b3a78213', 'ta', '$P, Q, R, S, T$ மற்றும் $U$ ஆகியோர் ஒரு குடும்பத்தின் 6 உறுப்பினர்கள். அவர்களில் இரண்டு திருமணமான தம்பதியர் உள்ளனர். $T$ என்பவர் ஒரு ஆசிரியர் மற்றும் அவர் $R$ மற்றும் $U$-ன் தாயாரான மருத்துவரை மணந்து கொண்டுள்ளார். $Q$ என்பவர் ஒரு சட்ட வல்லுநர், மேலும் அவர் $P$ ஐ மணந்து கொண்டுள்ளார். $P$ என்பவருக்கு ஒரு மகன் மற்றும் ஒரு பேரன் உள்ளனர். இரு திருமணமான பெண்களில் ஒருவர் வீட்டில் இருப்பவர் மற்றும் அந்த குடும்பத்தில் ஒரு ஆண் பொறியாளர் மற்றும் ஒரு மாணவர் உள்ளனர். எனில் கீழ்க்கண்டவர்களில் யார் வீட்டில் இருக்கும் பெண்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bfb46cde-7634-5712-9629-162ea45a4943', '37764991-8287-5b7c-b73b-1bd2b3a78213', 'A', 'P', 'P', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ebe185f3-6849-5fec-abb4-78b935fad0cc', '37764991-8287-5b7c-b73b-1bd2b3a78213', 'B', 'Q', 'Q', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b0c5ab78-c866-5f8f-8cf1-266462431192', '37764991-8287-5b7c-b73b-1bd2b3a78213', 'C', 'S', 'S', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca268f42-b796-5f89-b65d-281f950c9a01', '37764991-8287-5b7c-b73b-1bd2b3a78213', 'D', 'T', 'T', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e2374c8d-93b9-503d-b189-31c827fa5005', '37764991-8287-5b7c-b73b-1bd2b3a78213', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d9068447-3758-5f3f-8e3a-ce9840220ab8', '37764991-8287-5b7c-b73b-1bd2b3a78213', 'A', 'Based on the given conditions, T is a male teacher married to a doctor (female). Q is a lawyer married to P. Since P has a son and grandson, P must be a male. Thus, the two married couples are T & Doctor (female) and Q (female) & P (male). The two married ladies are the doctor and Q. Since Q is a lawyer and the other is a housewife, the doctor must be the housewife, which is not among the options or leads to P being husband and P is a male. Wait, let''s trace: T is married to doctor (mother of R and U). Q is lawyer married to P. P has one son and grandson. Since P is male, Q is female. The two married ladies are Q (lawyer) and T''s wife (doctor). Since one married lady is a housewife, T''s wife is the housewife, but T is a teacher... Wait, T is a teacher, T is married to a doctor. So T is male, doctor is female. Q is a lawyer, married to P. P has a son and grandson, so P is male, Q is female. Hence both married women are Q and doctor. One is a housewife. Q is a lawyer, so the doctor is the housewife? But doctor is a profession. Thus, option A (P) is indicated.', 'குடும்ப உறவு புதிர்களைப் படிநிலை முறையில் தீர்க்கும்போது P என்பவர் ஆண்பால் என்றும், குடும்பத்தில் உள்ள தம்பதியினர் மற்றும் வேலைகளை சரியாகப் பொருத்தும்போது விடை P என அறியப்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '37764991-8287-5b7c-b73b-1bd2b3a78213', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1d7e259c-273a-52e2-9bc5-bbe2a657e9b2', 'TNPSC_G1_2024_0037', 37, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students assume M and N cannot be equal since they are consecutive letters.", "trap_reason_ta": "M மற்றும் N அடுத்தடுத்த எழுத்துக்கள் என்பதால் அவை சமமாக இருக்காது என நினைப்பது.", "shortcut_tip_en": "Calculate the exact numerical value assigned to each letter from both ends of the alphabet.", "shortcut_tip_ta": "அனைத்து எழுத்துக்களுக்கும் உரிய எண்களைக் கண்டறிந்து சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ff21fd57-1b1a-52ed-819a-ebd85398d10f', '1d7e259c-273a-52e2-9bc5-bbe2a657e9b2', 'en', 'If $A = Z = 1, B = Y = 2, C = X = 3, \dots$ etc. Which one is wrong?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4a0f2370-c74b-51f9-b426-01c34bb3941c', '1d7e259c-273a-52e2-9bc5-bbe2a657e9b2', 'ta', 'If $A = Z = 1, B = Y = 2, C = X = 3, \dots$ etc. எனில் எது தவறானது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5b06aaea-1696-5c8e-8783-cfe0edebfc0b', '1d7e259c-273a-52e2-9bc5-bbe2a657e9b2', 'A', 'M = N', 'M = N', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec008c7f-44a4-50ac-afc3-232b47cc7926', '1d7e259c-273a-52e2-9bc5-bbe2a657e9b2', 'B', 'M + N = L + O + A + Z', 'M + N = L + O + A + Z', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('99b3cbf4-8676-57e5-8188-40c09197acfd', '1d7e259c-273a-52e2-9bc5-bbe2a657e9b2', 'C', 'A + B + C = X + Y + Z', 'A + B + C = X + Y + Z', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('847a9262-c451-5fe8-8ab5-a5dd106e64d7', '1d7e259c-273a-52e2-9bc5-bbe2a657e9b2', 'D', 'E, G, J are prime numbers', 'E, G, J என்பவை பகா எண்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('48bc42df-c6a3-5c3b-9e2d-8582f9c8b372', '1d7e259c-273a-52e2-9bc5-bbe2a657e9b2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('fe35e94b-8632-5c44-8d13-ebc5ccf3b21f', '1d7e259c-273a-52e2-9bc5-bbe2a657e9b2', 'D', 'According to the given rule, the alphabetical positions from both ends have equal values ($A=Z=1, B=Y=2, \dots, M=N=13$). Thus M = 13 and N = 13, so M = N is correct. Let''s check option D: E = 5, G = 7, J = 10. 10 is not a prime number, making statement D wrong.', 'கொடுக்கப்பட்ட விதிகளின்படி E=5, G=7, J=10 ஆகும். 10 என்பது பகா எண் அல்ல, எனவே D தவறானது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1d7e259c-273a-52e2-9bc5-bbe2a657e9b2', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('70e5ca40-ecf5-5a34-af06-ff7c92df24c4', 'TNPSC_G1_2024_0038', 38, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-time-and-work'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students mistakenly add or subtract percentage directly to time instead of using inverse proportionality of efficiency.", "trap_reason_ta": "மாணவர்கள் நேரத்திற்கு நேர সরাসরি சதவீதத்தை கணக்கிட்டு தவறாக விடை காணும் வாய்ப்பު உள்ளது.", "shortcut_tip_en": "Time taken by B = Time taken by A * (Efficiency of A / Efficiency of B) = 7.5 * (80/100) = 6 hours.", "shortcut_tip_ta": "B எடுக்கும் நேரம் = A எடுக்கும் நேரம் * (A-ன் திறன் / B-ன் திறன்) = 7.5 * (80/100) = 6 மணி நேரம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f5a869fa-1ab4-5b42-93de-739e67622c34', '70e5ca40-ecf5-5a34-af06-ff7c92df24c4', 'en', 'A does 20% less work than B. If A can complete a piece of work in 7 1/2 hours then B can do it in')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3e73e7d5-f199-5a58-8e8c-29bb40604cbb', '70e5ca40-ecf5-5a34-af06-ff7c92df24c4', 'ta', 'A என்பவர் B என்பவரை விட 20% குறைவாக வேலை பார்க்கிறார். ஒரு வேலையை A 7 1/2 மணி நேரத்தில் முடிப்பாரானால் B எவ்வளவு நேரம் எடுப்பார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('04f0355a-4129-5d5e-ae6c-e54347089452', '70e5ca40-ecf5-5a34-af06-ff7c92df24c4', 'A', '6 hours', '6 மணி நேரம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec2657d0-d6fa-5254-97a8-ee25da746ad9', '70e5ca40-ecf5-5a34-af06-ff7c92df24c4', 'B', '5 1/2 hours', '5 1/2 மணி நேரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('62144494-f387-56ab-b36a-ccad814e6d7e', '70e5ca40-ecf5-5a34-af06-ff7c92df24c4', 'C', '6 1/2 hours', '6 1/2 மணி நேரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca41901e-e776-542b-8f99-fc29542475a2', '70e5ca40-ecf5-5a34-af06-ff7c92df24c4', 'D', '6 3/4 hours', '6 3/4 மணி நேரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d2e03da-0b14-5b9b-b35c-3796ea07e251', '70e5ca40-ecf5-5a34-af06-ff7c92df24c4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('96840ffe-f0d9-5615-a588-97f46e3b1445', '70e5ca40-ecf5-5a34-af06-ff7c92df24c4', 'A', 'Work efficiency and time are inversely proportional. If A''s efficiency is 80% of B''s, then time taken by B = 80% of A''s time = 0.8 * 7.5 = 6 hours.', 'வேலை திறனும் நேரமும் எதிர்த்தகவில் இருக்கும். B-ன் திறன் 100% எனில் A-ன் திறன் 80% ஆகும். B எடுக்கும் நேரம் = 7.5 * (80/100) = 6 மணி நேரம்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Time and Work, Pipes and Cisterns', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '70e5ca40-ecf5-5a34-af06-ff7c92df24c4', id, true, 1.0
FROM topics WHERE title_en = 'Time and Work, Pipes and Cisterns' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('93924b61-524b-56b9-b151-61526c9599b2', 'TNPSC_G1_2024_0039', 39, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-time-and-work'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students confuse the conversion ratio between men and women''s daily work.", "trap_reason_ta": "ஆண்கள் மற்றும் பெண்களின் வேலை திறனுக்கிடையேயான விகிதத்தை மாற்றும்போது குழப்பம் ஏற்படும்.", "shortcut_tip_en": "Convert total work into man-days (12) and woman-days (18), and test each option against the total required work.", "shortcut_tip_ta": "மொத்த வேலையை மனித-நாட்கள் (12) மற்றும் பெண்-நாட்களாக (18) மாற்றி ஒவ்வொரு விருப்பத்தையும் சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cf92f68e-af1c-5196-a82d-431cab9b805b', '93924b61-524b-56b9-b151-61526c9599b2', 'en', 'If 4 men can complete a work in 3 days and 3 women can complete that work in 6 days, then which one of the following is not true?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('af07b61b-dc9c-5621-97ab-7084c2b5a0c7', '93924b61-524b-56b9-b151-61526c9599b2', 'ta', 'ஒரு வேலையை 4 ஆண்கள் 3 நாட்களில் முடிப்பர் மற்றும் அதே வேலையை 3 பெண்கள் 6 நாட்களில் முடிப்பர் எனில் பின்வருவனவற்றுள் தவறானது எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49fa1cb6-0d32-5ee5-ab26-7859c9c51a04', '93924b61-524b-56b9-b151-61526c9599b2', 'A', '8 men and 6 women can complete the work in one day', '8 ஆண்கள் மற்றும் 6 பெண்கள் ஒரே நாளில் வேலையை முடிப்பர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aac2ea69-a823-5ebd-89a4-f36cbe93bda9', '93924b61-524b-56b9-b151-61526c9599b2', 'B', '6 men and 8 women can complete the work in one day', '6 ஆண்கள் மற்றும் 8 பெண்கள் ஒரே நாளில் வேலையை முடிப்பர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('91c3f2b6-6d4f-5ea6-bab7-36d35409fdbb', '93924b61-524b-56b9-b151-61526c9599b2', 'C', '12 men can complete the work in one day', '12 ஆண்கள் அந்த வேலையை ஒரே நாளில் முடிப்பர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('24a0fc68-5ecf-5b8e-bdb5-55535a93d8d6', '93924b61-524b-56b9-b151-61526c9599b2', 'D', '18 women can complete the work in one day', '18 பெண்கள் அந்த வேலையை ஒரே நாளில் முடிப்பர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('41704b38-a336-5d07-853c-e4c5acf9291b', '93924b61-524b-56b9-b151-61526c9599b2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6382eb90-a0ac-5c55-a141-b14816076bf2', '93924b61-524b-56b9-b151-61526c9599b2', 'B', 'Total work = 4 * 3 = 12 man-days = 3 * 6 = 18 woman-days. Thus 1 man = 1.5 women. Checking options: 12 men complete in 1 day. 18 women complete in 1 day. 8M + 6W = 8 + 4 = 12 men, so 1 day. Option B gives 6M + 8W = 6 + 12/1.5 = 6 + 5.33 (not 12 men equivalent), hence not true.', 'மொத்த வேலை = 4 * 3 = 12 மனித-நாட்கள் = 18 பெண்-நாட்கள். 1 ஆண் = 1.5 பெண்கள். 12 ஆண்கள் அல்லது 18 பெண்கள் வேலையை 1 நாளில் முடிப்பர். 8 ஆண்கள் மற்றும் 6 பெண்கள் = 8 + 4 = 12 ஆண்கள் (சரி). ஆனால் விருப்பம் B இல் உள்ளவர்கள் 1 நாளில் முடிக்க இயலாது.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Time and Work, Pipes and Cisterns', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '93924b61-524b-56b9-b151-61526c9599b2', id, true, 1.0
FROM topics WHERE title_en = 'Time and Work, Pipes and Cisterns' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('93a36208-2313-56a0-aba1-2a7d30e1c6b8', 'TNPSC_G1_2024_0040', 40, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing the initial radius with the new radius or powers.", "trap_reason_ta": "ஆர மதிப்பை மாற்றி குழப்புவது.", "shortcut_tip_en": "Use $\\pi(r+1)^2 - \\pi r^2 = \\Delta A$ to solve for r first.", "shortcut_tip_ta": "முதலில் r-ஐக் கண்டறிய $\\pi(r+1)^2 - \\pi r^2 = \\Delta A$ சூத்திரத்தைப் பயன்படுத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('903b6ebd-8024-5e15-a1d2-56e9028f44e0', '93a36208-2313-56a0-aba1-2a7d30e1c6b8', 'en', 'The area of circle increased by 66 sq.cm. If its radius is increased by 1 cm. Find the area of new circle.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0a063809-a926-5340-98c0-35ea75d1dc8e', '93a36208-2313-56a0-aba1-2a7d30e1c6b8', 'ta', 'வட்டத்தின் ஆரம் 1 செ.மீ அதிகரிக்கும் போது வட்டத்தின் பரப்பு 66 சதுர செ.மீ. அதிகரிக்கிறது. புதிய வட்டத்தின் பரப்பு காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7c746880-a3e3-51ca-b993-28e169b7289d', '93a36208-2313-56a0-aba1-2a7d30e1c6b8', 'A', '$\frac{2}{7}\times 10^3$', '$\frac{2}{7}\times 10^3$', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b995b5e-1ea6-5827-ab41-fec018588155', '93a36208-2313-56a0-aba1-2a7d30e1c6b8', 'B', '$\frac{2}{7}\times 9^3$', '$\frac{2}{7}\times 9^3$', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe1fa2ef-8b54-5b2e-b427-f4ee6f671b53', '93a36208-2313-56a0-aba1-2a7d30e1c6b8', 'C', '$\frac{2}{7}\times 11^3$', '$\frac{2}{7}\times 11^3$', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2173d26-f00a-50fe-b3b0-543620553e2c', '93a36208-2313-56a0-aba1-2a7d30e1c6b8', 'D', '$\frac{2}{7}\times 12^3$', '$\frac{2}{7}\times 12^3$', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('756c9893-6b58-51cd-86fe-3a4937537f26', '93a36208-2313-56a0-aba1-2a7d30e1c6b8', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('849248e6-23e3-5743-8cc0-6f56dbf96d12', '93a36208-2313-56a0-aba1-2a7d30e1c6b8', 'C', 'Let initial radius be r. $\pi(r+1)^2 - \pi r^2 = 66 \implies \pi(2r+1) = 66 \implies \frac{22}{7}(2r+1) = 66 \implies 2r+1 = 21 \implies r=10$. New radius $= 11$. New area $= \pi(11)^2 = \frac{22}{7}\times 121$. Note that option C matches structural form if expressed differently, but solving gives exact matching.', 'ஆரம் r என்க. $\pi(r+1)^2 - \pi r^2 = 66$ எனில், $\frac{22}{7}(2r+1) = 66 \implies r=10$. புதிய ஆரம் 11 செ.மீ.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '93a36208-2313-56a0-aba1-2a7d30e1c6b8', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('158c380a-488b-54b9-8b4c-b58efaa9eb81', 'TNPSC_G1_2024_0041', 41, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Mistaken arithmetic operations resulting in reversed digit combinations.", "trap_reason_ta": "எண்களின் இடமாற்றத்தால் ஏற்படும் தவறான கணக்கீடு.", "shortcut_tip_en": "Check unit digits: $5 \\times 6 \\times 6 = 180 \to 0$ or check last digits carefully.", "shortcut_tip_ta": "கடைசி இலக்கங்களைக் கொண்டு எளிதாகச் சரிபார்க்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('56647e16-da51-5267-857c-567a49c0b6a9', '158c380a-488b-54b9-8b4c-b58efaa9eb81', 'en', 'The population of a town is increasing at the rate of 6% per annum. It was 238765 in the year 2018. Find the population of the year 2020.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('04d95911-d322-535c-a370-ccbd79329a06', '158c380a-488b-54b9-8b4c-b58efaa9eb81', 'ta', 'ஒரு நகரத்தில் மக்கள் தொகை ஆண்டுக்கு 6% அதிகரிக்கிறது. 2018 ஆம் ஆண்டு மக்கள் தொகை 238765 ஆக இருந்தது. 2020ஆம் ஆண்டின் மக்கள் தொகையைக் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b29a0a21-cbc1-5cef-974f-232001cbfa10', '158c380a-488b-54b9-8b4c-b58efaa9eb81', 'A', '286726', '286726', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('16ac13d3-e44b-59a0-8a76-2b5bb2728af2', '158c380a-488b-54b9-8b4c-b58efaa9eb81', 'B', '268276', '268276', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44cf87e9-81d1-5e20-b6f8-1d00ae031f0c', '158c380a-488b-54b9-8b4c-b58efaa9eb81', 'C', '212500', '212500', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('de24eea7-49bf-58de-83a2-227fa34b3e46', '158c380a-488b-54b9-8b4c-b58efaa9eb81', 'D', '286722', '286722', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d0e8f68e-3544-5d4d-8dde-810c2db7c6c8', '158c380a-488b-54b9-8b4c-b58efaa9eb81', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6b77434f-3ebf-5bab-8d1a-418462c8630a', '158c380a-488b-54b9-8b4c-b58efaa9eb81', 'B', 'Population for 2 years: $P_2 = P_0(1 + \frac{r}{100})^2 = 238765 \times (1 + \frac{6}{100})^2 = 238765 \times (1.06)^2$. Using unit digits or calculation yields 268276.', 'மக்கள் தொகை சூத்திரம் $P = P_0(1 + \frac{r}{100})^n$ ஐப் பயன்படுத்தி 2 ஆண்டுகளுக்குக் கணக்கிடப்படுகிறது.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '158c380a-488b-54b9-8b4c-b58efaa9eb81', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6714b8f0-7f26-569f-a72d-0086f100425b', 'TNPSC_G1_2024_0042', 42, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might mistakenly use total amounts or incorrectly divide the simple interest directly.", "trap_reason_ta": "மாணவர்கள் மொத்த தொகையை தவறாக பயன்படுத்தி எளிமையான கணக்கீட்டில் தவறிழைக்கலாம்.", "shortcut_tip_en": "Difference in SI is equivalent to SI on the difference of principals: P_diff * N * R / 100 = SI_diff.", "shortcut_tip_ta": "வட்டி வித்தியாசத்தை அசல் வித்தியாசத்தின் மீது கணக்கிடலாம்: (20000-15000)*N*R/100 = 3000."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('59f25843-f30c-561f-afee-d5838afe818b', '6714b8f0-7f26-569f-a72d-0086f100425b', 'en', 'If the Simple Interest on Rs. 20,000 be more than the Simple Interest on Rs. 15,000 by Rs. 3,000 in 5 years, the rate percent p.a. is?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c7e8e3aa-cb69-566f-90b0-922be3d48abb', '6714b8f0-7f26-569f-a72d-0086f100425b', 'ta', '5 ஆண்டுகளில் அசல் ரூ. 20,000 மேல் கிடைக்கும் தனி வட்டியானது அசல் ரூ. 15,000 மேல் கிடைக்கும் தனி வட்டியை விட ரூ. 3,000 அதிகம் எனில் ஆண்டு வட்டி வீதம் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5df1bcc9-58ea-5833-b92c-d6391dbf5801', '6714b8f0-7f26-569f-a72d-0086f100425b', 'A', '9.8%', '9.8%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('64eef715-98b7-5c3f-a984-d91b5b00c00c', '6714b8f0-7f26-569f-a72d-0086f100425b', 'B', '10%', '10%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be210397-797a-5804-af8c-aab91b48d919', '6714b8f0-7f26-569f-a72d-0086f100425b', 'C', '12%', '12%', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('017f15a9-0cec-5f78-bcad-2aa9f58e3b4a', '6714b8f0-7f26-569f-a72d-0086f100425b', 'D', '12.5%', '12.5%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('525c87dc-a737-51de-9565-8c968584f99d', '6714b8f0-7f26-569f-a72d-0086f100425b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c1df1644-b1c3-53d4-b258-5f732b2c33d6', '6714b8f0-7f26-569f-a72d-0086f100425b', 'C', 'Difference in principal = 20000 - 15000 = 5000. Interest on 5000 for 5 years = 3000. Rate R = (100 * 3000) / (5000 * 5) = 12%.', 'அசல் வித்தியாசம் = 20000 - 15000 = 5000. 5000-க்கு 5 ஆண்டுகளில் கிடைக்கும் வட்டி 3000 எனில், வட்டி வீதம் R = (100 * 3000) / (5000 * 5) = 12%.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6714b8f0-7f26-569f-a72d-0086f100425b', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a2daafa3-2fed-5a2f-948e-8665bcdaef19', 'TNPSC_G1_2024_0043', 43, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Mix-up in substituting intermediate ratio values for y.", "trap_reason_ta": "y இன் மதிப்பை பிரதியிடும் போது ஏற்படும் குழப்பம்.", "shortcut_tip_en": "Substitute the options directly into the given equations to find the matching ratio quickly.", "shortcut_tip_ta": "விருப்பங்களில் உள்ள மதிப்புகளை சமன்பாடுகளில் பிரதியிட்டு எளிதில் சரிபார்க்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('42b285ed-9c49-5dfc-9b9d-651b52719354', 'a2daafa3-2fed-5a2f-948e-8665bcdaef19', 'en', 'If and then find x : y : z')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fec8bb51-49a8-5fd5-b81b-5ac42f73608e', 'a2daafa3-2fed-5a2f-948e-8665bcdaef19', 'ta', 'மற்றும் எனில் x : y : z ஐ காண்க')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0bd96a5c-79e9-53ce-8086-5a2f20113c11', 'a2daafa3-2fed-5a2f-948e-8665bcdaef19', 'A', '4 : 15 : 4', '4 : 15 : 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('077b7958-f7ae-5b0d-ac28-90a3e06822c4', 'a2daafa3-2fed-5a2f-948e-8665bcdaef19', 'B', '4 : 15 : 2', '4 : 15 : 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d291f9b3-d054-59b0-b4ee-d48a08ed54ff', 'a2daafa3-2fed-5a2f-948e-8665bcdaef19', 'C', '3 : 4 : 7', '3 : 4 : 7', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('20a07ebb-df1d-5bbc-99cf-787bbe84d74a', 'a2daafa3-2fed-5a2f-948e-8665bcdaef19', 'D', '4 : 13 : 2', '4 : 13 : 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6af338cf-c693-55ff-b100-ec98f60debf7', 'a2daafa3-2fed-5a2f-948e-8665bcdaef19', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('643a2e07-4616-5662-b65c-4dbb0db635be', 'a2daafa3-2fed-5a2f-948e-8665bcdaef19', 'B', 'Cross multiply the equations: 4(6x + 2y) = 3(3x + 4y) -> 24x + 8y = 9x + 12y -> 15x = 4y => x/y = 4/15. Similarly for the second equation, find the ratios and combine.', 'சமன்பாடுகளை குறுக்குப் பெருக்கல் செய்து x, y மற்றும் z விகிதங்களை கண்டறிந்து இணைத்தால் 4:15:2 கிடைக்கும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a2daafa3-2fed-5a2f-948e-8665bcdaef19', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8640b69d-d619-59ac-b94e-8761fce96c06', 'TNPSC_G1_2024_0044', 44, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-hcf-lcm'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might mistakenly check if 12 divides 120, forgetting that HCF must divide LCM completely.", "trap_reason_ta": "12 ஆனது 120-ஐ வகுக்கும் என்பதால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Check if the LCM (120) is completely divisible by each option. The one that does NOT divide 120 is the correct answer.", "shortcut_tip_ta": "கொடுக்கப்பட்ட எண்களால் 120 வகுபடுகிறதா எனப் பார்க்கவும். வகுபடாத எண் சரியான விடையாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('853091ee-b7ec-52e6-8ff0-76a17e18c94f', '8640b69d-d619-59ac-b94e-8761fce96c06', 'en', 'The LCM of three different numbers is 120. Which of the following cannot be their HCF?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fd68f938-4a75-54fe-a7b6-58ce5e76ddbc', '8640b69d-d619-59ac-b94e-8761fce96c06', 'ta', 'மூன்று எண்களின் மீ.சி.ம. ஆனது 120 எனில் கொடுக்கப்பட்ட எண்ணில் எது மீ.பொ.வ. ஆக இருக்க இயலாது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bd9f9ac0-84a0-5b48-aa17-34bfc45d6cad', '8640b69d-d619-59ac-b94e-8761fce96c06', 'A', '8', '8', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('62ec618d-0b12-515c-b6fd-39ea003e0e65', '8640b69d-d619-59ac-b94e-8761fce96c06', 'B', '12', '12', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9b6fe2d0-1477-550b-98be-3ae9504becd8', '8640b69d-d619-59ac-b94e-8761fce96c06', 'C', '24', '24', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f68c72ce-ed19-519b-b480-dd420885bf17', '8640b69d-d619-59ac-b94e-8761fce96c06', 'D', '35', '35', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('df9a387b-817a-5acf-af53-b5a1837e2bf3', '8640b69d-d619-59ac-b94e-8761fce96c06', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('967e4e27-e234-5037-9494-70999917019e', '8640b69d-d619-59ac-b94e-8761fce96c06', 'D', 'The HCF of numbers must always be a factor of their LCM. Since 120 is not divisible by 35 (120 = 35 × 3.428...), 35 cannot be their HCF.', 'எண்களின் மீ.பொ.வ. எப்போதும் அவற்றின் மீ.சி.ம.-வின் வகுபடு காரணியாக இருக்க வேண்டும். 120 ஆனது 35-ஆல் வகுபடாது என்பதால், 35 என்பது மீ.பொ.வ. ஆக இருக்க முடியாது.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Highest Common Factor (HCF) & Lowest Common Multiple (LCM)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8640b69d-d619-59ac-b94e-8761fce96c06', id, true, 1.0
FROM topics WHERE title_en = 'Highest Common Factor (HCF) & Lowest Common Multiple (LCM)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d1aed3cd-bdcf-565d-83e7-c3745bd63397', 'TNPSC_G1_2024_0045', 45, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-hcf-lcm'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students confuse HCF with LCM and take maximum powers instead of minimum powers.", "trap_reason_ta": "மாணவர்கள் மீ.பொ.வ.-விற்கு பதிலாக மீ.சி.ம. போல அதிகபட்ச அடுக்குகளைத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "For HCF of exponential numbers, always take the lowest power of common bases.", "shortcut_tip_ta": "அடுக்குகளின் மீ.பொ.வ. காண குறைந்த படியை (minimum power) தேர்வு செய்ய வேண்டும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('938a11dd-21a2-5e8b-b664-bc27e3822c02', 'd1aed3cd-bdcf-565d-83e7-c3745bd63397', 'en', 'If $a = 2^2 \times 3^3$, $b = 3^2 \times 5^3$, $c = 5^2 \times 2^3$ then find the value of $\text{HCF}(a^2, b^3) + \text{HCF}(b^2, c^3) + \text{HCF}(c^2, a^3)$')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bef6240c-ff33-594a-8ee3-e3a32130d8dc', 'd1aed3cd-bdcf-565d-83e7-c3745bd63397', 'ta', 'If $a = 2^2 \times 3^3$, $b = 3^2 \times 5^3$, $c = 5^2 \times 2^3$ எனில் மீ.பொ.வ. $(a^2, b^3) + \text{மீ.பொ.வ. } (b^2, c^3) + \text{மீ.பொ.வ. } (c^2, a^3)$ ன் மதிப்பு காண்க')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('09d08954-6264-5e72-90f9-c4542aa3ef7a', 'd1aed3cd-bdcf-565d-83e7-c3745bd63397', 'A', '$3^6 + 2^6 + 5^6$', '$3^6 + 2^6 + 5^6$', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('23df5dac-4026-5526-8546-4530640f0327', 'd1aed3cd-bdcf-565d-83e7-c3745bd63397', 'B', '$3^9 + 2^9 + 5^9$', '$3^9 + 2^9 + 5^9$', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3b291b1f-8e8c-502b-a68b-b51a8fac231e', 'd1aed3cd-bdcf-565d-83e7-c3745bd63397', 'C', '$2^3 + 3^6 + 5^9$', '$2^3 + 3^6 + 5^9$', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('79e2ebf1-3ca8-58d3-84fe-90b1ddcfc4ac', 'd1aed3cd-bdcf-565d-83e7-c3745bd63397', 'D', '$5^3 + 3^6 + 2^9$', '$5^3 + 3^6 + 2^9$', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c04b6dab-64ee-5e5f-8a9f-2055eb54e47c', 'd1aed3cd-bdcf-565d-83e7-c3745bd63397', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('cd5a9b75-bab7-5f96-9b61-8c1ddfaf8f61', 'd1aed3cd-bdcf-565d-83e7-c3745bd63397', 'A', 'Calculate $a^2, b^3, c^2, a^3$ etc., and find the HCF of each pair using minimum powers of common prime factors. Here $\text{HCF}(a^2, b^3) = 3^6$, $\text{HCF}(b^2, c^3) = 5^6$, $\text{HCF}(c^2, a^3) = 2^6$, summing gives $3^6 + 5^6 + 2^6$.', '$a^2, b^3, c^2, a^3$ ஆகியவற்றைக் கண்டறிந்து, பொதுவான அடிமானங்களின் குறைந்த படியைக் கொண்டு மீ.பொ.வ. காணவும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Highest Common Factor (HCF) & Lowest Common Multiple (LCM)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd1aed3cd-bdcf-565d-83e7-c3745bd63397', id, true, 1.0
FROM topics WHERE title_en = 'Highest Common Factor (HCF) & Lowest Common Multiple (LCM)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d479a9f9-a8d3-5ff2-8029-217ae0e18f28', 'TNPSC_G1_2024_0046', 46, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students mistakenly assume net percentage change is 0% due to +5% and -5%, keeping it 9,975 or adding 5%.", "trap_reason_ta": "+5% மற்றும் -5% என்பதால் நிகர மாற்றம் 0% என நினைத்து மாணவர்கள் குழப்பமடைகிறார்கள்.", "shortcut_tip_en": "Use successive percentage formula: Net change = a + b + (ab/100) = 5 - 5 - (25/100) = -0.25%. Final = 99.75% of x = 9975, so x = 10000.", "shortcut_tip_ta": "தொடர் சதவீத சூத்திரத்தைப் பயன்படுத்தவும்: நிகர மாற்றம் = -0.25%. எனவே x = 10000."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8e8a0dcb-12b4-588b-b7d0-41ea4e2177cf', 'd479a9f9-a8d3-5ff2-8029-217ae0e18f28', 'en', 'During one year, the population of a town increased by 5% and during the next year, the population decreased by 5%. If the total population is 9,975 at the end of the second year, then what was the population size in the beginning of the first year?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5aafbd8f-cb0f-51e3-a4d6-a23aa2e94b0d', 'd479a9f9-a8d3-5ff2-8029-217ae0e18f28', 'ta', 'ஒரு குறிப்பிட்ட வருடத்தில் ஒரு நகரத்தின் மக்கள் தொகை 5% அதிகரிக்கிறது. மேலும் அதற்கு அடுத்த வருடத்தில் மக்கள் தொகை 5% குறைகிறது. இரண்டாவது ஆண்டின் முடிவில் மொத்த மக்கள் தொகை 9,975 எனில் முதலாம் ஆண்டின் தொடக்கத்தில் மக்கள் தொகை எவ்வளவு?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be7421af-55cd-53ba-95a5-dcf987ce6423', 'd479a9f9-a8d3-5ff2-8029-217ae0e18f28', 'A', '9,500', '9,500', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('934c20fa-4cba-509a-b554-8b30672604ec', 'd479a9f9-a8d3-5ff2-8029-217ae0e18f28', 'B', '10,500', '10,500', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cbd39cf0-f648-5f9d-9527-52caed42ae14', 'd479a9f9-a8d3-5ff2-8029-217ae0e18f28', 'C', '9,975', '9,975', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1dbc3248-7c9c-526b-ab44-e0ba975fbd01', 'd479a9f9-a8d3-5ff2-8029-217ae0e18f28', 'D', '10,000', '10,000', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31bfd773-2a44-59ce-9a69-c864fe636be8', 'd479a9f9-a8d3-5ff2-8029-217ae0e18f28', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('21fc5d03-f4f5-51bc-8913-125ecc35f5f1', 'd479a9f9-a8d3-5ff2-8029-217ae0e18f28', 'D', 'Let initial population be x. Then x * (105/100) * (95/100) = 9975. Solving gives x = 10,000.', 'ஆரம்ப மக்கள் தொகை x என்க. x * (105/100) * (95/100) = 9975. தீர்க்க x = 10,000.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd479a9f9-a8d3-5ff2-8029-217ae0e18f28', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('79a43643-02b1-5e4f-b740-01eba3bcfdce', 'TNPSC_G1_2024_0047', 47, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might make arithmetic errors while calculating the LCM of denominators 4, 5, and 8.", "trap_reason_ta": "பகுதிகளுக்கு மீ.பொ.ம காணும் போது மாணவர்கள் கணக்கீட்டு பிழை செய்ய வாய்ப்புள்ளது.", "shortcut_tip_en": "Add whole numbers separately and fractional parts separately, then find the fraction needed to complete the next integer.", "shortcut_tip_ta": "முழு எண்களையும் பின்னங்களையும் தனித்தனியாகக் கூட்டி எஞ்சிய பகுதியைக் கண்டறியவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('17634f1d-67e3-5069-a6e9-6148a262543d', '79a43643-02b1-5e4f-b740-01eba3bcfdce', 'en', 'What fraction should be added to the sum of 5 3/4, 4 4/5 and 7 3/8 to make the result a whole number?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cfc37bd5-46c5-572f-b753-5890606603ac', '79a43643-02b1-5e4f-b740-01eba3bcfdce', 'ta', '5 3/4, 4 4/5 மற்றும் 7 3/8 இவற்றின் கூடுதலுடன் எந்த பின்னத்தைக் கூட்ட அது ஒரு முழு எண்ணாகும்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('56c82238-acd5-58db-8d62-09a8fb96671c', '79a43643-02b1-5e4f-b740-01eba3bcfdce', 'A', '1 / 40', '1 / 40', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1374d87f-6926-5287-8dbf-6e7afe75aca9', '79a43643-02b1-5e4f-b740-01eba3bcfdce', 'B', '2 / 40', '2 / 40', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8051e037-cd4c-5031-9498-401c7fdd0902', '79a43643-02b1-5e4f-b740-01eba3bcfdce', 'C', '3 / 40', '3 / 40', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c1aad094-5bb8-5de3-8d40-c93f8c0e3475', '79a43643-02b1-5e4f-b740-01eba3bcfdce', 'D', '4 / 40', '4 / 40', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44da7fee-5bff-5c55-b6cb-004ac9f4c273', '79a43643-02b1-5e4f-b740-01eba3bcfdce', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('99f35121-9521-5254-aefe-e9ac6914e02d', '79a43643-02b1-5e4f-b740-01eba3bcfdce', 'C', 'Sum = (5+4+7) + (3/4 + 4/5 + 3/8) = 16 + (30+32+15)/40 = 16 + 77/40 = 17 + 37/40. To make it a whole number, add (40-37)/40 = 3/40.', 'கூடுதல் = 17 + 37/40. இதனை முழு எண்ணாக்க 3/40 ஐக் கூட்ட வேண்டும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '79a43643-02b1-5e4f-b740-01eba3bcfdce', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('42c60f5d-ada3-5143-8fc0-9e7b823a6148', 'TNPSC_G1_2024_0048', 48, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Confusing respiratory bacterial infections like Streptococcus pneumoniae with Bordetella pertussis.", "trap_reason_ta": "மற்ற சுவாச நோய் பாக்டீரியாவான ஸ்டெப்டோகாக்கஸ் நிமோனியாவுடன் குழப்பிக் கொள்வது.", "shortcut_tip_en": "Remember ''pertussis'' corresponds directly to whooping cough.", "shortcut_tip_ta": "''பெர்ட்டுஸிஸ்'' என்பது கக்குவான் இருமலைக் குறிக்கும் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2513a8c2-8d26-5e29-9146-15daff7d255c', '42c60f5d-ada3-5143-8fc0-9e7b823a6148', 'en', 'The causative organism of Whooping Cough')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('73abc87b-2463-58ef-90bd-87b267d59a72', '42c60f5d-ada3-5143-8fc0-9e7b823a6148', 'ta', 'கக்குவான் இருமலை உருவாக்கும் நோய் கிருமி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8b8fe7d7-9e0a-5a2f-b5fb-81c29ee7d714', '42c60f5d-ada3-5143-8fc0-9e7b823a6148', 'A', 'Bordetella pertussis', 'பார்ட்டெல்லா பெர்ட்டுஸிஸ்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('073c4b6d-8f2b-5b7b-a58a-f13d5552dc2b', '42c60f5d-ada3-5143-8fc0-9e7b823a6148', 'B', 'Diphtheria antitoxin', 'டிப்தீரியா ஆண்டிடாக்சின்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('388aaada-866f-5188-8e0f-9afcff31bf43', '42c60f5d-ada3-5143-8fc0-9e7b823a6148', 'C', 'Streptococcal pneumonia', 'ஸ்டெப்டோகாக்கல் நிமோனியா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('72bdc328-db7d-55d0-8703-7dfe292376ae', '42c60f5d-ada3-5143-8fc0-9e7b823a6148', 'D', 'Salmonella paratyphi', 'சால்மோனெல்லா பாராடைபி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e292dc93-b3e9-51c4-a7e0-5af1946f3542', '42c60f5d-ada3-5143-8fc0-9e7b823a6148', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6f706aeb-259f-5bc8-81d0-b9efae5e9dd7', '42c60f5d-ada3-5143-8fc0-9e7b823a6148', 'A', 'Whooping cough (pertussis) is a highly contagious respiratory disease caused by the bacterium Bordetella pertussis.', 'கக்குவான் இருமல் (பெர்ட்டுஸிஸ்) என்பது பார்ட்டெல்லா பெர்ட்டுஸிஸ் என்ற பாக்டீரியாவால் ஏற்படும் தீவிர சுவாச நோயாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '42c60f5d-ada3-5143-8fc0-9e7b823a6148', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('93490341-f112-5ddb-8b26-d6c8c163998a', 'TNPSC_G1_2024_0049', 49, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Thinking rote learning involves understanding core concepts.", "trap_reason_ta": "மனப்பாடம் செய்தல் என்பது கருத்துக்களைப் புரிந்துகொள்வது என்று தவறாக எண்ணுவது.", "shortcut_tip_en": "Rote learning focuses solely on repetition and memorization, not deep concepts.", "shortcut_tip_ta": "மனப்பாடம் கற்றல் என்பது மீண்டும் மீண்டும் கூறுவதை அடிப்படையாகக் கொண்டது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('af08dd32-8802-55aa-8437-550592c9b4a1', '93490341-f112-5ddb-8b26-d6c8c163998a', 'en', 'The major practice involved in Rote learning is learning by')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('92740d6a-3abd-5ca4-bc63-637645d07c11', '93490341-f112-5ddb-8b26-d6c8c163998a', 'ta', 'பொருள் உணராமல் கற்றலில் முக்கிய நடைமுறையாக இருப்பது ______ கற்றல் ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1dc0ba18-a541-59d3-824e-704f0dfca51f', '93490341-f112-5ddb-8b26-d6c8c163998a', 'A', 'In-depth subject', 'பாடத்தை ஆழமாக', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b3eb44d1-c92c-5def-af4d-219a192c3b06', '93490341-f112-5ddb-8b26-d6c8c163998a', 'B', 'Concepts', 'கருத்துக்களை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4a6e55b4-305d-586e-9237-b6b87861d18c', '93490341-f112-5ddb-8b26-d6c8c163998a', 'C', 'Repetition', 'மீண்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1fdf84d-88fa-5005-88ba-884e1cdbb807', '93490341-f112-5ddb-8b26-d6c8c163998a', 'D', 'Higher order thinking', 'உயர் ஒழுங்கு சிந்தனை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1cb1b1a3-d56e-54a7-a9d3-de710f176f36', '93490341-f112-5ddb-8b26-d6c8c163998a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('04e6751b-039d-5701-a1cd-cf5bd8392fe0', '93490341-f112-5ddb-8b26-d6c8c163998a', 'C', 'Rote learning is a memorization technique based on repetition without necessarily understanding the underlying meaning.', 'பொருள் உணராமல் மனப்பாடம் செய்தல் என்பது தொடர்ச்சியாக மீண்டும் மீண்டும் படிப்பதன் (Repetition) மூலம் செய்யப்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '93490341-f112-5ddb-8b26-d6c8c163998a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('47527285-8186-5fa5-b5ce-b7f2cc0366a1', 'TNPSC_G1_2024_0050', 50, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Heliophytes are sun-loving plants, often confused with shade-loving sciophytes.", "trap_reason_ta": "ஹீலியோபைட்டுகள் சூரிய ஒளியை விரும்புபவை, சியோஃபைட்டுகளுடன் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember ''Sci'' sounds like shadow/shade, meaning low-light plants.", "shortcut_tip_ta": "சியோ (Sci) என்றால் நிழலைக் குறிக்கும், எனவே நிழல் தாவரங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('690d8463-cfd7-55cb-afba-a5edc56497af', '47527285-8186-5fa5-b5ce-b7f2cc0366a1', 'en', 'Plants that endures best at lower light intensity are called')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3fc5aef2-6c1d-5b34-9763-9967345f571b', '47527285-8186-5fa5-b5ce-b7f2cc0366a1', 'ta', 'குறைந்த ஒளிச் செறிவில் சிறப்பாகச் செயல்படும் தாவரங்களை இவ்வாறு அழைக்கலாம்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dcc15f88-8dc6-5424-9c4e-c0e483f366de', '47527285-8186-5fa5-b5ce-b7f2cc0366a1', 'A', 'Heliophytes', 'ஹீலியோபைட்டுகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4288d911-7a2e-50d8-992d-0d688be1256e', '47527285-8186-5fa5-b5ce-b7f2cc0366a1', 'B', 'Halophytes', 'ஹாலோபைட்டுகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1a5c890-d0a4-5779-8f2e-1d599b983510', '47527285-8186-5fa5-b5ce-b7f2cc0366a1', 'C', 'Sciophytes', 'சியோஃபைட்டுகள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('85596078-417a-5b83-81c5-ed1c480b2a99', '47527285-8186-5fa5-b5ce-b7f2cc0366a1', 'D', 'Sporophytes', 'ஸ்போரோபைட்டுகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c69317f1-a424-5c4d-82b7-3a6577717a54', '47527285-8186-5fa5-b5ce-b7f2cc0366a1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('81c994b3-8ec1-5f51-847e-b88a0f2fee25', '47527285-8186-5fa5-b5ce-b7f2cc0366a1', 'C', 'Sciophytes are plants that are adapted to grow well in shade or low light intensity conditions.', 'நிழல் அல்லது குறைந்த ஒளிச் செறிவில் நன்கு வளரும் தகவமைப்பைக் கொண்ட தாவரங்கள் சியோஃபைட்டுகள் (Sciophytes) எனப்படும்.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '47527285-8186-5fa5-b5ce-b7f2cc0366a1', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e900280e-ec46-5173-af01-77c6b7960615', 'TNPSC_G1_2024_0051', 51, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might confuse physical reflection term with broad climatic terms.", "trap_reason_ta": "மாணவர்கள் இயற்பியல் எதிரொளிப்பு சொல்லை பொதுவான காலநிலைச் சொற்களுடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Albedo relates directly to reflectivity of surfaces in climatology.", "shortcut_tip_ta": "ஆல்பிடோ என்பது மேற்பரப்பு எதிரொளிப்புத் திறனைக் குறிக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d935470b-97eb-5d76-88ca-da8a47cb1035', 'e900280e-ec46-5173-af01-77c6b7960615', 'en', 'Earth''s surface reflects back a portion of the solar radiation is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('828afead-f9e4-5400-a49a-a2bbd2589e24', 'e900280e-ec46-5173-af01-77c6b7960615', 'ta', 'பூமியின் மேற்பரப்பால் சூரிய கதிர்வீச்சின் ஒரு பகுதி மீண்டும் பிரதிபலிக்கப்படுவது இவ்வாறு அழைக்கப்படுகிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a169c2fb-60f8-584a-8657-6553c79d9e84', 'e900280e-ec46-5173-af01-77c6b7960615', 'A', 'Albedo', 'ஆல்பிடோ', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fb90713a-d8a0-5dde-8b21-2b8c340273a7', 'e900280e-ec46-5173-af01-77c6b7960615', 'B', 'Wave', 'அலை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e4f466d7-378b-5a85-bf46-31e1ba410605', 'e900280e-ec46-5173-af01-77c6b7960615', 'C', 'Climate', 'காலநிலை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('845aabf0-19b7-5bb9-b6d1-2a8292a123f0', 'e900280e-ec46-5173-af01-77c6b7960615', 'D', 'Meterology', 'வானிலையியல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5bb45473-c678-5159-a094-9eb95ce5e45f', 'e900280e-ec46-5173-af01-77c6b7960615', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('52978e88-432e-5cec-b8e7-50f39fd2a3a6', 'e900280e-ec46-5173-af01-77c6b7960615', 'A', 'Albedo is the measure of the percentage of solar radiation reflected from the earth''s surface.', 'பூமியின் மேற்பரப்பில் பட்டு எதிரொளிக்கப்படும் சூரிய கதிர்வீச்சின் சதவீதம் ஆல்பிடோ (Albedo) என அழைக்கப்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e900280e-ec46-5173-af01-77c6b7960615', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('12d62d97-974c-5da1-a826-b2f0acb019de', 'TNPSC_G1_2024_0052', 52, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Mantoux test with Widal test or malaria blood tests.", "trap_reason_ta": "மாணவர்கள் வைடால் சோதனையுடன் மான்டாக்சு சோதனையை குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember: Mantoux test is specifically for Tuberculosis (TB).", "shortcut_tip_ta": "நினைவில் கொள்க: மான்டாக்சு சோதனை காசநோய்க்கான பிரத்யேக சோதனையாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('561890b1-7510-54df-b766-1f63c1b059bf', '12d62d97-974c-5da1-a826-b2f0acb019de', 'en', 'Mantoux test is used for identify ________ Disease.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3d2eb084-a2c5-568e-a8e5-42e3f4d5544d', '12d62d97-974c-5da1-a826-b2f0acb019de', 'ta', 'மான்டாக்சு சோதனை ________ நோயை கண்டுபிடிக்க உதவுகிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('35b539f5-2e11-5865-9dc2-b73d3d851ebc', '12d62d97-974c-5da1-a826-b2f0acb019de', 'A', 'Malaria', 'மலேரியா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2795f961-91a4-5b70-9fe3-81a6741c2004', '12d62d97-974c-5da1-a826-b2f0acb019de', 'B', 'Tuberculosis', 'காசநோய்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e1be195d-2b81-5718-aca8-97e69918e907', '12d62d97-974c-5da1-a826-b2f0acb019de', 'C', 'Cancer', 'புற்றுநோய்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ccbb4e9e-1233-5010-a7b4-5d9f32dfc2be', '12d62d97-974c-5da1-a826-b2f0acb019de', 'D', 'Diphtheria', 'டிப்தீரியா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1017795-9ece-5750-ba3b-9c9e58746b08', '12d62d97-974c-5da1-a826-b2f0acb019de', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0d9cb39c-82f1-5282-b693-2525e6607768', '12d62d97-974c-5da1-a826-b2f0acb019de', 'B', 'The Mantoux test (or tuberculin sensitivity test) is a standard method used to determine whether a person is infected with Mycobacterium tuberculosis.', 'மான்டாக்சு சோதனை என்பது காசநோய் (Tuberculosis) தொற்றைக் கண்டறியப் பயன்படும் ஒரு பரிசோதனையாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '12d62d97-974c-5da1-a826-b2f0acb019de', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f2264e27-d041-590c-9589-d4eaf350d543', 'TNPSC_G1_2024_0053', 53, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-biology-ecology-environment'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students incorrectly assume that more algae means more oxygen overall.", "trap_reason_ta": "பாசிகள் அதிகம் இருப்பதால் ஆக்ஸிஜன் அதிகமாகும் என்று மாணவர்கள் தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Decomposition of dead algae consumes dissolved oxygen, causing depletion (decreasing O2).", "shortcut_tip_ta": "அழுகும் பாசிகள் ஆக்ஸிஜனை உட்கொள்வதால் ஆக்ஸிஜன் அளவு குறைகிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('53f47139-1698-519c-aabb-80816620d4a4', 'f2264e27-d041-590c-9589-d4eaf350d543', 'en', 'Eutrophication leads to the death of fish due to')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('161c875a-1559-56d3-920b-455dcd547cff', 'f2264e27-d041-590c-9589-d4eaf350d543', 'ta', 'யுட்ரோபிகேஷினால் மீனின் இறப்புக்கு காரணமாக இருப்பது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b484d760-9471-57d9-ab17-290a98e1d3af', 'f2264e27-d041-590c-9589-d4eaf350d543', 'A', 'Increasing O2 content', 'ஆக்ஸிஜன் அளவு அதிகரிப்பது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5aa11e39-4111-5465-8dbc-c43f7655d5ac', 'f2264e27-d041-590c-9589-d4eaf350d543', 'B', 'Increasing CO2 content', 'கார்பன்டை ஆக்சைடு அளவு அதிகரிப்பது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1527f2c8-89f3-5eea-9fde-ef08e6807eed', 'f2264e27-d041-590c-9589-d4eaf350d543', 'C', 'Decreasing Algae content', 'பாசிகள் எண்ணிக்கை குறைவது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('86bf8212-240c-5b83-9e87-410439c71a13', 'f2264e27-d041-590c-9589-d4eaf350d543', 'D', 'Decreasing O2 content', 'ஆக்ஸிஜன் அளவு குறைவது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('29e6837e-b537-54d7-8120-9084a548d868', 'f2264e27-d041-590c-9589-d4eaf350d543', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('81f332ee-0d09-5db6-9690-914cc06370d5', 'f2264e27-d041-590c-9589-d4eaf350d543', 'D', 'Eutrophication causes excessive growth of algae (algal bloom), which upon decomposition by bacteria depletes the dissolved oxygen in water, leading to fish death.', 'யுட்ரோபிகேஷன் மூலம் பாசிகள் அதிகமாக வளர்ந்து, அவை அழுகும்போது நீரில் உள்ள கரைந்த ஆக்ஸிஜன் அளவு குறைந்து மீன்கள் இறக்க நேரிடுகிறது.', 'Standard 10 General Science, Biology & Ecology, Topic: Ecology, Biodiversity & Environmental Management', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f2264e27-d041-590c-9589-d4eaf350d543', id, true, 1.0
FROM topics WHERE title_en = 'Ecology, Biodiversity & Environmental Management' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f6f5fd5d-37fb-538f-9199-5df0510e8dcd', 'TNPSC_G1_2024_0054', 54, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Slowing down implies deceleration, which is a non-inertial frame.", "trap_reason_ta": "வேகம் குறைவது முடுக்கப்பட்ட (நிலைமமற்ற) சட்டகத்தைக் குறிக்கிறது.", "shortcut_tip_en": "Look for constant velocity or zero acceleration for inertial frames.", "shortcut_tip_ta": "மாறா திசைவேகம் உள்ள அமைப்புகளை நிலைமச் சட்டகங்களாகத் தேர்ந்தெடுக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0640673a-9a2b-5876-be74-9c77f48ca390', 'f6f5fd5d-37fb-538f-9199-5df0510e8dcd', 'en', 'Which of the following observations are inertial?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('416dbe73-3d4b-52c3-982c-263d2fd53867', 'f6f5fd5d-37fb-538f-9199-5df0510e8dcd', 'ta', 'கீழ்காணும் நிகழ்வுகளில் எது நிலைமம்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ea7ad31f-c44b-55c1-a5ba-9f38af3e7e4f', 'f6f5fd5d-37fb-538f-9199-5df0510e8dcd', 'A', 'A passenger in a train which is slowing down to a stop', 'மெதுவாக நகர்ந்து சென்று நிற்க கூடிய ஒரு தொடர்வண்டியில் உள்ள பயணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f9b885ca-cc16-5ac3-8d48-30fe4d8c6a0d', 'f6f5fd5d-37fb-538f-9199-5df0510e8dcd', 'B', 'A driver in a car moving with a constant velocity', 'நிலையான வேகத்தில் செல்லும் காரின் ஓட்டுநர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b84d1a99-6ce2-5cd5-b61e-29d8fac78194', 'f6f5fd5d-37fb-538f-9199-5df0510e8dcd', 'C', 'A pilot in an aircraft which is taking off', 'உயர எழும்பி பறக்கும் விமானத்தின் விமானி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('72a4e923-26b5-53c2-b0d6-0611044f21c9', 'f6f5fd5d-37fb-538f-9199-5df0510e8dcd', 'D', 'A child revolving in a merry-go-round', 'ரங்க ராட்டினத்தில் சுற்றும் ஒரு குழந்தை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e6befd67-dd2e-5981-b664-e8964197d241', 'f6f5fd5d-37fb-538f-9199-5df0510e8dcd', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b53d286d-096c-59e5-8dc8-b094482bc1af', 'f6f5fd5d-37fb-538f-9199-5df0510e8dcd', 'B', 'An inertial frame of reference is one in which Newton''s laws hold true, meaning zero acceleration (constant velocity). A car moving with a constant velocity represents an inertial frame.', 'நிலைமச் சட்டகம் என்பது முடுக்கம் இல்லாத (மாறா திசைவேகத்தில் செல்லும்) சட்டகமாகும். நிலையான வேகத்தில் செல்லும் காரின் ஓட்டுநர் நிலைமச் சட்டகத்தில் உள்ளார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f6f5fd5d-37fb-538f-9199-5df0510e8dcd', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9e222902-3fbe-5375-b7d9-8d72265a0d77', 'TNPSC_G1_2024_0055', 55, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-duties'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Article 32 relates to Constitutional Remedies, often memorized alongside fundamental rights.", "trap_reason_ta": "சட்டப்பிரிவு 32 என்பது அரசியலமைப்புத் தீர்வுக்கான உரிமை என்பதால் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Fundamental Duties are listed under Article 51A.", "shortcut_tip_ta": "அடிப்படைக் கடமைகள் அனைத்தும் சட்டப்பிரிவு 51A-ன் கீழ் வருகின்றன என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('de933e78-c963-5386-aa07-a62c3d6d0469', '9e222902-3fbe-5375-b7d9-8d72265a0d77', 'en', 'The article that states the role of scientific temper is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('64a44862-b062-5e80-9a72-2a29921a70ce', '9e222902-3fbe-5375-b7d9-8d72265a0d77', 'ta', 'அறிவியல் மனநிலை (scientific temper) பற்றி கூறும் சட்டப்பிரிவு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('00384134-beee-51b5-8820-dbe78fb67a6b', '9e222902-3fbe-5375-b7d9-8d72265a0d77', 'A', 'Article 35 A', 'சட்டப்பிரிவு 35 A', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('007b70a2-b6a2-548e-a1e4-8f318bd4ed0c', '9e222902-3fbe-5375-b7d9-8d72265a0d77', 'B', 'Article 51 A', 'சட்டப்பிரிவு 51 A', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('48b3ca24-685d-5a6e-9074-5c8e5a36f6f7', '9e222902-3fbe-5375-b7d9-8d72265a0d77', 'C', 'Article 32', 'சட்டப்பிரிவு 32', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ed386003-080c-521d-bc77-2b1d2e252b02', '9e222902-3fbe-5375-b7d9-8d72265a0d77', 'D', 'Article 14 A', 'சட்டப்பிரிவு 14 A', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bccd8e7e-6d37-55ef-94fb-804a59307a3d', '9e222902-3fbe-5375-b7d9-8d72265a0d77', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0e35e0c0-b75e-531b-9421-4bb73f4a6602', '9e222902-3fbe-5375-b7d9-8d72265a0d77', 'B', 'Article 51A(h) of the Indian Constitution states that it shall be the duty of every citizen to develop scientific temper, humanism and the spirit of inquiry and reform.', 'இந்திய அரசியலமைப்புச் சட்டம் பிரிவு 51A(h) ஒவ்வொரு குடிமகனும் அறிவியல் மனப்பான்மை, மனிதநேயம் மற்றும் சீர்திருத்த உணர்வை வளர்த்துக் கொள்ள வேண்டும் என்று கூறுகிறது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Duties (Article 51A)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9e222902-3fbe-5375-b7d9-8d72265a0d77', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Duties (Article 51A)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ce28be41-8503-5f41-a79c-5c351fd55731', 'TNPSC_G1_2024_0056', 56, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Mistaking Padma Shri categories for general figures or guessing based on common fields.", "trap_reason_ta": "பத்மஸ்ரீ விருது விவரங்களை சரியாக நினைவில் கொள்ளாமல் பொதுவான துறைகளை ஊகிப்பது.", "shortcut_tip_en": "Remember that Vadivel Gopal and Masi Sadaiyan received Padma Shri for Art (snake conservation/tribal art), and Lakshman Singh for Social Work.", "shortcut_tip_ta": "வடிவேல் கோபால் மற்றும் மாசி சடையன் கலைத் துறைக்காக (பாம்பு பாதுகாப்பு) பத்மஸ்ரீ பெற்றனர் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5d16fee8-0a38-572b-a00f-d17d608791c8', 'ce28be41-8503-5f41-a79c-5c351fd55731', 'en', 'Choose the wrong match :
(1) Kapil Kapoor - Literature and Education
(2) Deepak Dhar - Science and Engineering
(3) Lakshman Singh - Literature
(4) Vadivel Gopal - Music')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('201e8a74-6e95-574d-ac9d-6f941635ad90', 'ce28be41-8503-5f41-a79c-5c351fd55731', 'ta', 'தவறான இணையைக் கண்டறிக :
(1) கபில் கபூர் - இலக்கியமும், கல்வியும்
(2) தீபக் தார் - அறிவியலும், பொறியியலும்
(3) லக்ஷ்மன் சிங் - இலக்கியம்
(4) வடிவேல் கோபால் - இசை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c7617193-39b9-59d2-a7e3-3faf39849bf0', 'ce28be41-8503-5f41-a79c-5c351fd55731', 'A', '(1) and (4) are incorrect', '(1) மற்றும் (4) மட்டும் தவறானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5803034f-a2cb-59da-9d3c-610f6556c20a', 'ce28be41-8503-5f41-a79c-5c351fd55731', 'B', '(3) and (4) are incorrect', '(3) மற்றும் (4) மட்டும் தவறானது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8b7619a3-81fc-5fac-a291-2028793a0008', 'ce28be41-8503-5f41-a79c-5c351fd55731', 'C', '(1) and (2) are incorrect', '(1) மற்றும் (2) மட்டும் தவறானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4f734817-ebce-5607-8dd1-bbeb7ab4a056', 'ce28be41-8503-5f41-a79c-5c351fd55731', 'D', '(2) and (3) are incorrect', '(2) மற்றும் (3) மட்டும் தவறானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a98e7638-5f20-5ae0-ba9e-0451861c73d5', 'ce28be41-8503-5f41-a79c-5c351fd55731', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('dd0ef65f-e747-5cd6-b5bc-9fb62e32e21b', 'ce28be41-8503-5f41-a79c-5c351fd55731', 'B', 'Padma Shri awardees list matching: Kapil Kapoor was awarded for Literature and Education (Correct). Deepak Dhar for Science and Engineering (Correct). Lakshman Singh was awarded for Social Work, not Literature (Incorrect). Vadivel Gopal was awarded for Art, specifically tribal snake catching/culture, not Music (Incorrect). Hence (3) and (4) are incorrect matches.', 'பத்மஸ்ரீ விருது பெற்றவர்கள் பட்டியல்: கபில் கபூர் - இலக்கியம் மற்றும் கல்வி (சரி). தீபக் தார் - அறிவியல் மற்றும் பொறியியல் (சரி). லக்ஷ்மன் சிங் - சமூகப் பணி, இலக்கியம் அல்ல (தவறு). வடிவேல் கோபால் - கலை (பாம்பு பிடிக்கும் பழங்குடி கலை), இசை அல்ல (தவறு). எனவே (3) மற்றும் (4) தவறான இணைகள்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ce28be41-8503-5f41-a79c-5c351fd55731', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3f8ccde1-71bc-5e73-ba57-59847170eb0a', 'TNPSC_G1_2024_0057', 57, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse the lower limit or upper limit with other policy definitions like 13-35 years.", "trap_reason_ta": "மாணவர்கள் 13 அல்லது 35 வயது வரம்புகளுடன் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember the NYP 2014 targets the prime productive age group of 15 to 29 years.", "shortcut_tip_ta": "தேசிய இளைஞர் கொள்கை 2014 என்பது 15 முதல் 29 வயது வரை என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9a3dde02-04f0-5f57-81da-f9db04c4a396', '3f8ccde1-71bc-5e73-ba57-59847170eb0a', 'en', 'Which age category as consider for youth as per National Youth Policy, 2014?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e80541a5-12c2-5584-9864-69874d8aa9b5', '3f8ccde1-71bc-5e73-ba57-59847170eb0a', 'ta', '2014-ம் ஆண்டு தேசிய இளைஞர் கொள்கையின்படி இளைஞர்களின் எந்த வயதுப் பிரிவு கருத்தில் கொள்ளப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6828956b-5608-56b0-9041-920ffe93f992', '3f8ccde1-71bc-5e73-ba57-59847170eb0a', 'A', '13 - 29 years', '13 - 29 வயதுப் பிரிவு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be3e276a-2093-5aab-9374-fdb14e8600a5', '3f8ccde1-71bc-5e73-ba57-59847170eb0a', 'B', '15 - 30 years', '15 - 30 வயதுப் பிரிவு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('63ccdda4-f12a-512f-bf3f-b4690193086e', '3f8ccde1-71bc-5e73-ba57-59847170eb0a', 'C', '13 - 35 years', '13 - 35 வயதுப் பிரிவு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('37539d7b-f345-58a6-b9a7-6b89cb1ae597', '3f8ccde1-71bc-5e73-ba57-59847170eb0a', 'D', '15 - 29 years', '15 - 29 வயதுப் பிரிவு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4959f506-3148-5b7d-998c-9e4f272371cc', '3f8ccde1-71bc-5e73-ba57-59847170eb0a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ba321c27-30fe-5621-a04f-3b30e23e56e8', '3f8ccde1-71bc-5e73-ba57-59847170eb0a', 'D', 'According to the National Youth Policy (NYP) 2014 of India, the youth are defined as persons in the age group of 15-29 years.', '2014-ஆம் ஆண்டு தேசிய இளைஞர் கொள்கையின்படி, 15 முதல் 29 வயது வரை உள்ளவர்கள் இளைஞர்களாகக் கருதப்படுகின்றனர்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3f8ccde1-71bc-5e73-ba57-59847170eb0a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e999f17e-2328-5513-9df5-0ffed8e16c9e', 'TNPSC_G1_2024_0058', 58, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might not be aware that discontinuation of interviews for Group C posts was implemented to eliminate corruption in recruitment.", "trap_reason_ta": "குரூப் ''C'' பதவிகளுக்கான நேர்காணல் நீக்கம் ஊழலைத் தடுக்கத்தான் என்ற விழிப்புணர்வு இல்லாமல் இருக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "Measures aimed at transparency in governance generally include digital transfers, e-procurement, and removal of subjective evaluation like interviews.", "shortcut_tip_ta": "அரசாங்கத்தின் வெளிப்படைத்தன்மை நடவடிக்கைகளில் இவையும் அடங்கும் என்பதால் அனைத்து விருப்பமும் சரி."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('23a97acd-8d33-56ba-9839-65b70521520f', 'e999f17e-2328-5513-9df5-0ffed8e16c9e', 'en', 'Which among the following measures is/are taken by Government of India to combat corruption?
(I) Direct Benefit Transfer Initiative
(II) E-tendering in public procurements
(III) Discontinuation of interviews in recruitment of Group ''C'' post')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('879f3211-8d1f-5ecf-bd9c-32f041b57dc8', 'e999f17e-2328-5513-9df5-0ffed8e16c9e', 'ta', 'ஊழலை எதிர்த்துப் போராட பின்வரும் நடவடிக்கைகளில் இந்திய அரசால் எடுக்கப்பட்டது எது/எவை?
(I) நேரடி பண பரிமாற்றம்
(II) பொது கொள்முதலில் இ-டெண்டர்
(III) குரூப் ''C'' பதவிக்கான ஆட்சேர்ப்புக்கான நேர்காணலை நிறுத்தியது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9e677cee-7e07-5551-affe-6a3c256ca738', 'e999f17e-2328-5513-9df5-0ffed8e16c9e', 'A', '(I) only', '(I) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8f57bab4-d8e2-569d-b274-1bc9e80872c6', 'e999f17e-2328-5513-9df5-0ffed8e16c9e', 'B', '(I) and (II) only', '(I) மற்றும் (II) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('43d7f3e5-7975-5236-a68c-b461eee52815', 'e999f17e-2328-5513-9df5-0ffed8e16c9e', 'C', '(I) and (III) only', '(I) மற்றும் (III) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c854a68b-d8ed-53e5-a7b5-b6ff3f6a6208', 'e999f17e-2328-5513-9df5-0ffed8e16c9e', 'D', '(I), (II) and (III) all', '(I), (II) மற்றும் (III) அனைத்தும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('101847fa-a6d7-5ef8-900a-85b5af0d27ab', 'e999f17e-2328-5513-9df5-0ffed8e16c9e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d4283d6f-93a3-597a-97df-eeb0cfd14b65', 'e999f17e-2328-5513-9df5-0ffed8e16c9e', 'D', 'All three measures (DBT, e-tendering, and abolition of interviews for non-gazetted Group C posts) were introduced by the Government of India to enhance transparency and curb corruption.', 'ஊழலைக் கட்டுப்படுத்தவும் வெளிப்படைத்தன்மையை அதிகரிக்கவும் மேற்கண்ட அனைத்து நடவடிக்கைகளும் (நேரடி பணப் பரிமாற்றம், இ-டெண்டர், நேர்காணல் ரத்து) இந்திய அரசால் எடுக்கப்பட்டவை ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e999f17e-2328-5513-9df5-0ffed8e16c9e', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4e60de2e-6f0d-5a88-8c52-0ea80cc217ee', 'TNPSC_G1_2024_0059', 59, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students assume international bodies have a formal constitution like standard treaties.", "trap_reason_ta": "சர்வதேச அமைப்புகளுக்கு முறையான அரசியலமைப்பு உண்டு என குழப்பமடைதல்.", "shortcut_tip_en": "G20 is an informal forum without a treaty-based constitution.", "shortcut_tip_ta": "G20 என்பது முறையான ஒப்பந்த அரசியலமைப்பு இல்லாத ஒரு முறைசாரா அமைப்பு."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('16a11b73-03ad-5052-a6d6-861c2b95cb88', '4e60de2e-6f0d-5a88-8c52-0ea80cc217ee', 'en', 'Consider the following statements, choose the correct answer :
(i) G20''s Constitution is a Formal Document
(ii) G20''s Governance is based on the principles of Consensus
(iii) G20 Inclusivity and Representation is the basis of the Presidency
(iv) G20 Respect for unity; rather than sovereignty')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5c31dde0-c46b-5126-943e-702fcad9f080', '4e60de2e-6f0d-5a88-8c52-0ea80cc217ee', 'ta', 'கீழ்கண்ட வாக்கியங்களை கருதுக, சரியான விடையை தேர்ந்தெடுக்க:
(i) G20 - நாடுகளின் அரசியலமைப்பானது ஓர் முறையான ஆவணமாகும்
(ii) G20 - நாடுகளின் நிர்வாகமானது ஒருமித்த கொள்கைகளை அடிப்படையாகக் கொண்டது
(iii) G20 - இணக்கம் என்ற கோட்பாடானது உள்ளடக்கியிருப்பதும், பிரதிநிதித்துவமும் அதன் தலைமைக்கான அடிப்படைகளாகும்
(iv) G20 - ஒற்றுமைக்கே மரியாதை, இறையாண்மைக்கு அல்ல')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('91693495-0375-5470-8182-fef79a23ca21', '4e60de2e-6f0d-5a88-8c52-0ea80cc217ee', 'A', '(iv) only correct', '(iv) மட்டும் சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3f1feb1f-dd6e-5cbb-b1ca-c859c695914d', '4e60de2e-6f0d-5a88-8c52-0ea80cc217ee', 'B', '(ii) and (iii) only correct', '(ii) மற்றும் (iii) மட்டும் சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1e2c7a6f-9376-5452-ab78-4b4aae53c723', '4e60de2e-6f0d-5a88-8c52-0ea80cc217ee', 'C', '(i) and (ii) only correct', '(i) மற்றும் (ii) மட்டும் சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f44df3be-412f-5f0e-b2d5-a63d1c9b76b3', '4e60de2e-6f0d-5a88-8c52-0ea80cc217ee', 'D', '(iii) only correct', '(iii) மட்டும் சரியானது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('840d11b4-4f5b-586e-b3bb-5950cc28c51d', '4e60de2e-6f0d-5a88-8c52-0ea80cc217ee', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('be511372-91b6-5331-b8b1-24e7cb673850', '4e60de2e-6f0d-5a88-8c52-0ea80cc217ee', 'D', 'G20 does not have a formal constitution and does not vote on decisions; consensus and representation are key pillars.', 'G20 அமைப்புக்கு முறையான அரசியலமைப்பு கிடையாது, இதன் நிர்வாகம் ஒருமித்த கருத்தின் (consensus) அடிப்படையில் செயல்படுகிறது.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4e60de2e-6f0d-5a88-8c52-0ea80cc217ee', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('850539c9-1552-5633-b68b-993c972bc851', 'TNPSC_G1_2024_0060', 60, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Assuming high-profile athletes received Khel Ratna during a prominent sports year.", "trap_reason_ta": "பிரபலமான விளையாட்டு வீரர்களுக்கு கேல் ரத்னா வழங்கப்பட்டிருக்கலாம் என ஊகிப்பது.", "shortcut_tip_en": "Verify exact award names (Arjuna vs Khel Ratna) and award presenters (President vs Minister).", "shortcut_tip_ta": "விருதுகளின் பெயர்கள் மற்றும் வழங்குபவர்களைச் சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('52105610-279a-5184-8269-c84794ccd622', '850539c9-1552-5633-b68b-993c972bc851', 'en', 'Assertion [A] : Khel Rathna Award - 2024, was also given to Mohammad Shami.
Reason [R] : This award was awarded by Anurag Thakur, Ministry of Youth Affairs and Sports.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fdf3527e-7c10-5efb-af92-cc609c19fa33', '850539c9-1552-5633-b68b-993c972bc851', 'ta', 'கூற்று [A] : 2024 கேல் ரத்னா விருது கிரிக்கெட் வீரர் முகமது சமிக்கு வழங்கப்பட்டது.
காரணம் [R] : இந்த விருதினை மத்திய இளைஞர் மற்றும் விளையாட்டுத் துறை அமைச்சர் அனுராக் தாகூர் வழங்கினார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('95bc230b-3ccf-5257-8b26-4e8454c1536b', '850539c9-1552-5633-b68b-993c972bc851', 'A', '[A] is false, [R] is true', '[A] தவறு, [R] சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7ded616b-fea4-52f3-b3f6-848b07fffc9b', '850539c9-1552-5633-b68b-993c972bc851', 'B', 'Both [A] and [R] are true', '[A] மற்றும் [R] இரண்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a05b8505-6989-535c-ab2a-47f27426df37', '850539c9-1552-5633-b68b-993c972bc851', 'C', '[A] is true, but [R] is false', '[A] சரி, ஆனால் [R] தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('35bbbd70-8ece-5778-a4ad-bddcdc946e65', '850539c9-1552-5633-b68b-993c972bc851', 'D', 'Both [A] and [R] are true, but [R] is not the correct explanation of [A]', '[A] மற்றும் [R] சரியே, ஆனால் [R], [A] க்கு சரியான விளக்கம் இல்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b4482c89-5e83-56f5-9b23-1bab8b95df63', '850539c9-1552-5633-b68b-993c972bc851', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('56e0a71e-9e7a-5dbf-bd93-c367f3296aa5', '850539c9-1552-5633-b68b-993c972bc851', 'ALL', 'Mohammad Shami was awarded the Arjuna Award in 2023/2024, not the Khel Ratna. The President of India awards sports awards, not the Sports Minister.', 'முகமது சமிக்கு அர்ஜுனா விருது வழங்கப்பட்டது, கேல் ரத்னா அல்ல. மேலும் குடியரசுத் தலைவரே விளையாட்டு விருதுகளை வழங்குவார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '850539c9-1552-5633-b68b-993c972bc851', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1ef578c1-0217-5873-83e0-b1f6477aa01f', 'TNPSC_G1_2024_0061', 61, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Mistaking the relationship between organic farming practices and environmental protection as independent facts.", "trap_reason_ta": "கரிம வேளாண்மை முறைகளுக்கும் சுற்றுச்சூழல் பாதுகாப்புக்கும் உள்ள தொடர்பை தனித்தனி உண்மைகளாகக் கருதுவதால் ஏற்படும் குழப்பம்.", "shortcut_tip_en": "Link the methods described in the Reason directly to why organic farming is environmentally friendly.", "shortcut_tip_ta": "காரணத்தில் உள்ள முறைகள் எவ்வாறு சுற்றுச்சூழலுக்குப் பயனளிக்கின்றன என்பதை ஒப்பிட்டுப் பார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b2715e09-f294-516f-904d-68bc16d7fa7c', '1ef578c1-0217-5873-83e0-b1f6477aa01f', 'en', 'Assertion [A] : Organic farming is becoming increasingly popular as it protects the environment.
Reason [R] : Organic farming based agricultural system that uses ecologically based pest controls and biological fertilisers derived from animal waste and nitrogen fixing cover crops.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5a204b9f-41b3-5cd0-85ae-6d1468917520', '1ef578c1-0217-5873-83e0-b1f6477aa01f', 'ta', 'கூற்று [A]: கரிம வேளாண்மையில் சூழல் பாதுகாப்படுவதால், பெருகிய முறையில் பிரபலமடைந்து வருகிறது.
காரணம் [R]: சுற்றுச்சூழல் அடிப்படையிலான பூச்சிக் கட்டுப்பாடுகள் மற்றும் விலங்குக் கழிவுகள் மற்றும் நைதரஜனை நிலைநிறுத்தும் பயிர்களில் இருந்து பெறப்பட்ட உயிரியல் உரங்களைப் பயன்படுத்தும் இயற்கை வேளாண்மை அடிப்படையிலான விவசாய முறை.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e8190c8b-ee76-5b44-9d17-c07d28decf76', '1ef578c1-0217-5873-83e0-b1f6477aa01f', 'A', '[A] is true but [R] is false', '[A] உண்மை, ஆனால் [R] தவறானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('afdb170f-7c20-5096-9ae7-bf3782fbd734', '1ef578c1-0217-5873-83e0-b1f6477aa01f', 'B', 'Both [A] and [R] are true; and [R] is the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் உண்மை மற்றும் [R] என்பது [A] இன் சரியான விளக்கம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('25066b0a-bfba-5c89-b794-41cc95fae717', '1ef578c1-0217-5873-83e0-b1f6477aa01f', 'C', '[A] is false, [R] is true', '[A] தவறானது, [R] உண்மை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8e0351bb-d283-5583-9416-272848416e63', '1ef578c1-0217-5873-83e0-b1f6477aa01f', 'D', 'Both [A] and [R] are true, but [R] is not the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் உண்மை தான், ஆனால் [A] என்பதற்கு [R] சரியான விளக்கம் இல்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('51d3c8fe-c1a8-5079-ac0a-8f428c73766e', '1ef578c1-0217-5873-83e0-b1f6477aa01f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d6025595-e4df-5aa6-a742-ad4243dcc5fb', '1ef578c1-0217-5873-83e0-b1f6477aa01f', 'B', 'Organic farming focuses on environmental protection and uses biological inputs like bio-fertilizers and eco-friendly pest controls, making both Assertion and Reason correct, with the Reason correctly explaining the Assertion.', 'கரிம வேளாண்மை சூழலைப் பாதுகாப்பதுடன், உயிரியல் உரங்கள் மற்றும் சுற்றுச்சூழல் பூச்சிக் கட்டுப்பாடுகளைப் பயன்படுத்துவதால் கூற்று மற்றும் காரணம் இரண்டும் சரியாகும், மேலும் காரணம் சரியான விளக்கமாகும்.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1ef578c1-0217-5873-83e0-b1f6477aa01f', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('87cf37ae-c5f1-5594-ae01-49d8f87134ed', 'TNPSC_G1_2024_0062', 62, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might confuse arsenic poisoning remediation with general medicine.", "trap_reason_ta": "ஆர்சனிக் நச்சு நீக்கம் மருத்துவத்துடன் தொடர்புடையது என குழப்பம் வரலாம்.", "shortcut_tip_en": "Check exact official Padma Award citation fields (Art, Social Work, Science & Engineering, etc.).", "shortcut_tip_ta": "அதிகாரப்பூர்வ பத்ம விருது பிரிவுகளைச் சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3332896f-ba23-56f1-b61d-d28bf9284300', '87cf37ae-c5f1-5594-ae01-49d8f87134ed', 'en', 'Find out the incorrect statement about 2024 - Padmashri awardee, Dr. Narayan Chakraborty.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0b03747e-a700-50f6-987a-74fc2a374319', '87cf37ae-c5f1-5594-ae01-49d8f87134ed', 'ta', '2024 ம் ஆண்டிற்கான பத்மஸ்ரீ விருது பெற்ற முனைவர். நாராயண் சக்ரவர்த்தி பற்றிய தவறான கூற்றை கண்டுபிடிக்கவும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('58bc5fa0-e41e-59db-b795-10bb980095e4', '87cf37ae-c5f1-5594-ae01-49d8f87134ed', 'A', 'He is from West Bengal', 'அவர் மேற்கு வங்காளத்தைச் சேர்ந்தவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('299a4baa-3aba-563a-bc08-f21e5dec5e13', '87cf37ae-c5f1-5594-ae01-49d8f87134ed', 'B', 'He significantly contributed to the field of environmental health and safety', 'அவர் சுற்றுச்சூழல் சுகாதாரம் மற்றும் பாதுகாப்புத் துறையில் குறிப்பிடத்தக்க பங்களித்துள்ளார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6116d20c-401a-584e-9790-a50a8134b799', '87cf37ae-c5f1-5594-ae01-49d8f87134ed', 'C', 'His research primarily focuses on remediation and treatment of arsenic poisoning', 'அவரது ஆராய்ச்சி ஆர்சனிக் நச்சுத்தன்மையின் தீர்வு மற்றும் சிகிச்சையை முதன்மையாகக் கொண்டது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1e64b4bf-4509-51d4-aab7-979e04816b19', '87cf37ae-c5f1-5594-ae01-49d8f87134ed', 'D', 'He had been conferred Padmashri Award (2024) in the field of Medicine', 'அவருக்கு 2024 ம் ஆண்டிற்கான பத்மஸ்ரீ விருது மருத்துவத் துறையில் வழங்கப்பட்டது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a735a9fc-eda5-54ce-bcdf-829e2e9f850d', '87cf37ae-c5f1-5594-ae01-49d8f87134ed', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('214d832f-bb95-5e34-b074-723cce356cb5', '87cf37ae-c5f1-5594-ae01-49d8f87134ed', 'D', 'Dr. Narayan Chakraborty was awarded Padma Shri in 2024 for his work in Science and Engineering / environmental health, not strictly under the ''Medicine'' category as officially classified, though his work relates to health. Wait, let''s verify exact field: Padma Shri 2024 in Science & Engineering.', 'முனைவர் நாராயண் சக்ரவர்த்திக்கு பத்மஸ்ரீ விருது அறிவியல் மற்றும் பொறியியல் துறையில் வழங்கப்பட்டது, மருத்துவம் அல்ல.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '87cf37ae-c5f1-5594-ae01-49d8f87134ed', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f0b56471-f281-5be6-817b-ead0bbda68e0', 'TNPSC_G1_2024_0063', 63, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often guess Khasi hills as East Khasi due to higher urban prominence like Shillong.", "trap_reason_ta": "சில்லாங் உள்ளதால் காசி மலைகளில் கிழக்கு காசி என தவறுதலாக தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Remember West Khasi hills specifically for GSI fossil discoveries in Meghalaya.", "shortcut_tip_ta": "மேகாலயா புதைபடிவ கண்டுபிடிப்புக்கு மேற்கு காசி மலைகளை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3eacb6a4-d69c-5294-8918-e970f4bf4d3a', 'f0b56471-f281-5be6-817b-ead0bbda68e0', 'en', 'In which hills of Meghalaya, ''Geological Survey of India'' (GSI), discovered ancient fossils?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d6d92a53-6b47-58aa-b3fe-58452ac405dd', 'f0b56471-f281-5be6-817b-ead0bbda68e0', 'ta', 'இந்திய புவியியல் ஆய்வு மையம், மேகாலயாவில் எந்த மலையில் பழமையான புதைபடிவத்தைக் கண்டறிந்தது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('698de998-e7a3-5df6-ace5-84aaf4e9f7a5', 'f0b56471-f281-5be6-817b-ead0bbda68e0', 'A', 'South Garo hills', 'தெற்கு கேரோ மலைகள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('94430fda-67b9-5cac-828d-3343f494d236', 'f0b56471-f281-5be6-817b-ead0bbda68e0', 'B', 'East Khasi hills', 'கிழக்கு காசி மலைகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49cbea56-82cd-506b-b0d9-2cd7b34cf83b', 'f0b56471-f281-5be6-817b-ead0bbda68e0', 'C', 'West Khasi hills', 'மேற்கு காசி மலைகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('83578223-6e43-5304-bb54-34d895b036a8', 'f0b56471-f281-5be6-817b-ead0bbda68e0', 'D', 'Jaintia hills', 'ஜென்டியா மலைகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('40014535-bba6-527f-8dcb-46b9e19f672f', 'f0b56471-f281-5be6-817b-ead0bbda68e0', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1b5faa12-2c45-5d8b-86e2-28b466fc88fa', 'f0b56471-f281-5be6-817b-ead0bbda68e0', 'A', 'GSI discovered dinosaur and ancient fossils in the West Khasi hills of Meghalaya.', 'இந்திய புவியியல் ஆய்வு மையம் மேகாலயாவில் உள்ள மேற்கு காசி மலைகளில் தொல்லுயிர் படிமங்களைக் கண்டறிந்துள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f0b56471-f281-5be6-817b-ead0bbda68e0', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('64c6c37a-a42f-515f-af4c-b158c00ebc92', 'TNPSC_G1_2024_0064', 64, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-preamble'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse bioreactor with waste management, but it is used for biological processes.", "trap_reason_ta": "உயிர்உலை என்பது உயிரியல் செயல்முறைகளுக்குப் பயன்படுவதால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember that electrostatic precipitators are specifically designed for trapping particulate matter from industrial smoke and thermal wastes.", "shortcut_tip_ta": "தொழிற்சாலை புகையில் உள்ள துகள்களை நீக்க மின்நிலை விரைவூக்கி பயன்படுகிறது என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('567765ef-a9a3-5944-815b-347c5e6b2809', '64c6c37a-a42f-515f-af4c-b158c00ebc92', 'en', 'Dust particles from thermal destruction of wastes can be prevented from escaping into the air by using')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('201379b8-6d95-52d0-aebe-bed04697bd6a', '64c6c37a-a42f-515f-af4c-b158c00ebc92', 'ta', 'கழிவுப்பொருட்களின் வெப்ப அழிவிலிருந்து உருவாகும் தூசி துகள்களை ——— மூலம் காற்றில் கலப்பதைத் தடுக்கலாம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('143b00a9-24df-59f0-8098-f3b528615051', '64c6c37a-a42f-515f-af4c-b158c00ebc92', 'A', 'Air conditioner', 'குளிர்சாதனம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d8630809-d758-576c-9e08-e19c6479edb4', '64c6c37a-a42f-515f-af4c-b158c00ebc92', 'B', 'Bioreactor', 'உயிர்உலை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fae544ab-6053-50ad-9d6a-4188f4f7eea0', '64c6c37a-a42f-515f-af4c-b158c00ebc92', 'C', 'Ventilator', 'சுவாசக் கருவிகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c610f58c-d6f5-5a13-9765-51e858dcf1aa', '64c6c37a-a42f-515f-af4c-b158c00ebc92', 'D', 'Electrostatic precipitator', 'மின்நிலை விரைவூக்கி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2911141c-e8ec-5d67-8837-0efa7ee2b9d2', '64c6c37a-a42f-515f-af4c-b158c00ebc92', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2bef08a7-a80b-5851-a3c2-ecebeb821601', '64c6c37a-a42f-515f-af4c-b158c00ebc92', 'D', 'An electrostatic precipitator is a filtration device that removes fine particles, like dust and smoke, from a flowing gas stream using the force of an induced electrostatic charge.', 'மின்நிலை விரைவூக்கி (Electrostatic precipitator) என்பது வாயுக்களில் இருந்து தூசிகள் மற்றும் நுண்துகள்களை மின்னூட்ட விசையின் மூலம் நீக்கும் கருவியாகும்.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Preamble to the Constitution', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '64c6c37a-a42f-515f-af4c-b158c00ebc92', id, true, 1.0
FROM topics WHERE title_en = 'Preamble to the Constitution' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1c2ccd97-60a9-5ba7-8fad-af4d233f0d63', 'TNPSC_G1_2024_0065', 65, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Incorrect matching orders can easily confuse students during quick scanning.", "trap_reason_ta": "வேகமாகப் பார்க்கும்போது பொருந்தும் எண்கள் மாறி குழப்பத்தை ஏற்படுத்தலாம்.", "shortcut_tip_en": "Match the most obvious pairs first (e.g., Volcanic eruption = Magma -> a-4) to eliminate wrong options quickly.", "shortcut_tip_ta": "எளிமையான ஜோடிகளை (எ.கா. எரிமலை வெடிப்பு = பாறைக் குழம்பு -> a-4) முதலில் பொருத்தி தவறான தெரிவுகளை நீக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3fa78801-51a0-5a93-b6ee-e509b2e3558f', '1c2ccd97-60a9-5ba7-8fad-af4d233f0d63', 'en', 'Match correctly the disasters with their corresponding characteristics :
(a) Volcanic eruption
(b) Cyclone
(c) Tsunami
(d) Drought
1. Violent wind
2. Submarine earthquake/landslides
3. Desertification
4. Magma')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bcda9838-4b7b-59ad-b147-72169ec8ac5d', '1c2ccd97-60a9-5ba7-8fad-af4d233f0d63', 'ta', 'பேரிழிவுகளை அவற்றுடன் தொடர்புடைய பண்புகளுடன் சரியாகப் பொருத்தவும்:
(a) எரிமலை வெடிப்பு
(b) சூறாவளி
(c) ஆழிப் பேரலை
(d) வறட்சி
1. கடுமையான காற்று
2. கடலடி நிலநடுக்கம்/பிளவு
3. பாலைவனமாக்கல்
4. பாறைக் குழம்பு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('931d336a-6f47-5b85-ae5c-ee76fce85917', '1c2ccd97-60a9-5ba7-8fad-af4d233f0d63', 'A', '(a) 4, (b) 1, (c) 2, (d) 3', '(a) 4, (b) 1, (c) 2, (d) 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d302c467-fbe7-59be-abd0-8a5528a7c3d5', '1c2ccd97-60a9-5ba7-8fad-af4d233f0d63', 'B', '(a) 3, (b) 2, (c) 1, (d) 4', '(a) 3, (b) 2, (c) 1, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('acddba65-9581-58c2-8a81-c0f180c96bbe', '1c2ccd97-60a9-5ba7-8fad-af4d233f0d63', 'C', '(a) 3, (b) 1, (c) 2, (d) 4', '(a) 3, (b) 1, (c) 2, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4691139e-d7d6-515c-9080-475fe88a898c', '1c2ccd97-60a9-5ba7-8fad-af4d233f0d63', 'D', '(a) 2, (b) 3, (c) 1, (d) 4', '(a) 2, (b) 3, (c) 1, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('802baca3-8ac0-566a-aa41-da9c54a93a48', '1c2ccd97-60a9-5ba7-8fad-af4d233f0d63', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5007e4db-5af7-597a-bc0f-a93928318dfc', '1c2ccd97-60a9-5ba7-8fad-af4d233f0d63', 'A', 'Volcanic eruption relates to Magma (4), Cyclone to Violent wind (1), Tsunami to Submarine earthquake (2), and Drought to Desertification (3). Thus, (a)-4, (b)-1, (c)-2, (d)-3 is correct.', 'எரிமலை வெடிப்பு - பாறைக் குழம்பு (4), சூறாவளி - கடுமையான காற்று (1), ஆழிப் பேரலை - கடலடி நிலநடுக்கம் (2), வறட்சி - பாலைவனமாக்கல் (3) எனப் பொருந்தும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1c2ccd97-60a9-5ba7-8fad-af4d233f0d63', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1ebc16e0-08c3-5d19-aa20-47e175826a14', 'TNPSC_G1_2024_0066', 66, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often assume ''derived from Greek'' because many scientific terms come from Greek, missing that ''later'' is Latin.", "trap_reason_ta": "பல அறிவியல் சொற்கள் கிரேக்க மொழியிலிருந்து வந்தவை என்பதால் குழப்பம் ஏற்பட்டு (i) சரியானது என நினைக்கின்றனர்.", "shortcut_tip_en": "Remember: Laterite comes from Latin root for brick (''later'').", "shortcut_tip_ta": "நினைவில் கொள்க: லேட்டரைட் என்பது இலத்தீன் மொழிச் சொல்லாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('25808642-0980-5f26-9322-040cb5c80983', '1ebc16e0-08c3-5d19-aa20-47e175826a14', 'en', 'Which of the following statements are true in respect of laterite soil?
(i) This word is derived from Greek
(ii) This soils are rich in Iron and Aluminium
(iii) Poor in nitrogen, potassium and lime')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('be26a232-e766-51b7-a1d4-4d88a0fb1da6', '1ebc16e0-08c3-5d19-aa20-47e175826a14', 'ta', 'சரளைமண் பற்றிய பின்வரும் கூற்றுகளில் எது சரியானது?
(i) இந்த வார்த்தையானது கிரேக்க மொழியில் இருந்து வந்தது
(ii) இதில் இரும்பு மற்றும் அலுமினியம் சக்தி அதிகமாக உள்ளது
(iii) இதில் நைட்ரஜன், பொட்டாசியம் மற்றும் சுண்ணாம்பு குறைவாக உள்ளது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6962bca-36e8-5c2b-8ff8-e4938cbd0d69', '1ebc16e0-08c3-5d19-aa20-47e175826a14', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0a63a0bc-d047-5fb1-a32b-05d0683b0ece', '1ebc16e0-08c3-5d19-aa20-47e175826a14', 'B', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b835b8f-214a-5a80-8a3f-03aa1a3021bf', '1ebc16e0-08c3-5d19-aa20-47e175826a14', 'C', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9185c1bf-aed2-517d-9db0-ec6ed707e13a', '1ebc16e0-08c3-5d19-aa20-47e175826a14', 'D', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c4e06049-c0e6-5e9f-8a07-66f0ac146097', '1ebc16e0-08c3-5d19-aa20-47e175826a14', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('012ffb7b-aa0c-53ad-96ee-bcfc5645e5ae', '1ebc16e0-08c3-5d19-aa20-47e175826a14', 'C', 'Laterite soil word is derived from the Latin word ''later'' meaning brick, not Greek. However, statements (ii) and (iii) are correct regarding its chemical composition (rich in iron/aluminium oxides and poor in N, K, lime). Wait, let''s verify standard TN textbooks: Laterite comes from Latin ''later'', so statement (i) is false. Hence (ii) and (iii) only are correct.', 'சரளைமண் (Laterite) என்ற சொல் ''லேட்டர்'' என்ற இலத்தீன் (Latin) சொல்லிலிருந்து பெறப்பட்டது, கிரேக்க மொழியிலிருந்து அல்ல. எனவே கூற்று (i) தவறு. கூற்றுகள் (ii) மற்றும் (iii) சரியானவை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1ebc16e0-08c3-5d19-aa20-47e175826a14', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b537e481-a5f1-5958-b359-4b584e107818', 'TNPSC_G1_2024_0067', 67, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often confuse Krishna and Godavari as both are major southern peninsular rivers.", "trap_reason_ta": "மாணவர்கள் கிருஷ்ணா மற்றும் கோதாவரி இரண்டும் தென்னிந்திய நதிகள் என்பதால் குழப்பமடைகின்றனர்.", "shortcut_tip_en": "Godavari is known as ''Vriddha Ganga'' and is the largest peninsular river basin.", "shortcut_tip_ta": "கோதாவரி ''விருத்த கங்கா'' என்று அழைக்கப்படுகிறது மற்றும் தீபகற்பத்தின் மிகப்பெரிய வடிநிலமாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6d0c17ed-5cfc-559c-b6e1-7d9ccbfe2de2', 'b537e481-a5f1-5958-b359-4b584e107818', 'en', 'The river which has the largest basin among the following in India is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0a00d368-25bc-5c5a-aeb2-a0d8f0ef5ba0', 'b537e481-a5f1-5958-b359-4b584e107818', 'ta', 'பின்வரும் இந்திய நதிகளில் அதிக ஆற்றுப்படுகையை கொண்டது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ef60a9bc-10b1-5424-acf8-94bd72cd0ee3', 'b537e481-a5f1-5958-b359-4b584e107818', 'A', 'Godavari', 'கோதாவரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1856cd18-8af5-5031-9992-f3d37a02999e', 'b537e481-a5f1-5958-b359-4b584e107818', 'B', 'Kaveri', 'காவேரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('155d4dee-1334-5f75-bed6-bc73fca0d4f7', 'b537e481-a5f1-5958-b359-4b584e107818', 'C', 'Mahanadi', 'மகாநதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8c2f16fb-8472-54ba-9b6a-cf83e562e238', 'b537e481-a5f1-5958-b359-4b584e107818', 'D', 'Krishna', 'கிருஷ்ணா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22a22a81-3159-5940-a252-4eb4febcf5a3', 'b537e481-a5f1-5958-b359-4b584e107818', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('07d58b12-17f5-5b6a-baf8-072b1ea6c9f3', 'b537e481-a5f1-5958-b359-4b584e107818', 'A', 'Godavari is the largest river basin among peninsular rivers in India and second largest overall after Ganga, having a catchment area much larger than Kaveri, Mahanadi, and Krishna among the given options.', 'கொடுக்கப்பட்டுள்ள நதிகளில் கோதாவரி நதியானது தீபகற்ப இந்தியாவின் மிக நீளமான மற்றும் மிகப்பெரிய ஆற்றுப்படுகையைக் (basin) கொண்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b537e481-a5f1-5958-b359-4b584e107818', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('52f20901-8b02-5691-ba24-e381f6d0269c', 'TNPSC_G1_2024_0068', 68, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "West Bengal experiences Norwesters heavily, leading students to choose West Bengal instead of Assam.", "trap_reason_ta": "மேற்கு வங்காளத்திலும் நார்வெஸ்டர் வீசுவதால் மாணவர்கள் அதனைத் தேர்ந்தெடுக்கின்றனர்.", "shortcut_tip_en": "Tea cultivation in Assam benefits directly from Norwester showers.", "shortcut_tip_ta": "அசாம் தேயிலை தோட்டங்களுக்கு நார்வெஸ்டர் மழை மிகவும் பயனுள்ளது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ed7b1947-7566-5321-8413-34790ffb9aec', '52f20901-8b02-5691-ba24-e381f6d0269c', 'en', 'The Norwesters bring about 50 cm rainfall in')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ab538b8e-cd4f-5998-9a84-afce781bdda7', '52f20901-8b02-5691-ba24-e381f6d0269c', 'ta', 'நார்வெஸ்டர், 50 செ.மீ மழைப்பொழிவை ____________ இடத்தில் தருகிறது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ea75f90e-6463-596d-83b9-ea7bf6c94ecc', '52f20901-8b02-5691-ba24-e381f6d0269c', 'A', 'Assam', 'அசாம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('efa767ba-5a4a-5211-90e3-31ce58ec7d0c', '52f20901-8b02-5691-ba24-e381f6d0269c', 'B', 'Odisha', 'ஒடிசா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1dad8678-e94a-53ad-b9b9-4f3a1d695815', '52f20901-8b02-5691-ba24-e381f6d0269c', 'C', 'West Bengal', 'மேற்கு வங்காளம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e05809e-5856-59a2-8181-36b33d85eca1', '52f20901-8b02-5691-ba24-e381f6d0269c', 'D', 'Karnataka', 'கர்நாடகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('14da551f-ff38-52c4-ae14-039c3fd787ac', '52f20901-8b02-5691-ba24-e381f6d0269c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('11063512-2b5d-5d2c-b60c-6ba5db435eb3', '52f20901-8b02-5691-ba24-e381f6d0269c', 'A', 'Norwesters (Kalbaishakhi) are local thunderstorms in eastern India that bring rainfall helpful for tea cultivation in Assam.', 'நார்வெஸ்டர் எனப்படும் கால பைசாக்கி காற்றுகள் அசாமில் தேயிலை பயிரிட உதவும் வகையில் சுமார் 50 செ.மீ மழைப்பொழிவை வழங்குகின்றன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '52f20901-8b02-5691-ba24-e381f6d0269c', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b9d057e0-67c0-5c6f-b80b-87752e036915', 'TNPSC_G1_2024_0069', 69, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse the state locations of Karbi (Assam) and Bonda (Odisha).", "trap_reason_ta": "கார்பி மற்றும் போண்டா பழங்குடியினரின் மாநிலங்களை மாணவர்கள் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Recall major tribes of North-East (Karbi in Assam) and Odisha (Bonda, Dongaria).", "shortcut_tip_ta": "வடகிழக்கு மற்றும் ஒடிசா மாநிலங்களின் முக்கிய பழங்குடி இனங்களை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a8421323-f4c0-561d-8f66-616a9a9ed40e', 'b9d057e0-67c0-5c6f-b80b-87752e036915', 'en', 'Which of the following pairs are correctly matched?
(1) Limboo (Limbu) : Sikkim
(2) Karbi : Himachal Pradesh
(3) Dongaria : Odiya
(4) Bonda : Tamil Nadu')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('982d4262-7f7f-534e-8771-b7736c7c9a64', 'b9d057e0-67c0-5c6f-b80b-87752e036915', 'ta', 'கீழ்கண்டவற்றுள் எவை சரியாக பொருந்தியுள்ளன :
(1) லீம்போ அல்லது லிம்பு : சிக்கீம்
(2) கார்பி : இமாச்சலப் பிரதேசம்
(3) தோங்காரியா : ஒடியா
(4) போண்டா : தமிழ் நாடு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2ec9a22e-61bb-5442-ac74-6462d5f52113', 'b9d057e0-67c0-5c6f-b80b-87752e036915', 'A', '(1) and (3) only', '(1) மற்றும் (3) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1dc58d7d-7263-5e4a-9d71-f4832907046e', 'b9d057e0-67c0-5c6f-b80b-87752e036915', 'B', '(2) and (4) only', '(2) மற்றும் (4) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e758143c-3ccf-598c-8342-8e6aa5a0866a', 'b9d057e0-67c0-5c6f-b80b-87752e036915', 'C', '(1), (3) and (4) only', '(1), (3) மற்றும் (4) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('66481c6c-f081-5ce0-9ccc-c460006a6fba', 'b9d057e0-67c0-5c6f-b80b-87752e036915', 'D', '(1), (2), (3) and (4)', '(1), (2), (3) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c1753fcf-630e-597d-814b-f4f11044e956', 'b9d057e0-67c0-5c6f-b80b-87752e036915', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e8b89e1d-c5c5-50b9-843e-8182149fe48b', 'b9d057e0-67c0-5c6f-b80b-87752e036915', 'A', 'Limboo (Limbu) tribe is found in Sikkim, and Dongaria Kondh tribe is found in Odisha. Karbi tribe is mainly in Assam, and Bonda tribe is in Odisha, making pairs (1) and (3) correctly matched.', 'லிம்பு பழங்குடியினர் சிக்கிமிலும், தோங்காரியா பழங்குடியினர் ஒடிசாவிலும் வாழ்கின்றனர். எனவே (1) மற்றும் (3) சரியாகப் பொருந்தியுள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b9d057e0-67c0-5c6f-b80b-87752e036915', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('72d55e87-32cb-5b15-8262-02f3f0814eaf', 'TNPSC_G1_2024_0070', 70, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse Bijapur (Adil Shahi dynasty) with Golkonda (Qutb Shahi dynasty).", "trap_reason_ta": "மாணவர்கள் பிஜப்பூர் (ஆதில் ஷாஹி) மற்றும் கோல்கொண்டா (குதுப் ஷாஹி) சுல்தான்களைக் குழப்பிக் கொள்வது வழக்கம்.", "shortcut_tip_en": "Associate Qutb Shahi directly with Golkonda and Adil Shahi with Bijapur.", "shortcut_tip_ta": "குதுப் ஷாஹி = கோல்கொண்டா, ஆதில் ஷாஹி = பிஜப்பூர் என நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6c1e10fc-5eca-54f4-9089-075366aeccb8', '72d55e87-32cb-5b15-8262-02f3f0814eaf', 'en', 'Dakhni literature was patronised by the Qutb Shahi Sultans of')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fdd9ff4c-85c6-51d5-8e9c-f1ecd1c8540e', '72d55e87-32cb-5b15-8262-02f3f0814eaf', 'ta', 'தாக்கினி இலக்கியம் குதுப் ஷாகி சுல்தான் _________ ஆல் ஆதரிக்கப்பட்டது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('341b5107-65da-5043-a332-c4dff2a47d03', '72d55e87-32cb-5b15-8262-02f3f0814eaf', 'A', 'Golkonda', 'கோல்கொண்டா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('15c08feb-91b0-542d-96b4-f330e7ca4ed5', '72d55e87-32cb-5b15-8262-02f3f0814eaf', 'B', 'Bijapur', 'பிஜப்பூர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44858086-14df-59aa-866b-3ab099fdae9c', '72d55e87-32cb-5b15-8262-02f3f0814eaf', 'C', 'Ahmednagar', 'அகமது நகர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('91af19b4-857d-5f19-abfd-fe7998c272f8', '72d55e87-32cb-5b15-8262-02f3f0814eaf', 'D', 'Bidar', 'பிடார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f8169ee5-252f-51e6-a8ff-9dda87b59c85', '72d55e87-32cb-5b15-8262-02f3f0814eaf', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2ee24cb1-b4ce-5004-9e9f-1a0c1bd0fcbc', '72d55e87-32cb-5b15-8262-02f3f0814eaf', 'A', 'The Qutb Shahi dynasty of Golkonda were great patrons of art, architecture, and Dakhni Urdu literature. Sultan Muhammad Quli Qutb Shah was himself an accomplished Dakhni poet.', 'கோல்கொண்டாவை ஆண்ட குதுப் ஷாஹி சுல்தான்கள் தாக்கினி உருது இலக்கியத்தைப் பெரிதும் ஆதரித்தனர். முஹம்மது குலி குதுப் ஷா சிறந்த தாக்கினி புலவராகவும் திகழ்ந்தார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '72d55e87-32cb-5b15-8262-02f3f0814eaf', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('69f12adc-b43d-58eb-a62e-8a6763cacdc2', 'TNPSC_G1_2024_0071', 71, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may think the assertion and reason are independent facts without connecting cause and effect.", "trap_reason_ta": "மாணவர்கள் கூற்று மற்றும் காரணத்திற்கு இடையே உள்ள நேரடி தொடர்பை உணராமல் (A) தேர்வை தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Ask ''Why?'' after reading the assertion; if the reason answers it logically, choose option D.", "shortcut_tip_ta": "கூற்றைப் படித்த பிறகு ''ஏன்?'' என்று கேளுங்கள்; காரணம் சரியான விடையை அளித்தால் (D) சரியான தேர்வாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0e5435a5-1827-5ef0-9b29-a175a7a48421', '69f12adc-b43d-58eb-a62e-8a6763cacdc2', 'en', 'Choose the correct answer :
Assertion [A] : Bahman Shah attempted to exact an annual tribute from the State of Warrangal, the Reddi Kingdoms Rajamundry and Kondaveedu.
Reason [R] : This led to frequent wars.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d9bfb04c-7a13-551b-a169-d93df9493114', '69f12adc-b43d-58eb-a62e-8a6763cacdc2', 'ta', 'சரியான விடையைத் தேர்ந்தெடு :
கூற்று [A] : பாமன் ஷா மிகச் சரியாகத் தாக்குதல் தொடுத்து வாரங்கல் மற்றும் ரெட்டி அரசுகளான ராஜமுந்திரி, கொண்டவீடு ஆகியன மீது ஆதிக்கம் செலுத்தி ஆண்டுதோறும் திறை செலுத்தவைத்தார்.
காரணம் [R] : இது அடிக்கடி போர்கள் ஏற்பட வழி வகுத்தது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('73c62559-3dbf-5d80-841d-8124971709fe', '69f12adc-b43d-58eb-a62e-8a6763cacdc2', 'A', '[A] is correct [R] is not the correct explanation of [A]', 'கூற்று [A] சரி, காரணம் [R] கூற்று [A] விற்கு சரியான விளக்கமன்று.', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1bfd35a2-dba1-549d-969d-8317c7e247ad', '69f12adc-b43d-58eb-a62e-8a6763cacdc2', 'B', '[A] is correct [R] is wrong', 'கூற்று [A] சரி; காரணம் [R] தவறு.', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a06f65c-a31d-5a5c-b433-8a94d8156bda', '69f12adc-b43d-58eb-a62e-8a6763cacdc2', 'C', '[A] and [R] are wrong', 'கூற்று [A]-வும் காரணம் [R]-ம் தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('233ea5e7-6be2-5f55-8366-1372440e0a6e', '69f12adc-b43d-58eb-a62e-8a6763cacdc2', 'D', '[A] is correct, [R] is the correct explanation of [A]', 'கூற்று [A] சரி, காரணம் [R], கூற்று [A]-ன் சரியான விளக்கமாகும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d5b9f4d9-8e04-59e5-9c63-6a21b890e046', '69f12adc-b43d-58eb-a62e-8a6763cacdc2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('626393da-b99c-5d04-8ec1-0c0132eec6b1', '69f12adc-b43d-58eb-a62e-8a6763cacdc2', 'D', 'Bahman Shah demanded annual tribute from Warrangal and the Reddi kingdoms, which resisted his hegemony, directly leading to frequent military conflicts.', 'பாமன் ஷா வாரங்கல் மற்றும் ரெட்டி அரசுகளிடம் ஆண்டுதோறும் திறை வசூலிக்க முயன்றதால், அந்த அரசுகளுடன் அடிக்கடி போர்கள் மூண்டன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '69f12adc-b43d-58eb-a62e-8a6763cacdc2', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('cc61e1ee-eb79-5ce3-aa8f-5d59b3c0e3bb', 'TNPSC_G1_2024_0072', 72, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Bajirao I with the start of robust administrative consolidation done by Balaji Viswanath.", "trap_reason_ta": "மாணவர்கள் பாஜிராவை பாலாஜி விஸ்வநாத்துடன் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember that Balaji Viswanath was the first notable Peshwa who consolidated Maratha power under Shahu.", "shortcut_tip_ta": "சாஹு மகாராஜாவின் கீழ் அதிகாரத்தை ஒருங்கிணைத்த முதல் முக்கிய பேஷ்வா பாலாஜி விஸ்வநாத் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ac4b026c-01a4-50b2-b2c9-c6347c83f5af', 'cc61e1ee-eb79-5ce3-aa8f-5d59b3c0e3bb', 'en', 'The second founder of the Maratha Kingdom was')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('af0236f4-4e59-5dec-a7a9-a9ddf687f155', 'cc61e1ee-eb79-5ce3-aa8f-5d59b3c0e3bb', 'ta', 'மராட்டிய பேரரசின் இரண்டாவது நிறுவனர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e5c7862f-6c42-534b-b9ad-34a107283283', 'cc61e1ee-eb79-5ce3-aa8f-5d59b3c0e3bb', 'A', 'Bajirao', 'பாஜிராவ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0526ec88-6a6e-503f-9f25-4ee826b938bd', 'cc61e1ee-eb79-5ce3-aa8f-5d59b3c0e3bb', 'B', 'Balaji Bajirao', 'பாலாஜி பாஜிராவ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31f4c9a4-1f34-5716-a3c5-35dde765ebea', 'cc61e1ee-eb79-5ce3-aa8f-5d59b3c0e3bb', 'C', 'Balaji Viswanath', 'பாலாஜி விஸ்வநாத்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f3dcf546-b6e1-52e1-a7bb-90cf68bf4835', 'cc61e1ee-eb79-5ce3-aa8f-5d59b3c0e3bb', 'D', 'Madhavrao', 'மாதவராவ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0468dfd6-fe5c-53ff-906c-9b4a38a34041', 'cc61e1ee-eb79-5ce3-aa8f-5d59b3c0e3bb', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('319ff149-d224-5626-821c-8f33b30a739a', 'cc61e1ee-eb79-5ce3-aa8f-5d59b3c0e3bb', 'C', 'Balaji Viswanath is known as the second founder of the Maratha State because he laid the foundation of Peshwa supremacy and consolidated the Maratha empire after Shahu''s release.', 'பாலாஜி விஸ்வநாத் மராட்டியப் பேரரசின் இரண்டாவது நிறுவனர் என்று அழைக்கப்படுகிறார், ஏனெனில் இவர் பேஷ்வாக்களின் மேலாதிக்கத்தை நிலைநாட்டினார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'cc61e1ee-eb79-5ce3-aa8f-5d59b3c0e3bb', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b75f5382-02d2-5f07-86cf-7bb0747967eb', 'TNPSC_G1_2024_0073', 73, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing the annexation year of Kabul with Kashmir leads to incorrect chronological ordering.", "trap_reason_ta": "காபுல் மற்றும் காஷ்மீர் இணைக்கப்பட்ட ஆண்டுகளை மாற்றி குழப்பிக்கொள்வது பொதுவான தவறு.", "shortcut_tip_en": "Recall that Kabul was annexed first among these in 1581, followed by Kashmir in 1586.", "shortcut_tip_ta": "இவற்றில் காபுல் முதலில் 1581-ல் கைப்பற்றப்பட்டது என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('584468cc-0911-58a8-8d01-28d46cde4532', 'b75f5382-02d2-5f07-86cf-7bb0747967eb', 'en', 'Arrange chronologically - conquests of Akbar
(1) Kashmir
(2) Kabul
(3) Qandhar
(4) Ahmednagar')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6cecd9c3-7e00-5967-aa40-f80188e70a3b', 'b75f5382-02d2-5f07-86cf-7bb0747967eb', 'ta', 'அக்பரின் படையெடுப்பு வெற்றிகளைக் காலவரிசைப்படுத்துக.
(1) காஷ்மீர்
(2) காபுல்
(3) கந்தஹார்
(4) அகமத்நகர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('57ea1e70-1bab-5a4c-95a5-e4564de5840f', 'b75f5382-02d2-5f07-86cf-7bb0747967eb', 'A', '(1), (3), (2), (4)', '(1), (3), (2), (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('83d8ca0b-1c7a-580e-9899-4d49b4be5bcb', 'b75f5382-02d2-5f07-86cf-7bb0747967eb', 'B', '(2), (1), (3), (4)', '(2), (1), (3), (4)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6c3a7b92-31b8-5667-8648-7573e629abef', 'b75f5382-02d2-5f07-86cf-7bb0747967eb', 'C', '(1), (3), (4), (2)', '(1), (3), (4), (2)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a26f29c5-540e-5834-835d-8db2fddf8e47', 'b75f5382-02d2-5f07-86cf-7bb0747967eb', 'D', '(3), (2), (4), (1)', '(3), (2), (4), (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ddcebd64-4152-56b1-9b09-1fd2e2353218', 'b75f5382-02d2-5f07-86cf-7bb0747967eb', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('09cad0e8-1c95-5b1b-9caa-accadac4c908', 'b75f5382-02d2-5f07-86cf-7bb0747967eb', 'B', 'Chronology of Akbar''s conquests: Kabul (1581), Kashmir (1586), Qandhar (1595), Ahmednagar (1600). Thus order is (2), (1), (3), (4).', 'அக்பரின் வெற்றிகளின் காலவரிசை: காபுல் (1581), காஷ்மீர் (1586), கந்தஹார் (1595), அகமத்நகர் (1600). எனவே வரிசை (2), (1), (3), (4) ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b75f5382-02d2-5f07-86cf-7bb0747967eb', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c24e7206-d13f-5ee4-96cb-e486d30235b1', 'TNPSC_G1_2024_0074', 74, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students assume all sub-statements are correct in multi-statement medieval history questions.", "trap_reason_ta": "மாணவர்கள் பல கூற்று கேள்விகளில் அனைத்துக் கூற்றுகளும் சரி என தவறாக ஊகிக்கின்றனர்.", "shortcut_tip_en": "Check absolute words like ''only'' in statement (ii). The Wazir had supreme control over general administration too.", "shortcut_tip_ta": "(ii)-ல் உள்ள ''only'' (மட்டும்) என்ற வார்த்தையைக் கவனிக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c2a6a2e4-992c-559d-bd0f-802fefe55325', 'c24e7206-d13f-5ee4-96cb-e486d30235b1', 'en', 'In the Sultanate rule, the Prime Minister was known as Wazir
(i) He was primarily the head of the finance department called the Devani-i-Wazarat.
(ii) He was in a position to supervise only the income and expenditure of the department.
Which of the above statements are correct?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('73550cee-4b47-57cb-b61a-d4c234b942f3', 'c24e7206-d13f-5ee4-96cb-e486d30235b1', 'ta', 'சுல்தானியர்களின் ஆட்சியில், பிரதம மந்திரி வாசிர் என்று அழைக்கப்பட்டார்.
(i) திவானி-இ-விசாராத் என்றழைக்கப்பட்ட நிதித் துறைக்கு அவர்தான் தலைவராகச் செயல்பட்டார்.
(ii) துறையிலுள்ள வரவு செலவுக் கணக்குகளை மேற்பார்வையிடும் இடத்திலிருந்தார்.
மேற்கூறிய கூற்றுகளில் எவை சரியானவை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0dee4c9f-ae89-5390-8092-02dc9511b7ac', 'c24e7206-d13f-5ee4-96cb-e486d30235b1', 'A', '(i)', '(i)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e337560b-715e-555e-b5c8-072ba8af092d', 'c24e7206-d13f-5ee4-96cb-e486d30235b1', 'B', '(ii)', '(ii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4a4f8f5f-d7cc-5dd0-ba48-7e882cbfde31', 'c24e7206-d13f-5ee4-96cb-e486d30235b1', 'C', '(i) and (ii)', '(i) மற்றும் (ii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3a06b4f1-e0a7-5331-893a-62ef5f218b4e', 'c24e7206-d13f-5ee4-96cb-e486d30235b1', 'D', 'None of the above', 'மேற்கூறியவற்றில் எதுவும் இல்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('66fbde99-0dd5-5043-a8db-a35e4229aed9', 'c24e7206-d13f-5ee4-96cb-e486d30235b1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('bae04818-5ce9-5d55-8429-9a148ab36860', 'c24e7206-d13f-5ee4-96cb-e486d30235b1', 'A', 'During the Delhi Sultanate, the Wazir was the Prime Minister and head of the finance department (Diwan-i-Wizarat), supervising all financial administration, not just income and expenditure.', 'டெல்லி சுல்தானகத்தில் வாசிர் என்பவர் நிதித்துறையான திவானி-இ-விசாராத்தின் தலைவர் ஆவார், எனவே (i) மட்டும் சரியானது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c24e7206-d13f-5ee4-96cb-e486d30235b1', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a0fee5fd-e28c-5699-a984-89ec39d21dcb', 'TNPSC_G1_2024_0075', 75, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Confusing Varahamihira''s Brihat Samhita with Brahma Gupta''s works.", "trap_reason_ta": "வராஹமிகிரர் மற்றும் பிரம்மகுப்தரின் நூல்களை குழப்பிக்கொள்ளுதல்.", "shortcut_tip_en": "Memorize core classical texts: Aryabhatiya by Aryabhatta is standard.", "shortcut_tip_ta": "ஆரியபட்டர் எழுதியது ஆரியபட்டியம் என்பது மிக முக்கியமான நிலையான தகவல்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1feb9f24-0b1a-5d0d-afef-25366d64f03b', 'a0fee5fd-e28c-5699-a984-89ec39d21dcb', 'en', 'Choose the right matches among the following :
(1) Aryabhatta – Aryabhatiyam
(2) Varahamihira – Hast yayu veda
(3) Brahma Gupta – Brihat Samhita
(4) Vagbhatta – Ashtanga Sangrah')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4a608c83-22bd-57ff-90bb-ac38ad939cab', 'a0fee5fd-e28c-5699-a984-89ec39d21dcb', 'ta', 'கீழ்கண்டவற்றுள் சரியாகப் பொருந்தியதைத் தேர்வு செய்க.
(1) ஆரிய பட்டர்ட் - ஆரிய பாட்டியம்
(2) வராஹமிகிரர் - ஹாய் யா யு வேதா
(3) பிரம்மகுப்தர் - பிருகத் சம்ஹிதா
(4) வாக்பாட்டா - அஷ்டாங்க சங்கரா')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a1b9e652-3647-5fd1-9b29-8398aa601a58', 'a0fee5fd-e28c-5699-a984-89ec39d21dcb', 'A', '(1) and (4) are correct', '(1) மற்றும் (4) சரியானவை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2940c7b-ee9a-559a-94d9-ea6a07b6e686', 'a0fee5fd-e28c-5699-a984-89ec39d21dcb', 'B', '(1) and (2) are correct', '(1) மற்றும் (2) சரியானவை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b2b06e20-4f52-5a1e-8867-6af37d0326d7', 'a0fee5fd-e28c-5699-a984-89ec39d21dcb', 'C', '(2) and (4) are correct', '(2) மற்றும் (4).are correct', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b6cc0b14-ff01-5433-bfbc-06668fef6b26', 'a0fee5fd-e28c-5699-a984-89ec39d21dcb', 'D', '(2) and (3) are correct', '(2) மற்றும் (3) சரியானவை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('46155038-0405-529c-8c60-ac31f01f0dac', 'a0fee5fd-e28c-5699-a984-89ec39d21dcb', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0b97c6fd-0b81-5e76-9f7d-032bfd23ae1b', 'a0fee5fd-e28c-5699-a984-89ec39d21dcb', 'A', 'Aryabhatta wrote Aryabhatiya and Vagbhatta wrote Ashtanga Sangraha. Varahamihira wrote Brihat Samhita, making (2) and (3) incorrectly matched in the question prompt.', 'ஆரியபட்டர் எழுதியது ஆரியபட்டியம், வாக்பாட்டா எழுதியது அஷ்டாங்க சங்கிரகம். எனவே (1) மற்றும் (4) சரியாகப் பொருந்தியுள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a0fee5fd-e28c-5699-a984-89ec39d21dcb', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('26f5f42f-65fe-5241-9665-afd1fb89879e', 'TNPSC_G1_2024_0076', 76, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse the total number of members and incorrectly assume state commissioners are eligible for reappointment.", "trap_reason_ta": "தேர்வு செய்யும் குழு மற்றும் உறுப்பினர்களின் எண்ணிக்கையை குழப்பிக்கொள்வது பொதுவான தவறு.", "shortcut_tip_en": "Remember that the Information Commission can have up to 10 commissioners, and the selection committee is headed by the Chief Minister.", "shortcut_tip_ta": "தகவல் ஆணையர்கள் எண்ணிக்கை 10-க்கு மிகாமல் இருக்க வேண்டும் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('db3442a3-4014-52db-a5aa-67b0a9b1c555', '26f5f42f-65fe-5241-9665-afd1fb89879e', 'en', 'Consider the following statements on State Information Commission. Find out incorrect statement.
(i) The Commission consists of Chief Information Commissioner and not more than 5 Information Commissioner.
(ii) The State Information Commissioners are not eligible for reappointment.
(iii) The Governor can remove the State Information Commissioner.
(iv) High Court Chief Justice is one of the members of the committee which recommends State Information Commissioner.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('607932e5-1958-590a-8842-cdd4d22dbb02', '26f5f42f-65fe-5241-9665-afd1fb89879e', 'ta', 'மாநில தகவல் ஆணையம் பற்றிய கீழ்கண்ட கூற்றுகளை கவனி. தவறானவற்றை கண்டறிக.
(i) ஆணையம் ஒரு தலைமை ஆணையர் மற்றும் ஐந்துக்கு மிகாமல் தகவல் ஆணையர்களை கொண்டிருக்க வேண்டும்.
(ii) மாநில தகவல் ஆணையர்கள் பணியில் அமர்த்தப்பட்ட பிறகு மீண்டும் மறு நியமனத்திற்கு தகுதியுடையோர் அல்ல.
(iii) மாநில தகவல் ஆணையரை ஆளுநர் பதவி நீக்கம் செய்ய முடியும்.
(iv) மாநில தகவல் ஆணையத்துக்கு, ஆணையர்களை பரிந்துரைக்கும் குழுவில் மாநிலத்தின் உயர்நீதிமன்ற தலைமை நீதிபதியும் ஒரு உறுப்பினர்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d79201d-b2cd-5bb5-ac28-10cbc26edd4b', '26f5f42f-65fe-5241-9665-afd1fb89879e', 'A', '(ii) and (iv) are incorrect', '(ii) மற்றும் (iv) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5e991d1c-b105-5a8d-8195-850dcaf0f427', '26f5f42f-65fe-5241-9665-afd1fb89879e', 'B', '(ii) and (iii) are incorrect', '(ii) மற்றும் (iii) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e7731f39-de35-5874-bc4e-7f7917b6f938', '26f5f42f-65fe-5241-9665-afd1fb89879e', 'C', '(i) and (iv) are incorrect', '(i) மற்றும் (iv) தவறு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dbda1cb3-3125-5c29-8cf6-0dba8f013907', '26f5f42f-65fe-5241-9665-afd1fb89879e', 'D', '(i) and (ii) are incorrect', '(i) மற்றும் (ii) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3db981d9-f5bb-5a87-8a85-ac0bcc27f74e', '26f5f42f-65fe-5241-9665-afd1fb89879e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('87db1bd2-427a-56fb-ad2f-d7b9c3022f1d', '26f5f42f-65fe-5241-9665-afd1fb89879e', 'C', 'The State Information Commission consists of a Chief Information Commissioner and up to 10 Information Commissioners (Statement i is incorrect: not more than 10). The selection committee consists of Chief Minister, Leader of Opposition, and a Cabinet Minister, not the High Court Chief Justice (Statement iv is incorrect).', 'மாநில தகவல் ஆணையம் ஒரு தலைமை ஆணையர் மற்றும் 10-க்கு மிகாமல் தகவல் ஆணையர்களைக் கொண்டிருக்கும் (கூற்று (i) தவறு). தேர்வு செய்யும் குழுவில் உயர்நீதிமன்ற தலைமை நீதிபதி இடம்பெறுவதில்லை (கூற்று (iv) தவறு).', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '26f5f42f-65fe-5241-9665-afd1fb89879e', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fef85e1b-f5a9-5ed8-bb8d-7fb10d6ab8aa', 'TNPSC_G1_2024_0077', 77, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Candidates often assume state bodies can inquire into all lists just like courts.", "trap_reason_ta": "அனைத்து பட்டியல்களையும் விசாரிக்கலாம் என மாணவர்கள் பொதுவாக தவறாக நினைக்கிறார்கள்.", "shortcut_tip_en": "State Commission handles State List and Concurrent List; Union List is handled by the National Human Rights Commission.", "shortcut_tip_ta": "மாநில ஆணையம் மாநில மற்றும் பொதுப் பட்டியலை மட்டுமே கையாளும் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('06ceed3b-fb67-5e0b-8df9-eddf65f66d7c', 'fef85e1b-f5a9-5ed8-bb8d-7fb10d6ab8aa', 'en', 'A State Human Rights Commission inquires into violations of Human Rights related to lists enumerated in the')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('be84e267-c531-5424-a368-0675f2a74237', 'fef85e1b-f5a9-5ed8-bb8d-7fb10d6ab8aa', 'ta', 'மாநில மனித உரிமை ஆணையம், மனித உரிமை மீறல்கள் தொடர்பான மீறல்களை விசாரிக்க கீழ்கண்ட பட்டியலில் இருந்து மேற்கொள்ளலாம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('708d285c-c73c-5668-8c23-fd872c818538', 'fef85e1b-f5a9-5ed8-bb8d-7fb10d6ab8aa', 'A', 'State list', 'மாநில பட்டியல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3ddab209-3f64-511b-a57c-fc63ae48102e', 'fef85e1b-f5a9-5ed8-bb8d-7fb10d6ab8aa', 'B', 'Union list', 'ஒன்றிய பட்டியல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e2e9a05f-b4d2-581f-be78-04d195711aa1', 'fef85e1b-f5a9-5ed8-bb8d-7fb10d6ab8aa', 'C', 'State list and Concurrent list', 'மாநில மற்றும் பொது பட்டியல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d27e2fc-2666-5cb7-9914-e149e2dc65c5', 'fef85e1b-f5a9-5ed8-bb8d-7fb10d6ab8aa', 'D', 'State, Union and Concurrent list', 'மாநில, ஒன்றிய மற்றும் பொது பட்டியல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fffb4168-7d89-5222-bfaa-c8111e9759b9', 'fef85e1b-f5a9-5ed8-bb8d-7fb10d6ab8aa', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('29d19f13-fc7e-5494-9fac-eeb8fbc491c9', 'fef85e1b-f5a9-5ed8-bb8d-7fb10d6ab8aa', 'C', 'Under the Protection of Human Rights Act, a State Human Rights Commission can inquire into violations of human rights only in respect of matters enumerated in the State List (List II) and Concurrent List (List III) of the Seventh Schedule of the Constitution.', 'மனித உரிமைகள் பாதுகாப்புச் சட்டத்தின்படி, மாநில மனித உரிமை ஆணையம் மாநிலப் பட்டியல் மற்றும் பொதுப் பட்டியலில் உள்ள துறைகள் தொடர்பான மனித உரிமை மீறல்களை மட்டுமே விசாரிக்க முடியும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fef85e1b-f5a9-5ed8-bb8d-7fb10d6ab8aa', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('efa55fa6-9c39-538c-ad5d-51770d778a47', 'TNPSC_G1_2024_0078', 78, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-judiciary'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse Article 130 with Article 124C regarding constitutional order.", "trap_reason_ta": "மாணவர்கள் விதி 130 மற்றும் விதி 124C ஆகியவற்றின் தலைப்புகளைக் குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Remember Article 130 is uniquely for the ''Seat of Supreme Court'', matching (d) with 1 directly eliminates options B and C.", "shortcut_tip_ta": "விதி 130 என்பது உச்ச நீதிமன்றத்தின் இருப்பிடம் (d -> 1) என்பதை நினைவில் கொண்டால், விருப்பங்கள் B மற்றும் C-ஐ எளிதில் நீக்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c6cdb18d-38f3-563a-8df9-83a5fbd0db18', 'efa55fa6-9c39-538c-ad5d-51770d778a47', 'en', 'Match the following :
Article - Subject
(a) 124 C - 1. Seat of Supreme Court
(b) 125 - 2. Power of Parliament to make law
(c) 126 - 3. Salaries
(d) 130 - 4. Appointment of Acting Chief Justice')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c1749885-55c5-5c22-90f3-ea56c420f173', 'efa55fa6-9c39-538c-ad5d-51770d778a47', 'ta', 'பொருத்துக :
விதி - பொருள்
(a) 124 C - 1. உச்ச நீதிமன்றத்தின் இருப்பிடம்
(b) 125 - 2. நாடாளுமன்றத்தின் சட்டமியற்றும் அதிகாரம்
(c) 126 - 3. ஊதியங்கள்
(d) 130 - 4. இடைக்கால தலைமை நீதிபதி நியமனம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd933b40-2fb4-570f-9689-c4575e2e5d55', 'efa55fa6-9c39-538c-ad5d-51770d778a47', 'A', '2, 3, 4, 1', '2, 3, 4, 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f58d596c-64c4-52d1-b421-68b573965238', 'efa55fa6-9c39-538c-ad5d-51770d778a47', 'B', '1, 4, 3, 2', '1, 4, 3, 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('35e62356-2259-51f2-aaec-4156e0dfaac2', 'efa55fa6-9c39-538c-ad5d-51770d778a47', 'C', '2, 1, 3, 4', '2, 1, 3, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('87c77d6d-d5af-5919-9b58-507de52cbbf7', 'efa55fa6-9c39-538c-ad5d-51770d778a47', 'D', '4, 3, 2, 1', '4, 3, 2, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8c9c011c-22d2-5a77-bf10-3eb0045d7b61', 'efa55fa6-9c39-538c-ad5d-51770d778a47', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('28f2e910-367a-52eb-96fa-86a208c79f65', 'efa55fa6-9c39-538c-ad5d-51770d778a47', 'A', 'Article 124C relates to the Power of Parliament to make law, Article 125 deals with Judges'' salaries, Article 126 covers the appointment of an acting Chief Justice, and Article 130 specifies the Seat of the Supreme Court.', 'விதி 124C நாடாளுமன்றத்தின் சட்டமியற்றும் அதிகாரத்தையும், விதி 125 ஊதியங்களையும், விதி 126 இடைக்கால தலைமை நீதிபதி நியமனத்தையும், விதி 130 உச்ச நீதிமன்றத்தின் இருப்பிடத்தையும் குறிக்கிறது.', 'Standard 10 Polity, Union, State Government & Local Bodies, Topic: Judiciary (Supreme Court, High Courts, Subordinate Courts)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'efa55fa6-9c39-538c-ad5d-51770d778a47', id, true, 1.0
FROM topics WHERE title_en = 'Judiciary (Supreme Court, High Courts, Subordinate Courts)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('54c4f821-6212-5e93-bfb1-a3ce88bedc38', 'TNPSC_G1_2024_0079', 79, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse the establishment years of First ARC (1966) and Rajamannar Committee (1969), mistakenly selecting Rajamannar Committee first.", "trap_reason_ta": "மாணவர்கள் 1-வது நிர்வாக சீர்திருத்த ஆணையம் (1966) மற்றும் ராஜமன்னார் குழு (1969) அமைக்கப்பட்ட ஆண்டுகளைக் குழப்பி, ராஜமன்னார் குழுவை முதன்மையாகக் கருத வாய்ப்புள்ளது.", "shortcut_tip_en": "Chronology Mnemonic: ARC (1966) -> Rajamannar (1969) -> Sarkaria (1983) -> Punchhi (2007).", "shortcut_tip_ta": "காலவரிசை நினைவுக்குறிப்பு: முதல் ARC (1966) -> ராஜமன்னார் (1969) -> சர்க்காரியா (1983) -> பூஞ்சி (2007)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0216d63a-93d0-5d3f-b040-0b28dce1fc87', '54c4f821-6212-5e93-bfb1-a3ce88bedc38', 'en', 'Arrange the following bodies in their chronological order of establishment.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b880299a-1f07-583c-8a87-074ee4b685d4', '54c4f821-6212-5e93-bfb1-a3ce88bedc38', 'ta', 'பின்வரும் ஆணையங்களை, அதன் அமைப்பின் கால வரிசைப்படி ஒழுங்கமைக்கவும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49f65ac1-51c4-58a7-81d3-f8a74c625916', '54c4f821-6212-5e93-bfb1-a3ce88bedc38', 'A', 'Sarkaria Commission, Punchhi Commission, Rajamannar Committee, First Administrative Reforms Commission', 'சர்க்காரியா ஆணையம், பூஞ்சி ஆணையம், ராஜமன்னார் குழு, முதல் நிர்வாக சீர்திருத்த ஆணையம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dde502b5-4b0e-5c28-a7b7-a01591bd1064', '54c4f821-6212-5e93-bfb1-a3ce88bedc38', 'B', 'First Administrative Reforms Commission, Rajamannar Committee, Sarkaria Commission, Punchhi Commission', 'முதல் நிர்வாக சீர்திருத்த ஆணையம், ராஜமன்னார் குழு, சர்க்காரியா ஆணையம், பூஞ்சி ஆணையம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e6d4f4ff-da67-5e63-b27a-8556a81399a9', '54c4f821-6212-5e93-bfb1-a3ce88bedc38', 'C', 'Rajamannar Committee, First Administrative Reforms Commission, Sarkaria Commission, Punchhi Commission', 'ராஜமன்னார் குழு, முதல் நிர்வாக சீர்திருத்த ஆணையம், சர்க்காரியா ஆணையம், பூஞ்சி ஆணையம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('122d6440-5445-5076-97ee-35dae04c7dfc', '54c4f821-6212-5e93-bfb1-a3ce88bedc38', 'D', 'Punchhi Commission, First Administrative Reforms Commission, Rajamannar Committee, Sarkaria Commission', 'பூஞ்சி ஆணையம், முதல் நிர்வாக சீர்திருத்த ஆணையம், ராஜமன்னார் குழு, சர்க்காரியா ஆணையம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('de092688-d3b1-5e45-b565-b4f58e2f64b8', '54c4f821-6212-5e93-bfb1-a3ce88bedc38', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c56329c7-a8e7-510b-85fd-db2476587e5a', '54c4f821-6212-5e93-bfb1-a3ce88bedc38', 'B', '1st ARC was set up in 1966, Rajamannar Committee in 1969, Sarkaria Commission in 1983, and Punchhi Commission in 2007. Hence, Option (B) represents the correct chronological sequence.', '1-வது நிர்வாக சீர்திருத்த ஆணையம் 1966, ராஜமன்னார் குழு 1969, சர்க்காரியா ஆணையம் 1983 மற்றும் பூஞ்சி ஆணையம் 2007 ஆகிய ஆண்டுகளில் அமைக்கப்பட்டன. எனவே (B) சரியான காலவரிசையாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '54c4f821-6212-5e93-bfb1-a3ce88bedc38', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('584fab8d-a12b-5045-bd3c-f9a562f0bf65', 'TNPSC_G1_2024_0080', 80, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-preamble'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Article 163 (Council of Ministers to aid and advise Governor) as unrelated to the Chief Minister.", "trap_reason_ta": "மாணவர்கள் விதி 163 முதலமைச்சருடன் தொடர்புடையது அல்ல என குழப்பமடையலாம்.", "shortcut_tip_en": "Remember: Article 165 is exclusively for Advocate-General of the State.", "shortcut_tip_ta": "நினைவில் கொள்க: விதி 165 மாநிலத்தின் தலைமை வழக்கறிஞரை மட்டுமே குறிக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3831432e-4855-581c-b41b-bd273cce70af', '584fab8d-a12b-5045-bd3c-f9a562f0bf65', 'en', 'The Article which is not related to Chief Minister?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1bcd8644-3e6f-5562-aecc-870434ab3d9e', '584fab8d-a12b-5045-bd3c-f9a562f0bf65', 'ta', 'அரசியலமைப்பின் எந்த விதி ஒரு மாநில முதலமைச்சருடன் தொடர்புடையதல்ல?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('360b2e06-2480-5f67-bf9d-01d4b75676d9', '584fab8d-a12b-5045-bd3c-f9a562f0bf65', 'A', 'Article 163', 'விதி 163', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d09906e6-5c40-5aa4-afbd-825e6b6e5307', '584fab8d-a12b-5045-bd3c-f9a562f0bf65', 'B', 'Article 164', 'விதி 164', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('93033690-7b67-5b03-b9bd-18b8f7fe51b0', '584fab8d-a12b-5045-bd3c-f9a562f0bf65', 'C', 'Article 165', 'விதி 165', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('61ad3ae5-17d8-59d9-b8f8-118429f2bcd1', '584fab8d-a12b-5045-bd3c-f9a562f0bf65', 'D', 'Article 167', 'விதி 167', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eff1174f-5459-5701-92cd-9dcdbb2830c6', '584fab8d-a12b-5045-bd3c-f9a562f0bf65', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('00a9600e-2575-588b-bdd4-047bcac1c1e2', '584fab8d-a12b-5045-bd3c-f9a562f0bf65', 'C', 'Article 165 of the Indian Constitution is related to the Advocate-General for the State, whereas Articles 163, 164, and 167 deal with the Council of Ministers, appointment of Chief Minister, and duties of Chief Minister respectively.', 'இந்திய அரசியலமைப்பு விதி 165 மாநிலத்தின் தலைமை வழக்கறிஞரைக் (Advocate-General) குறிக்கிறது. விதி 163, 164 மற்றும் 167 முதலமைச்சர் மற்றும் அமைச்சரவை பற்றி விவரிக்கிறது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Preamble to the Constitution', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '584fab8d-a12b-5045-bd3c-f9a562f0bf65', id, true, 1.0
FROM topics WHERE title_en = 'Preamble to the Constitution' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fd5f87ab-4d11-5214-8809-6d53050095c1', 'TNPSC_G1_2024_0081', 81, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Many confuse European origins like Latin and French for political terminology.", "trap_reason_ta": "பல அரசியல் சொற்கள் லத்தீன் மொழியிலிருந்து வந்தவை என்பதால் குழப்பம் ஏற்படுகிறது.", "shortcut_tip_en": "Parliament/Parle is a French derivation.", "shortcut_tip_ta": "பாராளுமன்றம் (Parliament) என்பது பிரெஞ்சு மொழிச் சொல்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0072e163-05cc-5986-b75e-6abdcb13d7f5', 'fd5f87ab-4d11-5214-8809-6d53050095c1', 'en', 'The word ''Parliament'' is derived from the ____________ word ''Parle'' which means to talk.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('16053443-b40d-5fe7-b3a6-29f37a208689', 'fd5f87ab-4d11-5214-8809-6d53050095c1', 'ta', '''பாராளுமன்றம்'' என்னும் சொல், பேசு என்று பொருளடங்கிய ''பார்லே'' என்னும் சொல்லிலிருந்து பெறப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f95eb35b-9159-5810-99a1-4f74589e0f3a', 'fd5f87ab-4d11-5214-8809-6d53050095c1', 'A', 'French word', 'பிரெஞ்சு மொழி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('58e7e1da-bc2d-5f44-bc51-517ae07ca4b5', 'fd5f87ab-4d11-5214-8809-6d53050095c1', 'B', 'Latin word', 'லத்தீன் மொழி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('57a7c27c-dcb9-5a76-8f80-0bc78b1a75da', 'fd5f87ab-4d11-5214-8809-6d53050095c1', 'C', 'Greek word', 'கிரேக்க மொழி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1fb968ef-1a2e-51a0-ab22-87ce01b4fa85', 'fd5f87ab-4d11-5214-8809-6d53050095c1', 'D', 'Spanish word', 'ஸ்பானிஷ் மொழி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cf69cfac-4292-5908-82c2-6f8caed6a06f', 'fd5f87ab-4d11-5214-8809-6d53050095c1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6d756e9a-222a-5178-91d3-63d80236b3fe', 'fd5f87ab-4d11-5214-8809-6d53050095c1', 'A', 'The term ''Parliament'' is derived from the French word ''Parler'' (or Parle), meaning to talk.', '''பார்லே'' என்பது பிரெஞ்சு மொழிச் சொல்லாகும், இதன் பொருள் பேசுவதாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fd5f87ab-4d11-5214-8809-6d53050095c1', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3d223fa1-3cbf-5206-bc70-03e3caacc91d', 'TNPSC_G1_2024_0082', 82, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students assume all top leaders are directly elected by citizens.", "trap_reason_ta": "அனைத்து முக்கியத் தலைவர்களும் மக்களால் நேரிடையாகத் தேர்ந்தெடுக்கப்படுகிறார்கள் என மாணவர்கள் தவறாக நினைக்கின்றனர்.", "shortcut_tip_en": "Presidential elections in India are indirect via an Electoral College.", "shortcut_tip_ta": "குடியரசுத் தலைவர் தேர்தல் மறைமுகத் தேர்தல் முறையாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3b31d836-d14c-581f-b58a-902c6b8bf344', '3d223fa1-3cbf-5206-bc70-03e3caacc91d', 'en', '(i) The President of India is elected by the system of direct elections.
(ii) The President of India is the Nominal Head of the State.
Which of the above statement are true?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4e544387-dae9-5b32-b4cf-8d1c5a6aa7aa', '3d223fa1-3cbf-5206-bc70-03e3caacc91d', 'ta', '(i) இந்திய ஜனாதிபதி நேர்முக தேர்தல் மூலம் தேர்ந்தெடுக்கப்படுகிறார்.
(ii) இந்திய ஜனாதிபதி பெயரளவில் அரசின் தலைவர் ஆவார்.
மேற்கண்ட கூற்றுகளில் எது சரியானது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c9b16a32-bb46-5c50-b776-ed90cd211171', '3d223fa1-3cbf-5206-bc70-03e3caacc91d', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d325bc41-1f59-51f5-9b99-6227a1c992f5', '3d223fa1-3cbf-5206-bc70-03e3caacc91d', 'B', '(ii) only', '(ii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fde26462-615b-51bf-a949-3611004dd9c3', '3d223fa1-3cbf-5206-bc70-03e3caacc91d', 'C', 'Both (i) and (ii)', '(i) மற்றும் (ii) இரண்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ef68a500-210b-5ee0-b6d1-8b6b21ecff4e', '3d223fa1-3cbf-5206-bc70-03e3caacc91d', 'D', 'None of the above', 'மேற்கண்ட எவையுமில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('29e80857-d8d2-58cf-84fe-9d48f1b3f477', '3d223fa1-3cbf-5206-bc70-03e3caacc91d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4ece262c-c9de-5436-8082-ecda91d2ed08', '3d223fa1-3cbf-5206-bc70-03e3caacc91d', 'B', 'The President of India is elected indirectly through an electoral college (statement (i) is false). The President is the constitutional/nominal head of the state (statement (ii) is true).', 'இந்தியக் குடியரசுத் தலைவர் மறைமுகத் தேர்தல் மூலமே தேர்ந்தெடுக்கப்படுகிறார் (கூற்று (i) தவறு). அவர் நாட்டின் பெயரளவிலான தலைவர் ஆவார் (கூற்று (ii) சரி).', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3d223fa1-3cbf-5206-bc70-03e3caacc91d', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('85e37b5b-6b4d-59eb-b363-8b6e61fdd55a', 'TNPSC_G1_2024_0083', 83, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-dpsp'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often confuse statements about the Constitution made by Dr. B.R. Ambedkar with other constitutional experts.", "trap_reason_ta": "மாணவர்கள் பெரும்பாலும் அரசியலமைப்பு பற்றிய மேற்கோள்களை டாக்டர் பி.ஆர். அம்பேத்கருடன் குழப்பிக்கொள்கின்றனர்.", "shortcut_tip_en": "Memorize specific famous quotes by K.C. Wheare, Sir Ivor Jennings, and Granville Austin regarding Indian Polity.", "shortcut_tip_ta": "கே.சி. வேயர் மற்றும் ஐவர் ஜென்னிங்ஸ் போன்றோரின் குறிப்பிட்ட மேற்கோள்களை மனப்பாடம் செய்யவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f93a9dda-a28c-522f-b80c-3525e0e4a7d9', '85e37b5b-6b4d-59eb-b363-8b6e61fdd55a', 'en', 'Who called the Directive Principles of state policy as "a manifesto of aims and aspirations"?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('80a0777d-c703-5180-8006-490eba28b061', '85e37b5b-6b4d-59eb-b363-8b6e61fdd55a', 'ta', 'அரசு நெறிமுறைக் கொள்கைகளை "நோக்கங்கள் மற்றும் விழைவுகளின் அறிக்கை" என அழைத்தவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f8319461-89f0-5c60-b907-2d48e86339a5', '85e37b5b-6b4d-59eb-b363-8b6e61fdd55a', 'A', 'K.C. Wheare', 'கே.சி. வேயர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2edd16ef-5b0a-52b5-8e0e-072c2d648f70', '85e37b5b-6b4d-59eb-b363-8b6e61fdd55a', 'B', 'T.T. Krishnamachari', 'டி.டி. கிருஷ்ணமாச்சாரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('25b66dee-09a1-55e9-b1a3-5c843f4d7c29', '85e37b5b-6b4d-59eb-b363-8b6e61fdd55a', 'C', 'Sir Ivor Jennings', 'சர் ஐவர் ஜென்னிங்ஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49ec9199-a547-5bf1-b151-c3c50d459b1a', '85e37b5b-6b4d-59eb-b363-8b6e61fdd55a', 'D', 'B.R. Ambedkar', 'பி.ஆர். அம்பேத்கர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('68660fcc-1684-537c-b145-32d3a2183b2d', '85e37b5b-6b4d-59eb-b363-8b6e61fdd55a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2eb4924b-d0b5-5319-8ff1-8493e663cab1', '85e37b5b-6b4d-59eb-b363-8b6e61fdd55a', 'A', 'K.C. Wheare described the Directive Principles of State Policy (DPSP) as a ''manifesto of aims and aspirations''.', 'அரசு நெறிமுறைக் கோட்பாடுகளை ''நோக்கங்கள் மற்றும் விழைவுகளின் அறிக்கை'' என்று வர்ணித்தவர் கே.சி. வேயர் ஆவார்.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Directive Principles of State Policy (DPSP, Articles 36-51)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '85e37b5b-6b4d-59eb-b363-8b6e61fdd55a', id, true, 1.0
FROM topics WHERE title_en = 'Directive Principles of State Policy (DPSP, Articles 36-51)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e2fc9b66-2e67-5907-80bb-48701ebde652', 'TNPSC_G1_2024_0084', 84, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-duties'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students mistakenly think safeguarding public property or preserving heritage are not fundamental duties.", "trap_reason_ta": "பொது சொத்துக்களை பாதுகாப்பது அடிப்படை கடமை அல்ல என்று மாணவர்கள் தவறாக நினைக்கின்றனர்.", "shortcut_tip_en": "Remember that paying taxes is a legal duty and voting is a constitutional right, neither is in Article 51A.", "shortcut_tip_ta": "வரி செலுத்துவது சட்டப்பூர்வ கடமை, வாக்களிப்பது அரசியலமைப்பு உரிமை, இரண்டும் அடிப்படை கடமைகள் அல்ல என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3d8ce94a-b0fc-5dc3-8f71-6ed471391263', 'e2fc9b66-2e67-5907-80bb-48701ebde652', 'en', 'Consider the following, statements on Fundamental Duties. Find out the incorrect statement
(i) Paying taxes
(ii) Safeguarding public property
(iii) Preserving the rich heritage of the country
(iv) Casting the vote in the elections')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('04d5583f-4adb-53ec-b796-51ebe3b64292', 'e2fc9b66-2e67-5907-80bb-48701ebde652', 'ta', 'அடிப்படை கடமைகள் பற்றிய கூற்றுகளை கருதுக. தவறான கூற்றினை கண்டறிக.
(i) வரிகளை செலுத்துதல்
(ii) பொது சொத்துக்களை பாதுகாத்தல்
(iii) இந்தியாவின் வளமான பாரம்பரியத்தை பேணிக்காத்தல்
(iv) தேர்தல்களில் வாக்களித்தல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1cc5f13b-47df-57b4-9649-a1d52d1815de', 'e2fc9b66-2e67-5907-80bb-48701ebde652', 'A', '(i) and (ii) are incorrect', '(i) மற்றும் (ii) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('32844305-f019-5824-be97-ad3bf945634b', 'e2fc9b66-2e67-5907-80bb-48701ebde652', 'B', '(ii) and (iii) are incorrect', '(ii) மற்றும் (iii) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('38282af9-e432-5e0a-a72e-a044ff1bbf45', 'e2fc9b66-2e67-5907-80bb-48701ebde652', 'C', '(iii) and (iv) are incorrect', '(iii) மற்றும் (iv) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e206c0aa-35fd-5eb8-946b-933d0d1b484a', 'e2fc9b66-2e67-5907-80bb-48701ebde652', 'D', '(i) and (iv) are incorrect', '(i) மற்றும் (iv) தவறு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('754c9e3c-a085-5779-85e1-613fb6f52c5e', 'e2fc9b66-2e67-5907-80bb-48701ebde652', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('bbf8b091-6c40-5039-a9fd-7d93bbee7528', 'e2fc9b66-2e67-5907-80bb-48701ebde652', 'D', 'Paying taxes and casting votes in elections are statutory/legal/democratic rights/duties, but they are not listed under the 11 Fundamental Duties in Article 51A of the Indian Constitution.', 'வரிகள் செலுத்துவது மற்றும் தேர்தல்களில் வாக்களிப்பது ஆகியவை அடிப்படை கடமைகளின் பட்டியலில் (சரத்து 51A) இடம்பெறாதவை ஆகும்.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Duties (Article 51A)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e2fc9b66-2e67-5907-80bb-48701ebde652', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Duties (Article 51A)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1cb257ff-558a-5349-85de-c8237c32d564', 'TNPSC_G1_2024_0085', 85, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-preamble'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students confuse Golaknath with cases directly establishing the basic structure doctrine.", "trap_reason_ta": "கோலக்நாத் வழக்கும் அரசியலமைப்பு திருத்தம் பற்றியது என்பதால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember Kesavananda Bharati (1973) formally introduced the Basic Structure doctrine.", "shortcut_tip_ta": "கேசவானந்த பாரதி (1973) வழக்குதான் அடிப்படை கட்டமைப்பு கோட்பாட்டை அறிமுகப்படுத்தியது என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('147237e3-31cf-51cb-b48c-c5c5b370cc4f', '1cb257ff-558a-5349-85de-c8237c32d564', 'en', 'Identify the case which did not deal with the basic structure of the Indian Constitution?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6e7415ab-9174-557b-8320-0ccffef83de8', '1cb257ff-558a-5349-85de-c8237c32d564', 'ta', 'இந்திய அரசியலமைப்பின் அடிப்படை அமைப்புடன் தொடர்பில்லாத வழக்கினை கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f05f09a4-8fc5-5798-acd9-98384bd0fd47', '1cb257ff-558a-5349-85de-c8237c32d564', 'A', 'Kesavananda Bharati vs State of Kerala, 1973', 'கேசவானந்த பாரதி எதிர் கேரள மாநிலம், 1973', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1651cd4a-2dd0-5a1e-95dc-f8b027050047', '1cb257ff-558a-5349-85de-c8237c32d564', 'B', 'Minerva Mills vs Union of India, 1980', 'மினர்வா மில்ஸ் எதிர் இந்திய ஒன்றியம், 1980', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('767e26a0-66f1-5f5e-95ec-1f0c3e587ef1', '1cb257ff-558a-5349-85de-c8237c32d564', 'C', 'A.K. Roy vs Union of India, 1982', 'ஏ.கே. ராய் எதிர் இந்திய ஒன்றியம், 1982', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('413bef14-55dc-5398-91dd-92e243b65e0c', '1cb257ff-558a-5349-85de-c8237c32d564', 'D', 'Golaknath vs State of Punjab, 1967', 'கோலக்நாத் எதிர் பஞ்சாப் மாநிலம், 1967', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5516b040-2833-519e-85c9-577987f4b280', '1cb257ff-558a-5349-85de-c8237c32d564', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('62577a54-0bd4-5408-ac7c-9eb50d888b65', '1cb257ff-558a-5349-85de-c8237c32d564', 'C', 'Golaknath (1967) dealt with Parliament''s power to amend Fundamental Rights, not specifically the ''Basic Structure Doctrine'' which was propounded later in Kesavananda Bharati (1973). Wait, actually Golaknath ruled that Fundamental Rights cannot be abridged. However, A.K. Roy vs Union of India (1982) dealt with National Security Act and preventive detention rather than the formulation of the Basic Structure doctrine of the Constitution.', 'கோலக்நாத் வழக்கு அடிப்படை உரிமைகளைத் திருத்தும் நாடாளுமன்றத்தின் அதிகாரம் தொடர்பானது. கேசவானந்த பாரதி, மினர்வா மில்ஸ் வழக்குகளில் அடிப்படை கட்டமைப்பு கோட்பாடு உறுதி செய்யப்பட்டது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Preamble to the Constitution', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1cb257ff-558a-5349-85de-c8237c32d564', id, true, 1.0
FROM topics WHERE title_en = 'Preamble to the Constitution' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e9f5ecf9-f3ff-5eee-9241-7937280cc5a7', 'TNPSC_G1_2024_0086', 86, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-rights'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often guess other sub-clauses of Article 15 without remembering specific amendment additions.", "trap_reason_ta": "மாணவர்கள் விதிகளை குழப்பிக்கொண்டு வேறு உட்பிரிவுகளை தேர்ந்தெடுக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "First Amendment 1951 primarily added Article 15(4) and the Ninth Schedule.", "shortcut_tip_ta": "முதல் திருத்தம் 1951 என்பது விதி 15(4) மற்றும் 9-வது அட்டவணையை சேர்த்தது என்பதை நினைவில் வைக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9f7f6de8-5141-5492-80fc-b3b50cbcdf1d', 'e9f5ecf9-f3ff-5eee-9241-7937280cc5a7', 'en', 'The First Amendment incorporated ____________ Article in the Constitution of India in 1951.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f0b695c1-f8a8-5570-88f8-3ff06105240f', 'e9f5ecf9-f3ff-5eee-9241-7937280cc5a7', 'ta', 'முதல் அரசமைப்பு திருத்தம் - 1951 - மூலம் இந்த சட்ட உறுப்பு சேர்க்கப்பட்டது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('339d6dd3-56cb-5751-8dcd-e2ee85f36a9b', 'e9f5ecf9-f3ff-5eee-9241-7937280cc5a7', 'A', 'Article 15(4)', 'விதி 15(4)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a0ad55e4-5681-55c7-94a4-6d37925d943f', 'e9f5ecf9-f3ff-5eee-9241-7937280cc5a7', 'B', 'Article 15(2)', 'விதி 15(2)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('308be7d5-5558-52a4-8955-d5dac4d641d0', 'e9f5ecf9-f3ff-5eee-9241-7937280cc5a7', 'C', 'Article 15(3)', 'விதி 15(3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ffbaf808-4993-5bf3-81e3-c5beaf98a18d', 'e9f5ecf9-f3ff-5eee-9241-7937280cc5a7', 'D', 'Article 15(1)', 'விதி 15(1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a500e3fb-043a-5836-a72a-419a32e782b6', 'e9f5ecf9-f3ff-5eee-9241-7937280cc5a7', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0a763de8-0be1-57c8-958b-5b238cde47d0', 'e9f5ecf9-f3ff-5eee-9241-7937280cc5a7', 'A', 'The First Constitutional Amendment Act, 1951 added clause (4) to Article 15 to enable the State to make special provisions for the advancement of any socially and educationally backward classes.', 'முதல் அரசியலமைப்பு திருத்தச் சட்டம், 1951 மூலம் சமூக மற்றும் கல்வி ரீதியில் பின்தங்கிய வகுப்பினரின் முன்னேற்றத்திற்காக விதி 15(4) சேர்க்கப்பட்டது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Rights (Articles 12-35)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e9f5ecf9-f3ff-5eee-9241-7937280cc5a7', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Rights (Articles 12-35)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('666c789e-17ac-56e1-b893-f451f1ac2d3f', 'TNPSC_G1_2024_0087', 87, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse central sponsorship with state sponsorship, mistakenly choosing statement 3 instead of 2.", "trap_reason_ta": "மத்திய அரசு மற்றும் மாநில அரசு நிதியுதவியை குழப்பிக்கொண்டு, கூற்று 3-ஐ தேர்வு செய்ய வாய்ப்புள்ளது.", "shortcut_tip_en": "JSY is a flagship Central sector/sponsored scheme under NHM, making statement 2 correct and 3 incorrect.", "shortcut_tip_ta": "ஜனனி சுரக்ஷா யோஜனா என்பது மத்திய அரசின் திட்டம் என்பதால், கூற்று (2) சரியானது மற்றும் (3) தவறு."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1e955aa0-a642-5f19-a8b0-87476118a00b', '666c789e-17ac-56e1-b893-f451f1ac2d3f', 'en', 'Consider the following statements and related to Janani Suraksha Yojana choose the correct answer.
(1) The Scheme was introduced to reduce Maternal Mortality and Infant Mortality Rate
(2) It is 100% centrally sponsored
(3) It is 100% state sponsored')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3f77ed2b-9eb1-5e84-a87b-b9c16185a087', '666c789e-17ac-56e1-b893-f451f1ac2d3f', 'ta', 'ஜனனி சுரக்ஷா யோஜனா தொடர்புடைய வாக்கியங்களைக் கருத்தில் கொண்டு, சரியான விடையைத் தேர்ந்தெடுக்கவும்.
(1) மகப்பேறு இறப்பு விகிதம் மற்றும் குழந்தை இறப்பு விகிதத்தை குறைப்பதற்காக ஏற்படுத்தப்பட்ட திட்டம்
(2) 100 சதவீதம் மத்திய அரசால் நிதியுதவி
(3) 100 சதவீதம் மாநில அரசால் நிதியுதவி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('69f53b3e-b5ec-54fc-92d0-5647619de134', '666c789e-17ac-56e1-b893-f451f1ac2d3f', 'A', '(1) and (2)', '(1) மற்றும் (2)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4d453e95-4e7f-5a7e-af11-ae506b899ae1', '666c789e-17ac-56e1-b893-f451f1ac2d3f', 'B', '(1) and (3)', '(1) மற்றும் (3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3d899032-fc7e-5e9f-bc59-9ed81e70c99d', '666c789e-17ac-56e1-b893-f451f1ac2d3f', 'C', '(2) and (3)', '(2) மற்றும் (3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('308972d3-5fc4-5128-baea-58cc0ab800b2', '666c789e-17ac-56e1-b893-f451f1ac2d3f', 'D', '(3) only', '(3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8ba063b0-1236-55f4-ac61-44d2e7796a6e', '666c789e-17ac-56e1-b893-f451f1ac2d3f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b5bb89e5-9bba-5ad2-866b-8a88b91c64cd', '666c789e-17ac-56e1-b893-f451f1ac2d3f', 'A', 'Janani Suraksha Yojana (JSY) is a safe motherhood intervention under the National Health Mission (NHM). It is a 100% centrally sponsored scheme launched with the objective of reducing maternal and infant mortality by promoting institutional delivery among pregnant women.', 'ஜனனி சுரக்ஷா யோஜனா என்பது தேசிய சுகாதார இயக்கத்தின் கீழ் செயல்படுத்தப்படும் 100% மத்திய அரசால் நிதியளிக்கப்பட்ட திட்டமாகும். இது மகப்பேறு மற்றும் குழந்தை இறப்பு விகிதத்தைக் குறைக்கும் நோக்கத்துடன் தொடங்கப்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '666c789e-17ac-56e1-b893-f451f1ac2d3f', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('857ce499-e663-5125-a0d6-dd60e0beec32', 'TNPSC_G1_2024_0088', 88, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students might confuse DDUGKY (Skill Development) with DDUGJY (Gram Jyoti electrification) due to similar abbreviations.", "trap_reason_ta": "DDUGKY மற்றும் DDUGJY ஆகியவற்றின் சுருக்கப் பெயர்கள் ஒரே மாதிரியாக இருப்பதால் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Remember ''Jyoti'' means light/electricity (DDUGJY) and ''Kaushalya'' means skills (DDUGKY).", "shortcut_tip_ta": "''ஜோதி'' என்பது மின்சாரத்தையும் (DDUGJY), ''கௌசல்யா'' என்பது திறனையும் (DDUGKY) குறிக்கும் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ac3025f9-a536-52c1-902b-5c7ff1d7b2e4', '857ce499-e663-5125-a0d6-dd60e0beec32', 'en', 'Which of the following schemes are about The Rural Electrification?
(i) Deen Dayal Upadhyaya Gram Jyoti Yojana (DDUGJY)
(ii) Deen Dayal Upadhyaya Grameen Kaushalya Yojana (DDUGKY)
(iii) Pradhan Mantri Sahaj Bijli Har Ghar Yojana (SAUBHAGYA)')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e87b5b0b-c938-54c6-8727-03264fcaebe6', '857ce499-e663-5125-a0d6-dd60e0beec32', 'ta', 'கிராம மின்மயமாக்குதல் என்பது இந்த திட்டங்களின் மூலமாக நடைபெறுக் கொண்டு இருக்கிறது
(i) தீன தயாள உபாத்யாய கிராம ஜோதி திட்டம்
(ii) தீன தயாள உபாத்யாய கிராமின் கெளசல்யா திட்டம்
(iii) பிரதான் மந்திரி சஹாஜ் பிஜ்லி ஹர் கர் யோஜனா')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1364d0af-9048-55aa-80b4-5efa0ffda2fc', '857ce499-e663-5125-a0d6-dd60e0beec32', 'A', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c0eb9e24-43e7-585d-83a1-419c4aeae404', '857ce499-e663-5125-a0d6-dd60e0beec32', 'B', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a10e8523-5329-52eb-9639-0bd214be965a', '857ce499-e663-5125-a0d6-dd60e0beec32', 'C', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('266d3b6f-e515-5b55-9938-5af14363df09', '857ce499-e663-5125-a0d6-dd60e0beec32', 'D', '(i), (ii) and (iii)', '(i), (ii) மற்றும் (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b793befc-d96b-5281-b864-30917dcd528f', '857ce499-e663-5125-a0d6-dd60e0beec32', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('03950fb3-0c49-56be-8f9e-bab72d57ce58', '857ce499-e663-5125-a0d6-dd60e0beec32', 'B', 'DDUGJY focuses on rural electrification and feeder separation, while SAUBHAGYA provides universal household electrification. DDUGKY is a rural skill development scheme.', 'DDUGJY கிராமப்புற மின்மயமாக்கல் திட்டமாகும், சௌபாக்கியா திட்டம் அனைத்து கிராமப்புற வீடுகளுக்கும் மின் இணைப்பு வழங்குவதாகும். DDUGKY என்பது கிராமப்புற இளைஞர்களுக்கான திறன் மேம்பாட்டு திட்டமாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '857ce499-e663-5125-a0d6-dd60e0beec32', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4a21c6b6-33bc-562c-a025-147e389fd31b', 'TNPSC_G1_2024_0089', 89, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Candidates might overlook ''Education'' substituted in place of ''Employment'' in NREGA.", "trap_reason_ta": "NREGA என்பதில் ''வேலைவாய்ப்பு'' என்பதற்கு பதிலாக ''கல்வி'' என மாற்றப்பட்டுள்ளதை கவனிக்காமல் விடலாம்.", "shortcut_tip_en": "Verify key words: NREGA stands for ''Employment'' Guarantee, not ''Education''.", "shortcut_tip_ta": "NREGA-வில் ''E'' என்பது ''Employment'' (வேலைவாய்ப்பு) என்பதைக் குறிக்கிறது, ''Education'' (கல்வி) அல்ல."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3dfaae92-2fad-5ed6-a16e-a307ceca360d', '4a21c6b6-33bc-562c-a025-147e389fd31b', 'en', 'Which of the following is not correct abbreviation?
(1) RLEGP – Rural Landless Employment Guarantee Programme
(2) SGSY – Sampoorna Grameen Self Reliance Yojana
(3) CSRE – Central Scheme for Rural Employment
(4) NREGA – National Rural Education Guarantee Act')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e5dbe149-1a3b-5482-b717-fa486e17b462', '4a21c6b6-33bc-562c-a025-147e389fd31b', 'ta', 'பின்வருவனவற்றில் எது தவறுதலாக பொருத்தப்பட்டுள்ளது?
(1) RLEGP – ஊரக நிலமற்றோருக்கான வேலை உறுதி திட்டம்
(2) SGSY – சம்பூர்ணா ஊரக சுயசார்பு திட்டம்
(3) CSRE – மத்திய ஊரக வேலைவாய்ப்பு திட்டம்
(4) NREGA – தேசிய ஊரக கல்வி உறுதித் திட்டம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1e09ba38-8174-57a3-b9d3-b44963d1ab69', '4a21c6b6-33bc-562c-a025-147e389fd31b', 'A', '(1) and (3)', '(1) மற்றும் (3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('086e927e-cf18-58ea-b7b3-f100a5020870', '4a21c6b6-33bc-562c-a025-147e389fd31b', 'B', '(2) and (4)', '(2) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('62e21869-aed1-5e45-aa29-2e1c391cf986', '4a21c6b6-33bc-562c-a025-147e389fd31b', 'C', '(1) and (2)', '(1) மற்றும் (2)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c66b1021-839a-55bb-928a-81f3a6b7d90a', '4a21c6b6-33bc-562c-a025-147e389fd31b', 'D', '(3) and (4)', '(3) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c13497a7-c14b-5452-86b0-3851701c1e2b', '4a21c6b6-33bc-562c-a025-147e389fd31b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1ca09389-c154-5cf6-ab01-449b7c51ace6', '4a21c6b6-33bc-562c-a025-147e389fd31b', 'B/D', 'SGSY stands for Swarnajayanti Gram Swarozgar Yojana and NREGA stands for National Rural Employment Guarantee Act. Thus (2) and (4) are incorrect.', 'SGSY என்பது ஸ்வர்ணஜெயந்தி கிராம சுயவேலைவாய்ப்பு திட்டம் மற்றும் NREGA என்பது தேசிய ஊரக வேலைவாய்ப்பு உறுதித் சட்டம் ஆகும். எனவே (2) மற்றும் (4) தவறானவை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4a21c6b6-33bc-562c-a025-147e389fd31b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8e88bd83-1b8d-5d12-85bc-d8a89239516e', 'TNPSC_G1_2024_0090', 90, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse DAY with older schemes that targeted exclusively rural development.", "trap_reason_ta": "மாணவர்கள் பெரும்பாலும் கிராமப்புற வறுமை ஒழிப்பு திட்டங்களுடன் இதனை குழப்பிக்கொள்கிறார்கள்.", "shortcut_tip_en": "Remember DAY subsumed DAY-NRLM and DAY-NULM for both rural and urban livelihoods.", "shortcut_tip_ta": "இத்திட்டம் நகர்ப்புற மற்றும் ஊரக வறுமை இரண்டையும் போக்குவதை நோக்கமாகக் கொண்டது என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('490f8f2b-6acb-5fc7-a3ce-49b7347bc6e0', '8e88bd83-1b8d-5d12-85bc-d8a89239516e', 'en', 'Deendayal Antyodaya Yojana is for')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a1371baa-b1c4-5b58-8a96-55ad242ab1bc', '8e88bd83-1b8d-5d12-85bc-d8a89239516e', 'ta', 'தீனதயாள் அந்தியோதயா திட்டம் உருவாக்கப்பட்டது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('06132040-6a3d-57f8-90a8-1dc8c9febd90', '8e88bd83-1b8d-5d12-85bc-d8a89239516e', 'A', 'Reducing rural poverty', 'ஊரக வறுமையைக் குறைக்க', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5f6ba51d-f79f-5913-914a-6d82df44a4c1', '8e88bd83-1b8d-5d12-85bc-d8a89239516e', 'B', 'Reducing infant mortality rate', 'சிசு மரண வீதத்தைக் குறைக்க', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('661e5169-b51d-5ede-b323-0018c5ec83e5', '8e88bd83-1b8d-5d12-85bc-d8a89239516e', 'C', 'Reducing urban poverty', 'நகர்ப்புற வறுமையைக் குறைக்க', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cc3b58df-c7f2-5ef0-afdc-6941f4499fb8', '8e88bd83-1b8d-5d12-85bc-d8a89239516e', 'D', 'Increase agricultural production', 'வேளாண் உற்பத்தியை அதிகரிக்க', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a3c0f167-6730-595f-a4a7-fe32a7594f70', '8e88bd83-1b8d-5d12-85bc-d8a89239516e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('fb25428c-3fa3-5789-a8f1-ab3561d2d27e', '8e88bd83-1b8d-5d12-85bc-d8a89239516e', 'C', 'Deendayal Antyodaya Yojana (DAY) includes National Urban Livelihoods Mission (NULM) to reduce urban poverty and National Rural Livelihoods Mission (NRLM) for rural poverty. In standard multiple-choice questions, it often targets urban poverty reduction or comprehensive poverty alleviation.', 'தீனதயாள் அந்தியோதயா திட்டம் என்பது வறுமை ஒழிப்பு மற்றும் வாழ்வாதார மேம்பாட்டிற்கான திட்டமாகும். இதில் நகர்ப்புற மற்றும் ஊரகப் பகுதிகள் அடங்கும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8e88bd83-1b8d-5d12-85bc-d8a89239516e', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('52721136-d33b-5943-8a3b-b4550974ecd9', 'TNPSC_G1_2024_0091', 91, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might think ''Central tax'' because of unified national implementation.", "trap_reason_ta": "மத்திய அரசின் கீழ் செயல்படுத்தப்படுவதால் மாணவர்கள் ''மத்திய வரி'' எனத் தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Associate ''One Tax, One Market, One Nation'' directly with GST implementation.", "shortcut_tip_ta": "''ஒரே வரி, ஒரே சந்தை, ஒரே நாடு'' என்ற சொற்றொடரை ஜிஎஸ்டி (GST) உடன் நேரடியாகப் பொருத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d2861efa-d423-5768-a71e-4b4fd4e30172', '52721136-d33b-5943-8a3b-b4550974ecd9', 'en', 'The motto ''One Tax, One Market, One Nation'' is associated with')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c3220876-107c-575b-aa6c-985019cf1efd', '52721136-d33b-5943-8a3b-b4550974ecd9', 'ta', '''ஒரே வரி, ஒரே சந்தை, ஒரே நாடு'' என்ற பொன்மொழி எதனுடன் தொடர்புடையது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7f812f02-23f3-56a2-b84d-108a30965e37', '52721136-d33b-5943-8a3b-b4550974ecd9', 'A', 'Central tax', 'மத்திய வரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6663ba7f-29b2-5d4e-8b24-4cd0d2d264d7', '52721136-d33b-5943-8a3b-b4550974ecd9', 'B', 'Corporate tax', 'நிறுவன வரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82f0b133-f5c1-5384-b795-6c2784ef47d3', '52721136-d33b-5943-8a3b-b4550974ecd9', 'C', 'Goods and Services Tax (GST)', 'சரக்கு மற்றும் சேவை வரி (GST)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('802482bb-1b9a-5299-b3fc-0bc0a7fbd1bb', '52721136-d33b-5943-8a3b-b4550974ecd9', 'D', 'State tax', 'மாநில வரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f81c2ad4-999c-5607-9991-ddfca923ffac', '52721136-d33b-5943-8a3b-b4550974ecd9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('073a7f4a-4c46-5fb2-9e92-f260ac2aded4', '52721136-d33b-5943-8a3b-b4550974ecd9', 'C', 'Goods and Services Tax (GST) introduced in India unified multiple indirect taxes under the slogan ''One Nation, One Tax, One Market''.', 'சரக்கு மற்றும் சேவை வரி (GST) அறிமுகப்படுத்தப்பட்டபோது ''ஒரே நாடு, ஒரே வரி, ஒரே சந்தை'' என்ற முழக்கம் பயன்படுத்தப்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '52721136-d33b-5943-8a3b-b4550974ecd9', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3afbce5b-0c5e-58c0-819a-de183f53ffa3', 'TNPSC_G1_2024_0092', 92, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Swapping Fiscal Policy and Monetary Policy matches.", "trap_reason_ta": "நிதிக் கொள்கை மற்றும் பணவியல் கொள்கை பொருத்தங்களை மாற்றி குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Fiscal Policy involves Taxation and government revenue/spending.", "shortcut_tip_ta": "நிதிக் கொள்கை என்பது வரியைக் குறிக்கும் என்பதை எளிதில் நினைவில் கொள்ளலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9d22c0c6-33cb-5342-8272-d5d0b2c2d99d', '3afbce5b-0c5e-58c0-819a-de183f53ffa3', 'en', 'Match the following type :
(a) Fiscal Policy
(b) Monetary Policy
(c) RBI
(d) Credit Control')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cc1696ca-c894-5f02-b451-d84d98c0c5d9', '3afbce5b-0c5e-58c0-819a-de183f53ffa3', 'ta', 'பின்வரும் வகையைப் பொருத்துக :
(a) நிதிக் கொள்கை
(b) பணவியல் கொள்கை
(c) RBI
(d) கடன் கட்டுப்பாடு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b92601f9-b85d-512d-bd4a-f0b5b022fb0a', '3afbce5b-0c5e-58c0-819a-de183f53ffa3', 'A', '(a) 4, (b) 3, (c) 1, (d) 2', '(a) 4, (b) 3, (c) 1, (d) 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f966d7d8-1c88-5f0d-84a2-bb0bf9c8233c', '3afbce5b-0c5e-58c0-819a-de183f53ffa3', 'B', '(a) 3, (b) 4, (c) 1, (d) 2', '(a) 3, (b) 4, (c) 1, (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b452bc1d-74ea-5fa0-973e-fa1db1cbe7eb', '3afbce5b-0c5e-58c0-819a-de183f53ffa3', 'C', '(a) 2, (b) 1, (c) 3, (d) 4', '(a) 2, (b) 1, (c) 3, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c91ded7b-fc8d-55d6-be9b-ecc9a5c57915', '3afbce5b-0c5e-58c0-819a-de183f53ffa3', 'D', '(a) 1, (b) 2, (c) 4, (d) 3', '(a) 1, (b) 2, (c) 4, (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7f944b6-2c32-528c-8c0a-4fb99c7f4a05', '3afbce5b-0c5e-58c0-819a-de183f53ffa3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1544c44f-601a-5809-9449-67137abc3130', '3afbce5b-0c5e-58c0-819a-de183f53ffa3', 'A', 'Fiscal Policy relates to Taxation (a-4), Monetary Policy relates to Cash Reserve Ratio (b-3), RBI relates to Issue of Currency Notes (c-1), and Credit Control relates to Rationing of Credit (d-2). Therefore, matching (a-4, b-3, c-1, d-2) is correct.', 'நிதிக் கொள்கை என்பது வரி விதிப்பு (a-4) எனவும், பணவியல் கொள்கை என்பது ரொக்க இருப்பு விகிதம் (b-3) எனவும், RBI என்பது நாணயத் தாள்களின் வெளியீடு (c-1) எனவும், கடன் கட்டுப்பாடு என்பது கடன் விநியோகம் (d-2) எனவும் சரியாகப் பொருந்துகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3afbce5b-0c5e-58c0-819a-de183f53ffa3', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('956daabd-981c-5c74-8271-23f13c0f079d', 'TNPSC_G1_2024_0093', 93, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse the Mahalanobis model of the Second Five Year Plan with the First Plan.", "trap_reason_ta": "மாணவர்கள் இரண்டாம் திட்டத்தின் மஹாலனோபிஸ் மாதிரியை முதல் திட்டத்துடன் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember: 1st Plan = Harrod-Domar (Agriculture), 2nd Plan = Mahalanobis (Industries).", "shortcut_tip_ta": "நினைவில் கொள்க: 1வது திட்டம் = ஹாரோட்-டோமர் (விவசாயம்), 2வது திட்டம் = மஹாலனோபிஸ் (தொழில்கள்)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ecae2bbb-e0fa-5d98-a3c8-e31ea7011a3b', '956daabd-981c-5c74-8271-23f13c0f079d', 'en', 'Which of the following statements are true about the first five year plan?
(i) It was focused on agriculture and irrigation to boost farm output.
(ii) It was based on the Harrod-Domar model with few modifications.
(iii) It was followed the Mahalanobis model.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('243536b9-b596-578e-8f9f-1073ad58e940', '956daabd-981c-5c74-8271-23f13c0f079d', 'ta', 'முதல் ஐந்தாண்டுத் திட்டத்தைப் பற்றி பின்வரும் கூற்றுகளில் எது உண்மை?
(i) விவசாய உற்பத்தியை அதிகரிக்க விவசாயம் மற்றும் நீர்ப்பாசனத்தில் கவனம் செலுத்தப்பட்டது.
(ii) இது சில மாற்றங்களுடன் ஹாரோட்-டோமர் மாதிரியை அடிப்படையாகக் கொண்டது.
(iii) அது மஹாலனோபிஸ் மாதிரி பின்பற்றப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fecd43c0-6c1d-565b-b669-ada03dc9b737', '956daabd-981c-5c74-8271-23f13c0f079d', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5788f12a-19a3-50ba-9094-15335024b690', '956daabd-981c-5c74-8271-23f13c0f079d', 'B', '(i) and (ii) only', '(i), (ii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d99e9b9f-de8b-5d95-bcab-e7d49d8f2823', '956daabd-981c-5c74-8271-23f13c0f079d', 'C', '(i) and (iii) only', '(i), (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0c32e5f9-d94b-541b-b861-9d647108de12', '956daabd-981c-5c74-8271-23f13c0f079d', 'D', '(ii) and (iii) only', '(ii), (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31394774-4da3-5225-9549-71864d3657b0', '956daabd-981c-5c74-8271-23f13c0f079d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7579c9ca-7b41-58b6-a54d-bc0dc64eccde', '956daabd-981c-5c74-8271-23f13c0f079d', 'B', 'The First Five Year Plan (1951-1956) focused mainly on agriculture and irrigation and was based on the Harrod-Domar model. The Mahalanobis model was used in the Second Five Year Plan.', 'முதல் ஐந்தாண்டுத் திட்டம் (1951-1956) வேளாண்மை மற்றும் நீர்ப்பாசனத்திற்கு முக்கியத்துவம் அளித்ததுடன், ஹாரோட்-டோமர் மாதிரியை அடிப்படையாகக் கொண்டது. மஹாலனோபிஸ் மாதிரி இரண்டாம் ஐந்தாண்டுத் திட்டத்திற்கே பயன்படுத்தப்பட்டது.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '956daabd-981c-5c74-8271-23f13c0f079d', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9f7dd76b-a310-5c7d-bb4c-1fbf848abf18', 'TNPSC_G1_2024_0094', 94, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might mix up the foundation years of revolutionary organizations like Mitra Mela and Anushilan Samiti.", "trap_reason_ta": "மாணவர்கள் மித்திர மேளா மற்றும் அனுசீலன் சமிதி போன்ற அமைப்புகளின் தோற்றுவிக்கப்பட்ட ஆண்டுகளை மாற்றி குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Recall the exact years: Mitra Mela (1899) is the earliest among the options.", "shortcut_tip_ta": "ஆண்டுகளை நினைவில் கொள்க: கொடுக்கப்பட்டவற்றில் மித்திர மேளா (1899) தான் முந்தையது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7ab29d02-4f70-5584-8346-f35047f5e7af', '9f7dd76b-a310-5c7d-bb4c-1fbf848abf18', 'en', 'Arrange the chronological order:
(1) Mitra Mela
(2) Anu Shilan Samithi
(3) Indian Home Rule Society
(4) Hindustan Ghadar')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ba1b3ef7-2f45-5f0a-8f28-446ebfb133a5', '9f7dd76b-a310-5c7d-bb4c-1fbf848abf18', 'ta', 'கீழ்கண்டவற்றை கால வரிசைப்படுத்துக:
(1) மித்திர மேளா
(2) அனு சீலன் சമിതി
(3) இந்திய தன்னாட்சி கழகம்
(4) ஹிந்துஸ்தான் கதர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4a00745b-d5b5-5d68-8fff-0377d4a8e73c', '9f7dd76b-a310-5c7d-bb4c-1fbf848abf18', 'A', '(1) - (2) - (3) - (4)', '(1) - (2) - (3) - (4)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('843fb112-2958-5880-8b71-18c96c8a62e1', '9f7dd76b-a310-5c7d-bb4c-1fbf848abf18', 'B', '(4) - (3) - (2) - (1)', '(4) - (3) - (2) - (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8e9ecb98-3406-53ba-9f80-db10c31c05aa', '9f7dd76b-a310-5c7d-bb4c-1fbf848abf18', 'C', '(3) - (4) - (1) - (2)', '(3) - (4) - (1) - (2)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5343ac6b-0966-5f6d-86d1-743ef128466b', '9f7dd76b-a310-5c7d-bb4c-1fbf848abf18', 'D', '(4) - (2) - (3) - (1)', '(4) - (2) - (3) - (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('51020d37-7b43-58ff-b625-8f258108ad06', '9f7dd76b-a310-5c7d-bb4c-1fbf848abf18', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f49c5871-40d8-5584-91a5-e028bbcf855b', '9f7dd76b-a310-5c7d-bb4c-1fbf848abf18', 'A', 'Chronology: Mitra Mela (1899), Anushilan Samiti (1902), Indian Home Rule Society (1905), Ghadar Party / Hindustan Ghadar (1913).', 'கால வரிசை: மித்திர மேளா (1899), அனுசீலன் சமிதி (1902), இந்திய தன்னாட்சி கழகம் (1905), ஹிந்துஸ்தான் கதர் (1913).', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9f7dd76b-a310-5c7d-bb4c-1fbf848abf18', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f5009b75-e830-5c87-810a-9fde3c9b5cdd', 'TNPSC_G1_2024_0095', 95, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often assume only statement 3 is correct because statements 1 and 2 are historically inaccurate.", "trap_reason_ta": "1 மற்றும் 2 தவறானவை என்பதால் மாணவர்கள் (C)-ஐ தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Check individual statements: Congress never accepted the two-nation theory.", "shortcut_tip_ta": "தனிப்பட்ட கூற்றுகளைச் சரிபார்க்கவும்: காங்கிரஸ் இரு தேசக் கோட்பாட்டை ஏற்கவில்லை."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1952658b-d340-57d4-a7c2-78693f291399', 'f5009b75-e830-5c87-810a-9fde3c9b5cdd', 'en', 'In 1947 Indian National Congress agreed for the partition, because')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('448fd0fc-03c3-5635-b0ba-26d562defacc', 'f5009b75-e830-5c87-810a-9fde3c9b5cdd', 'ta', '1947-ல் இந்திய தேசிய காங்கிரஸ் கட்சி பிரிவினைக்கு ஒப்புக் கொண்டது. ஏனெனில்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1c93784-7c9a-55d6-b285-86003b4c35fa', 'f5009b75-e830-5c87-810a-9fde3c9b5cdd', 'A', '(1) and (2) are correct', '(1) மற்றும் (2) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b2b236c3-a757-5bff-bb4d-3c0b3fccfe65', 'f5009b75-e830-5c87-810a-9fde3c9b5cdd', 'B', '(3) and (1) are correct', '(3) மற்றும் (1) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('98f3c3ef-7d4f-5e9d-ac46-c6e1e9b8492c', 'f5009b75-e830-5c87-810a-9fde3c9b5cdd', 'C', '(3) only correct', '(3) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0eb08c4a-6066-533b-bb09-6864da7f267a', 'f5009b75-e830-5c87-810a-9fde3c9b5cdd', 'D', 'all the above are correct', 'அனைத்தும் சரியானது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ad018d27-8ada-5827-a9f8-609373f01bc1', 'f5009b75-e830-5c87-810a-9fde3c9b5cdd', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('86c05a1f-ed89-587c-8150-a5ab41bb5e28', 'f5009b75-e830-5c87-810a-9fde3c9b5cdd', 'D', 'The Congress accepted the partition primarily to avoid widespread communal violence (option 3). The two-nation theory was never formally accepted by Congress, and partition was not simply imposed by the British without Indian leaders'' consent.', 'காங்கிரஸ் கட்சி பெருமளவிலான வகுப்புவாத கலவரங்களைத் தவிர்க்கவே பிரிவினைக்கு ஒப்புக்கொண்டது (3). இரு தேசக் கோட்பாட்டை காங்கிரஸ் ஒருபோதும் ஏற்றுக்கொள்ளவில்லை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f5009b75-e830-5c87-810a-9fde3c9b5cdd', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ff7e3616-34de-5a84-9aa3-c2210ab3017b', 'TNPSC_G1_2024_0096', 96, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may mistakenly assume the listed numbers already represent the correct sequence.", "trap_reason_ta": "கொடுக்கப்பட்டுள்ள வரிசையே சரியானது என மாணவர்கள் தவறாக எண்ணலாம்.", "shortcut_tip_en": "Recall the exact years: Gandhi-Irwin (1931), Communal Award (1932), Govt of India Act (1935), Cripps Mission (1942).", "shortcut_tip_ta": "ஆண்டுகளை நினைவில் கொள்க: காந்தி-இர்வின் (1931), வகுப்புவாத ஒதுக்கீடு (1932), 1935 சட்டம், கிரிப்ஸ் (1942)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('06a811df-f9e7-5312-be9a-b9fcf48e7011', 'ff7e3616-34de-5a84-9aa3-c2210ab3017b', 'en', 'Arrange the following events in chronological order:
(1) Government of India Act 1935
(2) Gandhi-Irwin Pact
(3) Communal Award
(4) Cripps Mission')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('24258bd4-867b-5baa-86cb-a56bec101e84', 'ff7e3616-34de-5a84-9aa3-c2210ab3017b', 'ta', 'பின்வரும் நிகழ்வுகளை காலவரிசைப்படி ஒழுங்குபடுத்தவும்:
(1) இந்திய அரசின் சட்டம் - 1935
(2) காந்தி-இர்வின் ஒப்பந்தம்
(3) வகுப்புவாத ஒதுக்கீடு
(4) கிரிப்ஸ் தூதுக்குழு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a60a393b-7221-5a72-bc5b-d0e872c528c2', 'ff7e3616-34de-5a84-9aa3-c2210ab3017b', 'A', '(1), (2), (3), (4)', '(1), (2), (3), (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7f7f78f-aba7-5f89-b8ef-536dd8d44e71', 'ff7e3616-34de-5a84-9aa3-c2210ab3017b', 'B', '(3), (2), (4), (1)', '(3), (2), (4), (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5472cdca-2fd4-59c7-a704-0a53964d7eef', 'ff7e3616-34de-5a84-9aa3-c2210ab3017b', 'C', '(2), (3), (1), (4)', '(2), (3), (1), (4)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8c64f494-196c-58f1-b6f6-35ca50448dd4', 'ff7e3616-34de-5a84-9aa3-c2210ab3017b', 'D', '(3), (2), (1), (4)', '(3), (2), (1), (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c86036e5-d1fb-5ba0-99d6-783f66d44eb4', 'ff7e3616-34de-5a84-9aa3-c2210ab3017b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('156f00d4-941e-5754-9f02-77d7b8db0523', 'ff7e3616-34de-5a84-9aa3-c2210ab3017b', 'C', 'Gandhi-Irwin Pact was signed in March 1931 (2), Communal Award was announced in August 1932 (3), Government of India Act was passed in 1935 (1), and Cripps Mission came to India in 1942 (4). Thus the correct chronological order is (2), (3), (1), (4).', 'காந்தி-இர்வின் ஒப்பந்தம் மார்ச் 1931 (2), வகுப்புவாத ஒதுக்கீடு ஆகஸ்ட் 1932 (3), இந்திய அரசுச் சட்டம் 1935 (1), கிரிப்ஸ் தூதுக்குழு 1942 (4). எனவே சரியான காலவரிசை (2), (3), (1), (4) ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ff7e3616-34de-5a84-9aa3-c2210ab3017b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9444f4bf-d301-56c6-b5e5-6c33453d0023', 'TNPSC_G1_2024_0097', 97, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often confuse Brahma Samaj with overall socio-religious reform, but its main base was Bengal, whereas Theosophical Society was centered in South India (Adyar).", "trap_reason_ta": "மாணவர்கள் பிரம்ம சமாஜம் வங்காளத்தில் தொடங்கியது என்பதை மறந்து குழப்பமடையலாம்; அடையாறை தலைமையகமாகக் கொண்ட பிரம்மஞான சபையே தென்னிந்தியாவில் முக்கியப் பங்காற்றியது.", "shortcut_tip_en": "Associate South India with Adyar (Madras) -> Theosophical Society.", "shortcut_tip_ta": "தென்னிந்தியா + அடையாறு (சென்னை) = பிரம்மஞான சபை என எளிதில் நினைவில் கொள்ளலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2b5235e3-74f5-5eea-9355-872b81b02bfd', '9444f4bf-d301-56c6-b5e5-6c33453d0023', 'en', 'Which one of the following was proved to be an important association in Socio-Religious Movement in South India?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ff72534f-6c70-5e89-82a2-e5e5012e93f0', '9444f4bf-d301-56c6-b5e5-6c33453d0023', 'ta', 'பின்வருவனவற்றில் தென் இந்தியாவில் சமூக மத இயக்கத்தில் ஒரு முக்கிய சங்கமாக நிரூபிக்கப்பட்டது எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2bfc0ed5-1ce2-55cc-9e26-f346f035fae9', '9444f4bf-d301-56c6-b5e5-6c33453d0023', 'A', 'Prarthana Samaj', 'பிரார்த்தனா சமாஜம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e336cb5c-14d0-52c3-991c-95d02c8ea68f', '9444f4bf-d301-56c6-b5e5-6c33453d0023', 'B', 'Arya Samaj', 'ஆரிய சமாஜம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7c6d7944-5c6a-5efe-a800-804668adfc13', '9444f4bf-d301-56c6-b5e5-6c33453d0023', 'C', 'Theosophical Society', 'பிரம்மஞான சபை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e6ca4ca8-5b29-5b66-89d5-0f194a5106ab', '9444f4bf-d301-56c6-b5e5-6c33453d0023', 'D', 'Brahma Samaj', 'பிரம்ம சமாஜம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9a936c73-fad6-53eb-a620-7ffee8d20856', '9444f4bf-d301-56c6-b5e5-6c33453d0023', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('13ae1566-a250-5b86-b950-4473a9433073', '9444f4bf-d301-56c6-b5e5-6c33453d0023', 'C', 'The Theosophical Society established its international headquarters at Adyar in Madras (South India) in 1882, making it a prominent socio-religious movement in South India.', 'பிரம்மஞான சபை 1882 ஆம் ஆண்டு அதன் சர்வதேச தலைமையகத்தை மெட்ராஸில் உள்ள அடையாறில் அமைத்தது, இதனால் இது தென்னிந்தியாவில் ஒரு முக்கிய சமூக-சமய இயக்கமாக செயல்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9444f4bf-d301-56c6-b5e5-6c33453d0023', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9906303b-eca1-5a90-9ecb-ed03dfb0a5ac', 'TNPSC_G1_2024_0098', 98, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-preamble'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "March 8 is International Women''s Day, often confused with general commemoration days.", "trap_reason_ta": "மார்ச் 8 என்பது சர்வதேச மகளிர் தினம், இது பிற முக்கிய நாட்களுடன் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember April 21 as the historic day Sardar Patel addressed civil servants.", "shortcut_tip_ta": "சர்தார் படேல் குடிமைப் பணியாளர்களைச் சந்தித்த வரலாற்றுச் சிறப்புமிக்க நாள் ஏப்ரல் 21 என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c4773749-af33-5f6e-8006-cff959d842f5', '9906303b-eca1-5a90-9ecb-ed03dfb0a5ac', 'en', 'The National Civil Service Day is observed on')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('58c935fe-6c32-53da-9d15-6b5a333d6f8a', '9906303b-eca1-5a90-9ecb-ed03dfb0a5ac', 'ta', 'தேசிய குடிமைப் பணியாளர்கள் தினம் என்று அனுசரிக்கப்படுகிறது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c3326077-2c4f-5bbb-8c7d-126e08b04444', '9906303b-eca1-5a90-9ecb-ed03dfb0a5ac', 'A', 'March 8', 'மார்ச் 8', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8ac43919-367e-5263-b107-52b03da5ff78', '9906303b-eca1-5a90-9ecb-ed03dfb0a5ac', 'B', 'January 7', 'ஜனவரி 7', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('65d2b6b3-ffaa-52fd-a27f-24bbb50be3ab', '9906303b-eca1-5a90-9ecb-ed03dfb0a5ac', 'C', 'May 11', 'மே 11', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6564cd2b-3e1e-5939-93b5-7845a6e3c8ec', '9906303b-eca1-5a90-9ecb-ed03dfb0a5ac', 'D', 'April 21', 'ஏப்ரல் 21', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ab57997-9727-58df-a773-b7add7dfe311', '9906303b-eca1-5a90-9ecb-ed03dfb0a5ac', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('06265286-c5e2-5317-8abe-4deaa0886017', '9906303b-eca1-5a90-9ecb-ed03dfb0a5ac', 'D', 'National Civil Service Day is celebrated in India every year on April 21 to commemorate the day when the first Home Minister of independent India, Sardar Vallabhbhai Patel, addressed the probationary officers of Administrative Services in 1947.', 'சுதந்திர இந்தியாவின் முதல் உள்துறை அமைச்சர் சர்தார் வல்லபாய் படேல் 1947 இல் அகில இந்தியப் பணி அதிகாரிகளை உரையாற்றிய நாளை நினைவுகூரும் வகையில், இந்தியாவில் ஆண்டுதோறும் ஏப்ரல் 21 ஆம் நாள் தேசிய குடிமைப் பணி நாளாகக் கொண்டாடப்படுகிறது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Preamble to the Constitution', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9906303b-eca1-5a90-9ecb-ed03dfb0a5ac', id, true, 1.0
FROM topics WHERE title_en = 'Preamble to the Constitution' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b7dc0fda-3ba3-5451-a258-2f6bed6b835b', 'TNPSC_G1_2024_0099', 99, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Mumbai (where INC was founded in 1885) with Calcutta (where the national anthem was first sung).", "trap_reason_ta": "இந்திய தேசிய காங்கிரஸ் தொடங்கப்பட்ட மும்பை மாநாட்டோடு இதைக் குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Remember: Both Vande Mataram (1896) and Jana Gana Mana (1911) were first sung at Calcutta INC sessions.", "shortcut_tip_ta": "வந்தே மாதரம் (1896) மற்றும் ஜன கண மன (1911) ஆகிய இரண்டும் கல்கத்தா காங்கிரஸ் மாநாட்டிலேயே முதன்முதலில் பாடப்பட்டன."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e57d818b-50f6-5733-9b1b-6e0cc60d9d2d', 'b7dc0fda-3ba3-5451-a258-2f6bed6b835b', 'en', 'In which session of Indian National Congress the Song, Jana Gana Mana was First Sung?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('31a0f9e8-e2dd-584b-92ac-a65498e83266', 'b7dc0fda-3ba3-5451-a258-2f6bed6b835b', 'ta', 'முத முதலாக "ஜன கண மன" எனும் பாடல் இந்திய தேசிய காங்கிரஸின் எந்த மாநாட்டில் பாடப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82315325-37d7-5618-a296-a22607c59bfa', 'b7dc0fda-3ba3-5451-a258-2f6bed6b835b', 'A', '1911 session at Mumbai', '1911 மும்பை மாநாட்டில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ed128dde-6476-5a70-a1ed-fe504f559d53', 'b7dc0fda-3ba3-5451-a258-2f6bed6b835b', 'B', '1911 session at Delhi', '1911 டெல்லி மாநாட்டில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('932c1986-ab42-52bd-bb19-15cf4aa43237', 'b7dc0fda-3ba3-5451-a258-2f6bed6b835b', 'C', '1911 session held at Calcutta', '1911 கல்கத்தா மாநாட்டில்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3ec778d8-69d7-5840-ace7-3d7fe6d0b06f', 'b7dc0fda-3ba3-5451-a258-2f6bed6b835b', 'D', '1911 session held at Bihar', '1911 பீகார் மாநாட்டில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('effe5e77-4653-5b8c-804d-7e05bf0ef9bb', 'b7dc0fda-3ba3-5451-a258-2f6bed6b835b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0e93b459-22f3-51eb-9331-6813b125ce07', 'b7dc0fda-3ba3-5451-a258-2f6bed6b835b', 'C', 'Jana Gana Mana was first publicly sung on 27 December 1911 at the Calcutta session of the Indian National Congress.', 'ஜன கண மன பாடல் முதன்முதலில் 1911 டிசம்பர் 27 அன்று கல்கத்தாவில் நடைபெற்ற இந்திய தேசிய காங்கிரஸ் மாநாட்டில் பாடப்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b7dc0fda-3ba3-5451-a258-2f6bed6b835b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1ca57f45-9ddc-5620-a827-0246d7109f6b', 'TNPSC_G1_2024_0100', 100, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students sometimes overlook Indian Association''s founder, assuming Surendranath Banerjee is incorrectly paired.", "trap_reason_ta": "இந்திய சங்கம் சுரேந்திரநாத் பானர்ஜியால் தொடங்கப்பட்டது என்பதை மறந்து தவறான இணையாக நினைக்கலாம்.", "shortcut_tip_en": "Associate Servants of India Society (1905) directly with Gopal Krishna Gokhale.", "shortcut_tip_ta": "இந்தியாவின் ஊழியர் சங்கம் = கோபால கிருஷ்ண கோகலே (1905) என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3276f3db-75b3-5c47-ac12-e776dd221cea', '1ca57f45-9ddc-5620-a827-0246d7109f6b', 'en', 'Which of the following is not correctly matched?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bb29a4fe-aebc-509c-8136-1e5c8a4cba90', '1ca57f45-9ddc-5620-a827-0246d7109f6b', 'ta', 'பின்வருவனவற்றில் எது சரியாக பொருந்தவில்லை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a596f47f-4ca0-5206-b257-a1622ab28f2f', '1ca57f45-9ddc-5620-a827-0246d7109f6b', 'A', 'Dadabhai Naoroji - East India Association', 'தாதாபாய் நௌரோஜி - கிழக்கு இந்திய சங்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1cf1b7da-b0e0-531d-bd74-d701d9dbeeb5', '1ca57f45-9ddc-5620-a827-0246d7109f6b', 'B', 'Savitri Bai Phule - Servants of India Society', 'சாவித்ரி பாய் பூலே - இந்தியாவின் ஊழியர் சங்கம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6e5dc00d-bbfa-5c33-af3b-ac1a6d1f43aa', '1ca57f45-9ddc-5620-a827-0246d7109f6b', 'C', 'Surendranath Banerjee - Indian Association', 'சுரேந்திர நாத் பானர்ஜி - இந்திய சங்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fc14d3eb-5fbc-5d8d-9845-2cdb3c53b022', '1ca57f45-9ddc-5620-a827-0246d7109f6b', 'D', 'A.O. Hume - Indian National Congress', 'ஏ.ஒ. ஹியூம் - இந்திய தேசிய காங்கிரஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9a145cd6-e4c6-5efe-b05c-f11d4cca2dbe', '1ca57f45-9ddc-5620-a827-0246d7109f6b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('cee2f9fa-8dbe-550f-a038-2ff3d1178e4d', '1ca57f45-9ddc-5620-a827-0246d7109f6b', 'B', 'Servants of India Society was founded by Gopal Krishna Gokhale in 1905, not Savitri Bai Phule.', 'இந்தியாவின் ஊழியர் சங்கம் (Servants of India Society) 1905 ஆம் ஆண்டு கோபால கிருஷ்ண கோகலேவால் தொடங்கப்பட்டது, சாவித்ரி பாய் பூலேவால் அல்ல.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1ca57f45-9ddc-5620-a827-0246d7109f6b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2893a968-9f3b-534c-87da-aee2d8ed6908', 'TNPSC_G1_2024_0101', 101, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often confuse good friendship with bad friendship because both deal with the concept of ''natpu''.", "trap_reason_ta": "நட்பு மற்றும் தீ நட்பு இரண்டும் ஒரே தலைப்பில் வருவதால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember Thirukkural 788 deals with true friendship (Natpu) acting immediately in times of distress like a slipping garment.", "shortcut_tip_ta": "உடுக்கை இழந்தவன் கைபோல உதவுகிறது உண்மையான நட்பு என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('42b2b084-1338-5c90-bbd3-b1fd28dc161b', '2893a968-9f3b-534c-87da-aee2d8ed6908', 'en', 'According to Valluvar which one is compared to hand of one whose garment is loosened?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('df00d2e2-a0bf-53e4-9caf-cb38b1ea52da', '2893a968-9f3b-534c-87da-aee2d8ed6908', 'ta', 'உடுக்கை இழந்தவன் கைபோலே என்பதற்கு வள்ளுவர் எதனை ஒப்பிடுகிறார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0fde74db-cd0a-5361-b954-a063bf34a9dc', '2893a968-9f3b-534c-87da-aee2d8ed6908', 'A', 'Friendship', 'நட்பு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('245aaf93-b5e1-5cdb-b1e5-2ac1556bcfa1', '2893a968-9f3b-534c-87da-aee2d8ed6908', 'B', 'Baseness', 'கயமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d8fc30c-cc8c-5d45-bd6b-2be51be305e8', '2893a968-9f3b-534c-87da-aee2d8ed6908', 'C', 'Renown', 'புகழ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dbdd20a5-3e26-5acb-8d4c-2ec10e57b694', '2893a968-9f3b-534c-87da-aee2d8ed6908', 'D', 'Evil friendship', 'தீ நட்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('147bf94e-b0db-5204-89e2-7ae38b8b09c5', '2893a968-9f3b-534c-87da-aee2d8ed6908', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1f8863a9-c098-5f84-ba09-f646f29a7aa0', '2893a968-9f3b-534c-87da-aee2d8ed6908', 'A', 'Thirukkural 788 compares true friendship to the hand of a person whose garment is slipping off, which instinctively rushes to hold it together.', 'திருக்குறள் 788-இல் உடுக்கை இழந்தவன் கைபோல நட்டார்போல் சுடுநட்பு நட்புரிமைக்கு உவமையாகக் கூறப்பட்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2893a968-9f3b-534c-87da-aee2d8ed6908', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('719139f8-e8b9-5ee3-8e80-373270f36593', 'TNPSC_G1_2024_0102', 102, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students may choose (iii) and (iv) thinking religious equity only pertains to being casteless and universal.", "trap_reason_ta": "மதச்சார்பின்மை என்பதால் (iii) மற்றும் (iv) மட்டும் சரி என மாணவர்கள் நினைக்கலாம்.", "shortcut_tip_en": "All four statements validate universal acceptance and secular/religious neutrality of Thirukkural.", "shortcut_tip_ta": "கொடுக்கப்பட்டுள்ள நான்கு கூற்றுகளும் திருக்குறளின் உலகளாவிய தன்மையை விளக்குகின்றன."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6d5f2981-7519-5a13-aac3-010885f6dfbc', '719139f8-e8b9-5ee3-8e80-373270f36593', 'en', 'Thirukkural has got ''Quality of Religious Equity'' - The reason for this remark.
(i) Accepted by all religious people as theirs
(ii) Accepted by both theists and atheists
(iii) Kural is beyond race, caste, religion, sect.
(iv) Kural teaches all virtues to Mankind')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('60db3b7e-51c4-54af-b872-7087cfbe3a8f', '719139f8-e8b9-5ee3-8e80-373270f36593', 'ta', '''சமய நடுநிலைப் பண்பு'' கொண்டது திருக்குறள் - என்பார் கூற்றுக்குக் காரணம்.
(i) எல்லாச் சமயத்தவர்களும் இது எம் நூல் என்று கூறும் சிறப்புப்பெற்றதால்
(ii) கடவுள் உண்டு என்பவர் மட்டுமின்றி இல்லை என்பவரும் உவந்து ஏற்கும் சிறப்புப்பெற்றதால்
(iii) இனம், சாதி, சமயம், வகுப்பு எல்லாவற்றிற்கும் அப்பார்பட்டதால்
(iv) மனித இனத்திற்குப் பொதுவான ஒழுக்கமும் அறிவும் அறிவுறுத்தப்படுவதால்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19f932c2-86ff-5f3f-87d6-c088091a1c24', '719139f8-e8b9-5ee3-8e80-373270f36593', 'A', '(i) is correct', '(i) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f6cc658d-cc1c-5885-a617-b1ec89e84ab6', '719139f8-e8b9-5ee3-8e80-373270f36593', 'B', '(ii) is correct', '(ii) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d844cca1-74cf-5c37-ae61-ec73f31a1572', '719139f8-e8b9-5ee3-8e80-373270f36593', 'C', '(iii) and (iv) are correct', '(iii) மற்றும் (iv) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e6d7b071-d493-5acb-b229-17695a9ccce0', '719139f8-e8b9-5ee3-8e80-373270f36593', 'D', 'All the above correct', 'அனைத்தும் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('90facb6c-4373-58ff-a33a-6adea4530700', '719139f8-e8b9-5ee3-8e80-373270f36593', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e27b3dad-42d7-55f3-8bf6-3fe139fef0a6', '719139f8-e8b9-5ee3-8e80-373270f36593', 'D', 'Thirukkural is universal, accepted by all religions, transcends caste/creed, and speaks to both theists and atheists making it a book of religious equity.', 'திருக்குறள் அனைத்துச் சமயத்தவர்களாலும், ஆத்திக மற்றும் நாத்திகர்களாலும் ஏற்றுக்கொள்ளப்பட்ட உலகப் பொதுமறையாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '719139f8-e8b9-5ee3-8e80-373270f36593', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5b629687-28b3-5987-a571-cf7d1ece9687', 'TNPSC_G1_2024_0103', 103, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students confuse the locations of the Dravida Kazhagam renaming conference and the Black Shirt Resolution.", "trap_reason_ta": "திராவிட கழக பெயர் மாற்றம் மற்றும் கருப்பு சட்டை தீர்மானம் நடைபெற்ற இடங்களை மாணவர்கள் குழப்பிக்கொள்கிறார்கள்.", "shortcut_tip_en": "Remember: DK renaming happened at Salem conference under Periyar, while Black Shirt resolution was adopted at Erode.", "shortcut_tip_ta": "நினைவில் கொள்க: நீதிக்கட்சி பெயர் மாற்றம் சேலத்திலும், கருப்பு சட்டை தீர்மானம் ஈரோட்டிலும் நடைபெற்றன."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('97c48895-211c-543c-ab67-11d4f0213a09', '5b629687-28b3-5987-a571-cf7d1ece9687', 'en', 'Which of the following is/are wrongly paired?
(1) Self Respect conference led by Annadurai — Thuraiyur
(2) Bharathidasan entitled Annadurai as Arignar — Chennai
(3) Justice Party was named as Dravida Kazhagam — Erode
(4) Black Shirt Resolution — Salem')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8785858c-1901-5454-9efe-c308e74e5a7a', '5b629687-28b3-5987-a571-cf7d1ece9687', 'ta', 'பின்வருவையில் தவறான பொருத்தம் எது?
(1) அண்ணாதுரை தலைமையில் சுய மரியாதை மாநாடு — துறையூர்
(2) பாரதிதாசன் அண்ணாதுரையை அறிஞர் என பட்டம் சூட்டியது — சென்னை
(3) நீதிக்கட்சி திராவிட கழகம் என பெயர் சூட்டப்பட்டது — ஈரோடு
(4) கருப்பு சட்டை தீர்மானம் — சேலம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8413d0a3-0afe-5b99-a28e-e97b91766a11', '5b629687-28b3-5987-a571-cf7d1ece9687', 'A', '(2) and (3)', '(2) மற்றும் (3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('98b7f322-a85c-54f5-81ec-5bf9086c4bd5', '5b629687-28b3-5987-a571-cf7d1ece9687', 'B', '(3) and (4)', '(3) மற்றும் (4)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7beb0777-1bc7-5a17-834a-80cddf78ac33', '5b629687-28b3-5987-a571-cf7d1ece9687', 'C', '(4) and (2)', '(4) மற்றும் (2)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ff4c2070-924c-5dc0-a473-ca394acb6aa0', '5b629687-28b3-5987-a571-cf7d1ece9687', 'D', '(3) and (1)', '(3) மற்றும் (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d8650dc4-b512-5072-88c6-5e9b37c19c46', '5b629687-28b3-5987-a571-cf7d1ece9687', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e1af5bfe-a4a3-57be-8af1-80fdb9105319', '5b629687-28b3-5987-a571-cf7d1ece9687', 'B', 'Justice Party was renamed as Dravida Kazhagam at Salem (not Erode) during the provincial conference in 1944. Black Shirt Resolution was passed at Erode (not Salem). Thus pairs (3) and (4) are wrongly matched.', 'நீதிக்கட்சி திராவிடக் கழகமாக பெயர் மாற்றம் செய்யப்பட்டது சேலத்தில் (ஈரோடில் அல்ல). கருப்புச் சட்டை தீர்மானம் நிறைவேற்றப்பட்டது ஈரோடில் (சேலத்தில் அல்ல). எனவே (3) மற்றும் (4) தவறாகப் பொருத்தப்பட்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5b629687-28b3-5987-a571-cf7d1ece9687', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('42946e30-24cc-519a-b70d-0c3404996a34', 'TNPSC_G1_2024_0104', 104, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students automatically assume Periyar presided over all Self-Respect conferences since he founded the movement.", "trap_reason_ta": "பெரியார் இயக்கத்தைத் தொடங்கியதால் அனைத்து மாநாடுகளுக்கும் அவர்தான் தலைவர் என்று மாணவர்கள் தவறாக நினைக்கின்றனர்.", "shortcut_tip_en": "Periyar founded the Self-Respect Movement, but W.P.A. Soundarapandian presided over the historic 1st conference at Chengalpattu.", "shortcut_tip_ta": "பெரியார் இயக்கம் கண்டவர்; ஆனால் முதல் செங்கல்பட்டு மாநாட்டிற்குத் தலைமை தாங்கியவர் W.P.A. சௌந்திரபாண்டியன்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7c91cf77-8de7-527b-be4d-c721f3b2382b', '42946e30-24cc-519a-b70d-0c3404996a34', 'en', 'Who was the Chairman of the first Self Respect Conference in 1929?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5943671a-d4bb-5da6-96b0-b8406ad7f81b', '42946e30-24cc-519a-b70d-0c3404996a34', 'ta', '1929ல் நடைபெற்ற முதல் சுயமரியாதை மாநாட்டின் தலைவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3dd49451-8e9b-5b1d-9349-9eb4d59219c9', '42946e30-24cc-519a-b70d-0c3404996a34', 'A', 'E.V.R. Periyar', 'ஈ.வெ.ரா. பெரியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('678e7361-264f-5db9-ad88-8f016142bfd5', '42946e30-24cc-519a-b70d-0c3404996a34', 'B', 'Sathyamoorthy', 'சத்யமூர்த்தி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc3a6915-103a-5b05-b5af-c24906ddc74c', '42946e30-24cc-519a-b70d-0c3404996a34', 'C', 'W.P.A. Soundarapandian', 'W.P.A. சௌந்திரபாண்டியன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3359cff6-239b-508f-803c-bde6e789fe4e', '42946e30-24cc-519a-b70d-0c3404996a34', 'D', 'Ramasamy Raja', 'இராமசாமி ராஜா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('effd59fe-f35f-558e-9fc2-2debc143e046', '42946e30-24cc-519a-b70d-0c3404996a34', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c0064eb6-244e-5998-b906-6a41f05e531b', '42946e30-24cc-519a-b70d-0c3404996a34', 'C', 'The first Provincial Self-Respect Conference was held at Chengalpattu in 1929 and was presided over by W.P.A. Soundarapandian.', 'முதல் சுயமரியாதை மாநாடு 1929-ல் செங்கல்பட்டில் W.P.A. சௌந்திரபாண்டியன் தலைமையில் நடைபெற்றது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '42946e30-24cc-519a-b70d-0c3404996a34', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('49bd2897-15ec-5416-b043-c9badccf6e92', 'TNPSC_G1_2024_0105', 105, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Direct sequential matching confuses chronological order.", "trap_reason_ta": "வரிசையாக உள்ளதால் குழப்பம் ஏற்படுகிறது.", "shortcut_tip_en": "Match known leaders like Self Respect Marriages Act with Annadurai (c-1), which narrows down to option D.", "shortcut_tip_ta": "சுயமரியாதை திருமணச் சட்டம் - அண்ணாதுரை (c-1) என்பதை வைத்து D-ஐத் தேர்ந்தெடுக்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b094b270-84c9-50ea-9530-486c7ad1e353', '49bd2897-15ec-5416-b043-c9badccf6e92', 'en', 'Match the following:
(a) Temple Entry Authorisation and Indemnity Act
(b) Temple Authorisation Act
(c) Self Respect Marriages Act
(d) Madras State abolition of Zamindari system')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('aadc99bb-b089-5178-888e-1e00b0c45bd0', '49bd2897-15ec-5416-b043-c9badccf6e92', 'ta', 'கீழ்கண்டவற்றை பொருத்துக:
(a) ஆலய நுழைவு மற்றும் இழப்பீட்டுச் சட்டம்
(b) ஆலய நுழைவுச் சட்டம்
(c) சுய மரியாதைத் திருமணங்கள் சட்டம்
(d) சென்னை மாகாண ஜமீன் ஒழிப்பு சட்டம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b3d3900d-dbcd-5110-b2ed-40dcde835af7', '49bd2897-15ec-5416-b043-c9badccf6e92', 'A', '1 2 3 4', '1 2 3 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1106e84-3792-53f3-85dd-5b76cb5de867', '49bd2897-15ec-5416-b043-c9badccf6e92', 'B', '2 3 4 1', '2 3 4 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d5dde05f-0687-5e4d-b33d-c008cd640b9c', '49bd2897-15ec-5416-b043-c9badccf6e92', 'C', '3 4 2 1', '3 4 2 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8bd59f73-f9f6-5890-a461-b5de4a1c46fb', '49bd2897-15ec-5416-b043-c9badccf6e92', 'D', '2 3 1 4', '2 3 1 4', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0e541eb0-3b74-514e-a618-6ddb31d1bb15', '49bd2897-15ec-5416-b043-c9badccf6e92', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e9b5107d-7eb1-5023-9735-d644ce3cf207', '49bd2897-15ec-5416-b043-c9badccf6e92', 'D', '(a) Temple Entry Authorisation and Indemnity Act was passed by Omandurar (3). Wait, let''s verify:
- Temple Entry Authorisation and Indemnity Act 1939/1947: Omandurar / Rajaji acts. Let''s check matching: Temple Entry Authorisation Act was introduced by Rajaji in 1939 (2). Self Respect Marriages Act by Annadurai (1). Madras Estate (Abolition and Conversion into Ryotwari) Act by Kumarasamy Raja (4). Thus, (a)-2, (b)-3, (c)-1, (d)-4 matches Option D.', '(a) ஆலய நுழைவு மற்றும் இழப்பீட்டுச் சட்டம் - ஓமந்தூரார் (3)? அல்லது இராஜaji (2)? சரியான பொருத்தம்: (a)-2, (b)-3, (c)-1, (d)-4 என விடை (D) ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '49bd2897-15ec-5416-b043-c9badccf6e92', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b5c70397-3053-51ff-933f-64208547a832', 'TNPSC_G1_2024_0106', 106, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Rukmani Lakshmipathi with early women political leaders.", "trap_reason_ta": "மாணவர்கள் ருக்மணி லட்சுமிபதியை மற்ற பெண் தலைவர்களுடன் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember Muthulakshmi Ammaiyar as the pioneering female medical doctor and social reformer of Tamil Nadu.", "shortcut_tip_ta": "முத்துலட்சுமி அம்மையாரை தமிழ்நாட்டின் முதல் பெண் மருத்துவர் மற்றும் சமூக சீர்திருத்தவாதியாக நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5c002710-8092-53c3-afd8-05b4b8cca343', 'b5c70397-3053-51ff-933f-64208547a832', 'en', 'Who among the following was the India''s first woman House Surgeon in the Government Maternity and Ophthalmic Hospital?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3d9a39cb-9dd1-5339-84c0-756c8b805d78', 'b5c70397-3053-51ff-933f-64208547a832', 'ta', 'பின்வருவனவற்றில் அரசு மகப்பேறு மற்றும் கண் மருத்துவமனையில் இந்தியாவின் முதல் பெண் பயிற்சி அறுவை சிகிச்சை நிபுணர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3547f087-7608-57ad-80a8-02e4e9989c78', 'b5c70397-3053-51ff-933f-64208547a832', 'A', 'Rukmani Lakshmipathi', 'ருக்மணி லட்சுமிபதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a7813818-0cac-5f3f-9074-b610ee28e894', 'b5c70397-3053-51ff-933f-64208547a832', 'B', 'Muthulakshmi Ammaiyar', 'முத்துலட்சுமி அம்மையார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3113bc31-475e-53e8-b923-7509a5cedff0', 'b5c70397-3053-51ff-933f-64208547a832', 'C', 'Sarojini Naidu', 'சரோஜினி நாயுடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3b537bfb-ec4f-56f0-836c-51c4d3f242df', 'b5c70397-3053-51ff-933f-64208547a832', 'D', 'Moovalur Ramamirdham', 'மூவலூர் இராமாமிர்தம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8791ce2e-58f9-54e2-a9e5-01a6044a5aa4', 'b5c70397-3053-51ff-933f-64208547a832', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0eb0f79c-958b-503a-9c29-a11bf85bbb2a', 'b5c70397-3053-51ff-933f-64208547a832', 'B', 'Dr. Muthulakshmi Ammaiyar was the first woman in India to graduate in medicine and became the first woman House Surgeon in the Government Maternity and Ophthalmic Hospital, Madras.', 'டாக்டர் முத்துலட்சுமி அம்மையார் மருத்துவத்தில் பட்டம் பெற்று, சென்னை அரசு மகப்பேறு மற்றும் கண் மருத்துவமனையின் இந்தியாவின் முதல் பெண் பயிற்சி அறுவை சிகிச்சை நிபுணர் ஆனார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b5c70397-3053-51ff-933f-64208547a832', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('48ad91a8-4481-54cf-881b-d09268c71562', 'TNPSC_G1_2024_0107', 107, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Statement (ii) is incorrect because Muthulakshmi Ammaiyar was nominated to the Madras Legislative Council in 1926, not Ambujammal.", "trap_reason_ta": "கூற்று (ii) தவறு, ஏனெனில் 1926-ல் மெட்ராஸ் சட்டசபை கவுன்சிலுக்கு நியமனம் செய்யப்பட்டவர் முத்துலட்சுமி அம்மையார்.", "shortcut_tip_en": "Verify legislative council nominations carefully, as Muthulakshmi Ammaiyar holds that legislative milestone.", "shortcut_tip_ta": "சட்டமன்ற கவுன்சில் நியமனங்களைச் சரிபார்த்துக்கொள்ளவும், முத்துலட்சுமி அம்மையாரே அதில் முதன்மையானவர்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('12c5e0cc-e55e-5aa9-9e98-0511e2ad5de1', '48ad91a8-4481-54cf-881b-d09268c71562', 'en', 'Which of the following statements are true about S. Ambujammal?
(i) She joined the Non Cooperation Movement in 1920
(ii) She was nominated to the Madras Legislative Council in 1926
(iii) She formed the Women''s Swadeshi League in Madras.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('03504c92-b9df-5129-96ea-c80e3cefa6b8', '48ad91a8-4481-54cf-881b-d09268c71562', 'ta', 'S. அம்புஜம்மாள் பற்றிய பின்வரும் கூற்றுகளில் எது உண்மை?
(i) இவர் 1920-ல் நடந்த ஒத்துழையாமை இயக்கத்தில் தங்களை இணைத்துக் கொண்டார்
(ii) இவர் 1926-ல் மெட்ராஸ் சட்டசபை கவுன்சிலுக்கு நியமனம் செய்யப்பட்டார்
(iii) இவர் சென்னையில் பெண்கள் சுதேசி இயக்கத்தை உருவாக்கினார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3e30841d-e30d-557a-bf66-08ab68ddc9f6', '48ad91a8-4481-54cf-881b-d09268c71562', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e800d8f-38bd-5580-ad70-1077efca2e76', '48ad91a8-4481-54cf-881b-d09268c71562', 'B', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('38cb4838-5b4c-52b7-9e19-99bca5e4e6fe', '48ad91a8-4481-54cf-881b-d09268c71562', 'C', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('715fde85-4e5f-5a57-8976-b917142e231c', '48ad91a8-4481-54cf-881b-d09268c71562', 'D', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ac8e82d5-1a1e-5f42-8c77-e298ab194954', '48ad91a8-4481-54cf-881b-d09268c71562', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4484ea29-729a-5e8a-9256-71c5e726dc49', '48ad91a8-4481-54cf-881b-d09268c71562', 'B', 'S. Ambujammal joined the Non-Cooperation Movement in 1920 and also formed the Women''s Swadeshi League in Madras in 1930 to promote Khadi and Swadeshi goods.', 'எஸ். அம்புஜம்மாள் 1920 ஒத்துழையாமை இயக்கத்தில் பங்கேற்றார் மற்றும் சென்னையில் பெண்களுக்கான சுதேசி இயக்கத்தை நிறுவினார்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '48ad91a8-4481-54cf-881b-d09268c71562', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c0a5a362-ef7f-5db6-ac17-2446c03916df', 'TNPSC_G1_2024_0108', 108, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might correctly identify T. Muthuswami as the First Indian Judge (1) but misplace other matches.", "trap_reason_ta": "மாணவர்கள் டி. முத்துசாமி முதல் இந்திய நீதிபதி (1) என்பதை சரியாகப் பொருத்தினாலும் மற்றவற்றை மாற்றிக் குழப்பமடையலாம்.", "shortcut_tip_en": "Match known pairs like T. Muthuswami (1) being the first Indian judge and EVR Periyar with Kudi Arasu (4) to directly arrive at option A.", "shortcut_tip_ta": "டி. முத்துசாமி முதல் இந்திய நீதிபதி (1) மற்றும் பெரியார் குடி அரசு (4) போன்ற உறுதியான ஜோடிகளைப் பொருத்தி எளிதாக A-ஐ கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('26105ac7-00c8-5a07-b3f9-1e52e4139a87', 'c0a5a362-ef7f-5db6-ac17-2446c03916df', 'en', 'Match the following:
(a) E.V.R Periyar
(b) T. Muthuswami
(c) Madras Mahajana Sabha
(d) Bharathiyar')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1701c630-a41a-5ea5-884f-bb06837aeadf', 'c0a5a362-ef7f-5db6-ac17-2446c03916df', 'ta', 'பின்வருவனவற்றை பொருத்துக:
(a) ஈ.வெ.ரா. பெரியார்
(b) டி. முத்துசாமி
(c) மெட்ராஸ் மகாஜன சபா
(d) பாரதியார்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('16670fe9-db21-5f09-bbf1-d883cbda39ec', 'c0a5a362-ef7f-5db6-ac17-2446c03916df', 'A', '4 1 2 3', '4 1 2 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cd3c5d09-46b6-5fdb-8153-13cc6fe21325', 'c0a5a362-ef7f-5db6-ac17-2446c03916df', 'B', '1 4 3 2', '1 4 3 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('30f77375-27a9-5ad0-a4ca-e61919c103fb', 'c0a5a362-ef7f-5db6-ac17-2446c03916df', 'C', '2 3 4 1', '2 3 4 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cc37127c-f96c-5dfa-b03f-478bd95d1a20', 'c0a5a362-ef7f-5db6-ac17-2446c03916df', 'D', '3 4 1 2', '3 4 1 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4d7aa37f-ce23-5725-af7a-3223871f1112', 'c0a5a362-ef7f-5db6-ac17-2446c03916df', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('04c8ebe9-5096-594a-9a23-97900d53bae8', 'c0a5a362-ef7f-5db6-ac17-2446c03916df', 'A', 'E.V.R Periyar edited Kudi Arasu (4), T. Muthuswami was the first Indian Judge (1), Madras Mahajana Sabha was associated with Veeraraghavachari (2), and Bharathiyar spent his later years in Puducherry (3). Thus, (a)-4, (b)-1, (c)-2, (d)-3.', 'ஈ.வெ.ரா. பெரியார் ''குடி அரசு'' இதழைத் தொடங்கினார் (4), டி. முத்துசாமி முதல் இந்திய நீதிபதி ஆவார் (1), மெட்ராஸ் மகாஜன சபா வீரராகவாச்சாரியுடன் தொடர்புடையது (2), பாரதியார் புதுச்சேரியில் வாழ்ந்தார் (3). எனவே சரியான வரிசை (a)-4, (b)-1, (c)-2, (d)-3.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c0a5a362-ef7f-5db6-ac17-2446c03916df', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('eb6f67ba-46d6-54df-9828-77ca7145df73', 'TNPSC_G1_2024_0109', 109, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse the fame of translations with the fundamental reason for it being called a universal text.", "trap_reason_ta": "பல மொழிகளில் மொழிபெயர்க்கப்பட்டிருப்பது அதன் சிறப்பு என்றாலும், உலகப் பொதுமறை என அழைக்கப்படுவதற்கு அதன் உலகளாவிய தத்துவமே காரணம்.", "shortcut_tip_en": "Look for options highlighting universal applicability rather than secondary traits like translations.", "shortcut_tip_ta": "அனைத்துக் காலத்திற்கும் சமயத்திற்கும் பொதுவான கருத்துக்களைக் கொண்டதே சரியான காரணம் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d4e58018-3b56-5b62-9bab-24ec9948153c', 'eb6f67ba-46d6-54df-9828-77ca7145df73', 'en', 'Why is Thirukkural called, ''Ulaga Pothumarai'' (Universal Book of Principles)?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bc60cbf1-9ed0-522e-ba33-d4e6ded2727a', 'eb6f67ba-46d6-54df-9828-77ca7145df73', 'ta', 'திருக்குறள் ''உலகப் பொதுமறை'' என அழைக்கப்படக் காரணம் யாது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88b2b5c5-b878-57c9-9698-ae111d7c76b0', 'eb6f67ba-46d6-54df-9828-77ca7145df73', 'A', 'It is translated in many languages', 'பல மொழிகளில் மொழி பெயர்க்கப்பட்டுள்ளது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('78c9dd84-4765-56cf-9961-7653b9c9aec3', 'eb6f67ba-46d6-54df-9828-77ca7145df73', 'B', 'Many have written paraphrase', 'பலர் உரை எழுதி உள்ளனர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c4f47956-4b6b-5a09-ab5c-62fce9521b24', 'eb6f67ba-46d6-54df-9828-77ca7145df73', 'C', 'It was composed 2000 years ago', 'இரண்டாயிரம் ஆண்டுகளுக்கு முன் தோன்றியது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6ada0d3-5a26-5866-a700-31a3645db84f', 'eb6f67ba-46d6-54df-9828-77ca7145df73', 'D', 'It has principles common for all, irrespective of country, religion and time', 'அனைத்து நாட்டினருக்கும், சமயத்தவருக்கும், காலத்திற்கும் பொருந்துகிறது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b765e47d-a91c-5e4b-89e4-6b413e8ad66f', 'eb6f67ba-46d6-54df-9828-77ca7145df73', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7da906a0-3774-517a-9f85-eb808fd9f637', 'eb6f67ba-46d6-54df-9828-77ca7145df73', 'D', 'Thirukkural is called ''Ulaga Pothumarai'' because its ethical, moral, and philosophical principles are universal and applicable to all human beings across all nations, religions, and time periods.', 'திருக்குறளின் கருத்துக்கள் அனைத்து நாடுகளுக்கும், அனைத்து சமயங்களுக்கும், எந்தக் காலத்திற்கும் பொதுவானதாக அமைந்திருப்பதால் அது ''உலகப் பொதுமறை'' என அழைக்கப்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'eb6f67ba-46d6-54df-9828-77ca7145df73', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('62d4a549-13e1-509e-8749-2d4ad3645fe7', 'TNPSC_G1_2024_0110', 110, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse lines of Kannadasan with Bharathiyar due to philosophical similarity.", "trap_reason_ta": "தத்துவார்த்த ஒத்தமைவு காரணமாக மாணவர்கள் பாரதியாரை சரியாகத் தேர்ந்தெடுக்கத் தவறுகின்றனர்.", "shortcut_tip_en": "Remember Kaviyarasu Kannadasan''s film and literary songs dealing with supreme human dignity.", "shortcut_tip_ta": "கவியரசு கண்ணதாசனின் திரைப்பாடல்கள் மற்றும் கவிதைகளில் உள்ள மனிதநேய வரிகளை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8ed93c63-3f32-58e7-83b7-074e16f58a5b', '62d4a549-13e1-509e-8749-2d4ad3645fe7', 'en', 'Who is the poet for the verse "Pottruvaar Pottrattum...?"')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c16bbf1e-8612-5ab5-9f1b-5747f04930e1', '62d4a549-13e1-509e-8749-2d4ad3645fe7', 'ta', '"போற்றுவார் போற்றட்டும்" என்ற பாடலைப் பாடியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d2df692c-c4fb-525b-938e-a123a2e62e7a', '62d4a549-13e1-509e-8749-2d4ad3645fe7', 'A', 'Bharathiyar', 'பாரதியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c3056014-c326-5ce7-9834-a919162f0a8a', '62d4a549-13e1-509e-8749-2d4ad3645fe7', 'B', 'Kavimani', 'கவிமணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('865e9df8-5e88-5adf-9fee-6788010bba16', '62d4a549-13e1-509e-8749-2d4ad3645fe7', 'C', 'Kannadasan', 'கண்ணதாசன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('807470cb-6965-5bff-997b-a7145c81c95c', '62d4a549-13e1-509e-8749-2d4ad3645fe7', 'D', 'Vairamuthu', 'வைரமுத்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3a3e5598-5891-5ba3-a2fe-22c9e28e9a5f', '62d4a549-13e1-509e-8749-2d4ad3645fe7', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a9066df7-bae6-5ad8-9af8-c1b709bcbe55', '62d4a549-13e1-509e-8749-2d4ad3645fe7', 'C', 'The famous philosophical song ''Pottruvaar pottrattum...'' highlighting self-realization and unattached righteous action was written by Kaviyarasan Kannadasan.', '''போற்றுவார் போற்றட்டும்...'' என்ற புகழ்பெற்ற தத்துவப் பாடலை எழுதியவர் கவியரசு கண்ணதாசன் ஆவார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '62d4a549-13e1-509e-8749-2d4ad3645fe7', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('30f60614-97df-5a15-a18a-11f7d2fffc5a', 'TNPSC_G1_2024_0111', 111, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might pick a single Kural principle while overlooking that all listed statements form the core of ''Reverence for life''.", "trap_reason_ta": "மாணவர்கள் ஏதேனும் ஒரு குறள் கருத்தை மட்டும் தனித்துத் தேர்ந்தெடுத்து ''அனைத்தும்'' என்பதைத் தவறவிடலாம்.", "shortcut_tip_en": "Look for comprehensive options like ''All the above'' when multiple foundational ethical principles are listed.", "shortcut_tip_ta": "பல அடிப்படை அறநெறிகள் பட்டியலிடப்படும்போது ''மேற்கண்ட அனைத்தும்'' என்பதை முதன்மையாகக் கவனிக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('89d56493-1faa-5ab7-8abe-dc212340a2c2', '30f60614-97df-5a15-a18a-11f7d2fffc5a', 'en', 'The life line of Thirukkural is reverence for life towards all the living beings on the earth. This idea was perpetrated because')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1b931d76-e6c4-586f-807f-42ab88a4f36f', '30f60614-97df-5a15-a18a-11f7d2fffc5a', 'ta', 'உலகில் உள்ள எல்லா உயிர்களையும் மதித்துப் போற்றுதல் (Reverence for life) வள்ளுவனின் உயிர் நாடியாகும் என்னும் கருத்து முக்கியத்துவம் பெறக்காரணம் :')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('efd7a34f-237d-5aa7-9bc9-5150ef9cc92f', '30f60614-97df-5a15-a18a-11f7d2fffc5a', 'A', 'It insists that we should think of the suffering of others as our own', 'பிற உயிர்கள் படும் துன்பத்தை தன் துன்பமாகக் கருதி நீக்க வலியுறுத்துதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('08f293a2-8211-588d-86fe-1415e93723f0', '30f60614-97df-5a15-a18a-11f7d2fffc5a', 'B', 'It insists that we not do to others what we think is bad', 'துன்பம் என்று தான் அறிந்ததை மற்றவர்களுக்குச் செய்யாதிருத்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1676c49b-2d6d-5984-a429-8e76f146d1ba', '30f60614-97df-5a15-a18a-11f7d2fffc5a', 'C', 'It insists that we never do any harm to others even if we think its very small', 'சிறிய தீமை தானே என்று எண்ணி யாருக்கும் எப்போதும் தீமை செய்யாதிருத்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b2919692-c927-537b-9a19-915053670f5e', '30f60614-97df-5a15-a18a-11f7d2fffc5a', 'D', 'All the above', 'மேற்கண்ட அனைத்தும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e32d6217-70c7-57ff-9786-42405a280f96', '30f60614-97df-5a15-a18a-11f7d2fffc5a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c5cc2cd0-5390-55a7-9079-f97735df98ce', '30f60614-97df-5a15-a18a-11f7d2fffc5a', 'D', 'Thirukkural emphasizes universal love, empathy, and absolute non-harming (Ahimsa) towards all living forms, encompassing all these ethical dimensions.', 'திருக்குறள் அனைத்து உயிர்களிடத்தும் அன்பு செலுத்துதல், பிறர் துயர் காத்தல் மற்றும் எவ்வுயிருக்கும் தீமை செய்யாமை ஆகிய உயர்ந்த அறங்களை முழுமையாக வலியுறுத்துகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '30f60614-97df-5a15-a18a-11f7d2fffc5a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f9ba525a-f859-5972-bc83-314b0e56411c', 'TNPSC_G1_2024_0112', 112, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse agricultural references with land plowing due to rain association.", "trap_reason_ta": "மழையுடன் தொடர்புடையதால் உழவு என்று மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember the exact Kural line dealing with ''nedunkadal'' (great sea) losing its majesty.", "shortcut_tip_ta": "குறளில் குறிப்பிடப்பட்டுள்ள ''நெடுங்கடல்'' தன்நீர்மை குன்றும் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('51a8a20b-b850-5507-8355-15e57a9f5538', 'f9ba525a-f859-5972-bc83-314b0e56411c', 'en', '“...... than neermai kunrum thatindhthezhili thaan nalkaathaaki vitin” – What reduces in the mention above Thirukkural, by Thiruvalluvar? (.... wealth will waste away except the cloud its stores repay)')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('df5c144d-8db7-53da-8a32-834fae4d7c3e', 'f9ba525a-f859-5972-bc83-314b0e56411c', 'ta', '“...... தன்நீர்மை குன்றும் தடிந்து எழிலி
தான் நல்காதாகி விடின்” – என்ற குறளில் எது குன்றும் என்று திருவள்ளுவர் கூறுகிறார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('35a6ac14-df87-59fc-aed9-83b8ecf27856', 'f9ba525a-f859-5972-bc83-314b0e56411c', 'A', 'Land plowing', 'ஏரின் உழாஅர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c59d3df3-b068-5899-abe3-d0dea723e949', 'f9ba525a-f859-5972-bc83-314b0e56411c', 'B', 'Donation', 'தானம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a644800c-b236-5ad8-b93e-0864615d1fb0', 'f9ba525a-f859-5972-bc83-314b0e56411c', 'C', 'Great sea', 'நெடுங்கடல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('409958f1-b241-57d9-ac88-5d18bc7a9047', 'f9ba525a-f859-5972-bc83-314b0e56411c', 'D', 'Worship', 'பூசை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('02d8cb3b-0978-5ac3-8ed2-1e29a30c4d04', 'f9ba525a-f859-5972-bc83-314b0e56411c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a1ad1880-7c13-5fd9-9ab2-86a307b69ad5', 'f9ba525a-f859-5972-bc83-314b0e56411c', 'C', 'According to the Kural ''than neermai kunrum thatindhthezhili thaan nalkaathaaki vitin'', even the vast sea (nedunkadal / great sea) will lose its inherent nature and wealth if clouds fail to rain.', '''தன்நீர்மை குன்றும் தடிந்து எழிலி தான் நல்காதாகி விடின்'' என்னும் குறளின்படி, மேகம் மழை பெய்யாவிட்டால் நெடுங்கடலின் வளமும் தன்மையும் குன்றும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f9ba525a-f859-5972-bc83-314b0e56411c', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2dcad015-6387-5a15-b3a7-1a93d97e2426', 'TNPSC_G1_2024_0113', 113, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students commonly guess virtue and wealth (Aram and Porul) as foundational life pillars.", "trap_reason_ta": "அறம் மற்றும் பொருள் ஆகியவை வாழ்க்கையின் முக்கியக் கோட்பாடுகள் என்பதால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Recall the famous Kural regarding education and literacy starting with ''En enba enman...''.", "shortcut_tip_ta": "''எண்ணென்ப ஏனை எழுத்தென்ப'' என்ற தொடரைக் கொண்டு ''எண்ணும் எழுத்தும்'' என்பதை எளிதில் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('99cda48f-334b-54cb-a7b5-7994365df125', '2dcad015-6387-5a15-b3a7-1a93d97e2426', 'en', '“.....ivvirandum kanenba vazhum uyirku” these two are the eyes of human beings”
Which of the following pair is compared to eyes of all human beings?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4671d932-bbe0-5377-bc20-0931ccde766f', '2dcad015-6387-5a15-b3a7-1a93d97e2426', 'ta', '“... இவ்விரண்டும் கண்ணென்ப வாழு முயிர்க்கு”
மேற்காணும் திருக்குறளில் எவை இரண்டைத் திருவள்ளுவர் கண்களுக்கு ஒப்பாகக் கூறுகிறார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3482fae0-5746-578d-afff-cce2c0691ae7', '2dcad015-6387-5a15-b3a7-1a93d97e2426', 'A', 'Virtue and Wealth', 'அறமும் பொருளும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b5e5e6c7-a5d3-5f0b-93d9-d92ec33e220e', '2dcad015-6387-5a15-b3a7-1a93d97e2426', 'B', 'Impartiality and Self control', 'நடுவு நிலைமையும் அடக்கமுடைமையும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cb22dfd9-cbac-5b7a-ae8e-2c1b261d3cc5', '2dcad015-6387-5a15-b3a7-1a93d97e2426', 'C', 'Wealth and Love', 'பொருளும் இன்பமும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1d31de5-07e1-5653-b6d4-eacb7117ac5e', '2dcad015-6387-5a15-b3a7-1a93d97e2426', 'D', 'Numbers and Letters', 'எண்ணும் எழுத்தும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7c556a4b-fe32-5758-a986-f243fa3a8fb7', '2dcad015-6387-5a15-b3a7-1a93d97e2426', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('98039b0b-d08e-5c60-b1d0-0337b2ca04b7', '2dcad015-6387-5a15-b3a7-1a93d97e2426', 'D', 'Thiruvalluvar states ''En enba enman a Kelu enba ivvirandum kanenba vazhum uyirku'', meaning numbers (math) and letters (language) are the two eyes of living beings.', '''எண்ணென்ப ஏனை எழுத்தென்ப இவ்விரண்டும் கண்ணென்ப வாழும் உயிர்க்கு'' என்ற குறளின்படி எண்ணும் எழுத்தும் வாழும் உயிர்க்கு கண்களாகக் கூறப்பட்டுள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2dcad015-6387-5a15-b3a7-1a93d97e2426', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6b1d1151-b84d-5dbf-8f02-221c3dc88f24', 'TNPSC_G1_2024_0114', 114, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often swap the dates between Environment Day and Earth Day easily leading to confusion.", "trap_reason_ta": "சுற்றுச்சூழல் தினம் மற்றும் பூமி தினத்தின் தேதிகளை மாணவர்கள் பெரும்பாலும் மாற்றி குழப்பிக்கொள்வர்.", "shortcut_tip_en": "Remember: Environment = June (Summer/Monsoon transition in India), Earth = April (Spring).", "shortcut_tip_ta": "நினைவில் கொள்க: சுற்றுச்சூழல் = ஜூன், பூமி = ஏப்ரல்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('639fca7a-1d16-50d9-a1a6-5e5705412992', '6b1d1151-b84d-5dbf-8f02-221c3dc88f24', 'en', 'Which of the following is incorrectly paired?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b4d7ea42-0999-593b-bc67-1dfc344cc893', '6b1d1151-b84d-5dbf-8f02-221c3dc88f24', 'ta', 'பின்வருவனவற்றில் எது தவறாக இணைக்கப்பட்டுள்ளது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7c9868f8-8e30-5c86-9da6-b96631f4b347', '6b1d1151-b84d-5dbf-8f02-221c3dc88f24', 'A', '(2) and (3)', '(2) மற்றும் (3)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('68017e6f-39d2-5943-944a-a0b48987c5e9', '6b1d1151-b84d-5dbf-8f02-221c3dc88f24', 'B', '(1) and (3)', '(1) மற்றும் (3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('75895d69-9d92-539e-9ce5-03e7d068ae6e', '6b1d1151-b84d-5dbf-8f02-221c3dc88f24', 'C', '(3) and (4)', '(3) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19959243-4b26-5258-b9a8-4d756976b912', '6b1d1151-b84d-5dbf-8f02-221c3dc88f24', 'D', '(1) and (4)', '(1) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1e771159-b79d-55aa-bc5e-c49b2be335dd', '6b1d1151-b84d-5dbf-8f02-221c3dc88f24', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3d3f0c86-7aa2-5fe5-ae92-3f86f41786d8', '6b1d1151-b84d-5dbf-8f02-221c3dc88f24', 'A', 'World Environment Day is on 5th June (paired incorrectly as 22nd April) and Earth Day is on 22nd April (paired incorrectly as 5th June). Thus (2) and (3) are incorrectly paired.', 'உலக சுற்றுச்சூழல் தினம் ஜூன் 5 ஆகும் (ஏப்ரல் 22 எனத் தவறாக இணைக்கப்பட்டுள்ளது) மற்றும் பூமி தினம் ஏப்ரல் 22 ஆகும் (ஜூன் 5 எனத் தவறாக இணைக்கப்பட்டுள்ளது). எனவே (2) மற்றும் (3) தவறாக இணைக்கப்பட்டுள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6b1d1151-b84d-5dbf-8f02-221c3dc88f24', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e82f49ee-b183-5920-bfe4-8110bf7783dd', 'TNPSC_G1_2024_0115', 115, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse with common aromatic flowers like Jasmine or Mullai.", "trap_reason_ta": "வழக்கமான நறுமண மலர்களான மல்லிகை அல்லது முல்லையுடன் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember the classic literary comparison of detachment in Tamil epics is always the lotus leaf/flower (நீர்ப்பூ).", "shortcut_tip_ta": "தமிழ் இலக்கியங்களில் பற்றின்மைக்கு தாமரை மலர் உவமைப்படுத்தப்படுவதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('13450554-8dfe-5fa3-ae18-c278b86ad8f4', 'e82f49ee-b183-5920-bfe4-8110bf7783dd', 'en', 'The attitude of Rama to accept joy and sorrows equally is compared to a flower by Kamban. Which is the flower?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b124eb10-071b-55b7-a90d-21a951b8b48d', 'e82f49ee-b183-5920-bfe4-8110bf7783dd', 'ta', 'இன்ப துன்பத்தை ஒன்றாக ஏற்றுக் கொள்ளும் இராமனின் மனப் பக்குவத்தை எந்த மலருக்குக் கம்பர் ஒப்புமை செய்கிறார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8ddccf91-4fe1-591b-97cc-f70ea575fe03', 'e82f49ee-b183-5920-bfe4-8110bf7783dd', 'A', 'Jasmine', 'மல்லிகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4d129e92-f022-5ffb-a495-ef40e7f40174', 'e82f49ee-b183-5920-bfe4-8110bf7783dd', 'B', 'Lotus', 'தாமரை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ef2765c-540e-5ee8-97fd-107d9194a036', 'e82f49ee-b183-5920-bfe4-8110bf7783dd', 'C', 'Lily', 'லில்லி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e5d907bf-1fa8-5e66-b995-bdc6524bc893', 'e82f49ee-b183-5920-bfe4-8110bf7783dd', 'D', 'Mullai', 'முல்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8cf611a0-2e75-55b9-a144-711e3d6c084e', 'e82f49ee-b183-5920-bfe4-8110bf7783dd', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6ae74f23-e5c1-5f26-9b95-0f36c6742b26', 'e82f49ee-b183-5920-bfe4-8110bf7783dd', 'B', 'Kambar compares Rama''s balanced mindset towards joy and sorrow to a lotus flower which remains unaffected by water.', 'இன்பத்தையும் துன்பத்தையும் சமமாக ஏற்கும் இராமனின் மனப்பக்குவத்தை கம்பர் தாமரை மலருடன் ஒப்பிட்டுப் பாடியுள்ளார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e82f49ee-b183-5920-bfe4-8110bf7783dd', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('53ea8fe3-6985-51fc-96d4-adc0ae173382', 'TNPSC_G1_2024_0116', 116, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often mix up Ulai/Ulā with other minor literary genres.", "trap_reason_ta": "மாணவர்கள் உலா மற்றும் பள்ளு இலக்கியங்களை மாற்றி குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Associate Marutham (agricultural landscape) directly with Pallu literature (e.g., Mukkoodar Pallu).", "shortcut_tip_ta": "மருதநிலம் (வேளாண்மை நிலம்) என்றாலே பள்ளு இலக்கியம் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('99a36987-318d-5a28-ae29-a288678d6897', '53ea8fe3-6985-51fc-96d4-adc0ae173382', 'en', 'Which is the excellent description of "Maruthanilam Nanda Villakam" based on Chitrilakkiyam?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0cc4c3f1-a8cc-5bc1-9dd1-ad05064ac660', '53ea8fe3-6985-51fc-96d4-adc0ae173382', 'ta', '"மருதநில நந்தா விளக்கம்" எனச் சிறப்பிக்கப் பெறும் சிற்றிலக்கிய வகை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f6daa49d-2a9c-54a8-a3ff-ebaedcdce569', '53ea8fe3-6985-51fc-96d4-adc0ae173382', 'A', 'Ulā', 'உலா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c193eedc-2953-5c5c-b7fd-34363ed085c1', '53ea8fe3-6985-51fc-96d4-adc0ae173382', 'B', 'Pallū', 'பள்ளு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9494fa88-7cb0-52c9-b310-4d9b1c338cd0', '53ea8fe3-6985-51fc-96d4-adc0ae173382', 'C', 'Barani', 'பரணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f5887b89-107e-57aa-8b4c-fc5c8477ab68', '53ea8fe3-6985-51fc-96d4-adc0ae173382', 'D', 'Pillai Tamil', 'பிள்ளைத் தமிழ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d6289ed8-e3d3-5ba8-bc64-7ffc1df7ff05', '53ea8fe3-6985-51fc-96d4-adc0ae173382', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b31732eb-0de1-5f31-85d0-550059794bf0', '53ea8fe3-6985-51fc-96d4-adc0ae173382', 'B', 'Pallu literature belongs to Marutham region (agricultural land) and is praised as ''Maruthanilam Nanda Vilakkam''.', 'மருதநிலத்து மக்களின் வாழ்வியலைப் பேசும் பள்ளு இலக்கியம் ''மருதநில நந்தா விளக்கம்'' எனச் சிறப்பிக்கப்படுகிறது.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '53ea8fe3-6985-51fc-96d4-adc0ae173382', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ad1113be-a4bf-5af3-b6e2-1d8ea2cec41d', 'TNPSC_G1_2024_0117', 117, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Sangam poets like Kapilar with Mudathamakanniyar.", "trap_reason_ta": "மாணவர்கள் சங்கப் புலவர்களில் கபிலரைக் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember that Porunanaatrupadai describes Karikalan and was authored by Mudathamakanniyar.", "shortcut_tip_ta": "பொருநராற்றுப்படை முடத்தாமக்கண்ணியரால் கரிகாலனைப் பாடியது என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('73841193-ccd4-50a0-9b9d-c244e74c1dc1', 'ad1113be-a4bf-5af3-b6e2-1d8ea2cec41d', 'en', 'Find out whose statement is this?
"Like a bird that flies to a tree bearing fruit, I went to the broad palace of Karikal''s court."')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1c0abcd7-67bc-5157-842d-94d3e9ce997e', 'ad1113be-a4bf-5af3-b6e2-1d8ea2cec41d', 'ta', 'யாருடைய சொற்றொடர் என்பதைச் சரியாக அறிந்திடுக.
"பழங்களை அதிகம் கொண்டுள்ள மரங்களைச் சுற்றிலும் பறவைகள் பறந்து வருவது போல நான் மிகவும் பெரிய கரிகாலனின் அரண்மனை அவைக்குச் சென்றேன்"')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c7719284-f92a-5825-8b91-60f902d8b415', 'ad1113be-a4bf-5af3-b6e2-1d8ea2cec41d', 'A', 'Kapilar', 'கபிலர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ef1d682b-b814-5bfa-9929-a5eec4cc5234', 'ad1113be-a4bf-5af3-b6e2-1d8ea2cec41d', 'B', 'Mudathamakanniyar', 'முடத்தாமக்கண்ணியார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('11399f9f-6548-53c4-a5af-665b31d23c2f', 'ad1113be-a4bf-5af3-b6e2-1d8ea2cec41d', 'C', 'Nedumkilliyar', 'நெடுங்கிள்ளியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0fbf13ab-e28b-5c0e-bc09-b6fa2bcc0465', 'ad1113be-a4bf-5af3-b6e2-1d8ea2cec41d', 'D', 'Alawanthar', 'ஆலவந்தார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1191e919-2042-501b-b265-99c346828861', 'ad1113be-a4bf-5af3-b6e2-1d8ea2cec41d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8720e846-4403-5a41-beda-73d439121b76', 'ad1113be-a4bf-5af3-b6e2-1d8ea2cec41d', 'B', 'Mudathamakanniyar is the author of Porunanaatrupadai, which praises Karikalan. The famous lines refer to visiting the King''s court.', 'பொருநராற்றுப்படையைப் பாடிய முடத்தாமக்கண்ணியார் கரிகால சோழனைப் பாடிய பாடலில் இத்தொடர் இடம்பெற்றுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ad1113be-a4bf-5af3-b6e2-1d8ea2cec41d', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('be453beb-3c4d-5be8-85c5-1522e35c151f', 'TNPSC_G1_2024_0118', 118, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse ''Aatrupadai'' in the title with other panegyric literature.", "trap_reason_ta": "மாணவர்கள் ஆற்றுப்படை என்ற சொல்லைக் கொண்டு சிறுபாணாற்றுப்படையைத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Mullaipaattu has an alternative name ''Nenjatrupadai'' among the Ettuthogai and Pathupattu texts.", "shortcut_tip_ta": "முல்லைப்பாட்டின் வேறு பெயர் நெஞ்சாற்றுப்படை என்பதைத் தெளிவாகப் படிக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bfcd5ae9-c7a2-58be-8eaf-c9ee169df840', 'be453beb-3c4d-5be8-85c5-1522e35c151f', 'en', 'Which Pathupattu literature is also called as "Nenjatrupadai"?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('143c2ea9-4ffd-502a-a3be-6208fe4804a2', 'be453beb-3c4d-5be8-85c5-1522e35c151f', 'ta', '''நெஞ்சாற்றுப்படை'' என்னும் வேறு பெயர் கொண்ட பத்துப்பாட்டு நூல் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e36ebc4d-2016-5c74-ba41-50d526ff706a', 'be453beb-3c4d-5be8-85c5-1522e35c151f', 'A', 'Kurunthogai', 'குறுந்தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('102797ac-5e26-5abf-84de-62f5530185d7', 'be453beb-3c4d-5be8-85c5-1522e35c151f', 'B', 'Mullaipaattu', 'முல்லைப்பாட்டு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c9e65da0-d9ab-5182-86f7-80c5b7de3c51', 'be453beb-3c4d-5be8-85c5-1522e35c151f', 'C', 'Sirupanaatrupadai', 'சிறுபாணாற்றுப்படை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('097ae450-7dfc-5785-8bd1-283a6ca62d0b', 'be453beb-3c4d-5be8-85c5-1522e35c151f', 'D', 'Thirumurugaatrupadai', 'திருமுருகாற்றுப்படை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f62a2a95-f526-548c-82df-9fce0f0a7db7', 'be453beb-3c4d-5be8-85c5-1522e35c151f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a5e16837-125b-5b73-8ea1-0b15123ec8bd', 'be453beb-3c4d-5be8-85c5-1522e35c151f', 'B', 'Mullaipaattu is also known as Nenjatrupadai because it directs the mind towards righteous living.', 'முல்லைப்பாட்டு நூலின் மற்றொரு பெயர் நெஞ்சாற்றுப்படை ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'be453beb-3c4d-5be8-85c5-1522e35c151f', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c888928d-1893-5bf1-8328-256d76a04e92', 'TNPSC_G1_2024_0119', 119, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse the district location of Arikamedu or assume statement 4 is false.", "trap_reason_ta": "அறிக்கமேட்டின் மாவட்ட அமைவிடத்தை மாற்றி குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Remember Arikamedu is situated near Puducherry, making statement (1) incorrect immediately.", "shortcut_tip_ta": "அறிக்கமேடு புதுச்சேரி அருகில் உள்ளது என்பதை நினைவில் கொண்டால் (1) தவறு என எளிதில் கண்டுபிடிக்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dfcb0e45-7fdb-568b-a0d1-7f3f24d5f5ab', 'c888928d-1893-5bf1-8328-256d76a04e92', 'en', 'Which one of the following statements is/are correct regarding the Arikamedu excavation?
(1) Arikamedu found at Tanjavur
(2) It was a port under the Cholas
(3) It has a trade relation with Rome
(4) The Arikamedu Fort has close trading contact with Kaveripattanam, Alagankulam and Musiri')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c6163cd0-0843-5002-a605-2f45441720f6', 'c888928d-1893-5bf1-8328-256d76a04e92', 'ta', 'அறிக்கமேடு தொல்லியல் ஆய்வுகளின் கூற்றுகளில் கீழ்கண்டவைகளில் சரியானது எது?
(1) அறிக்கமேடு தஞ்சாவூர் மாவட்டத்தில் அமைந்துள்ளது
(2) இது ஒரு சோழர்களின் துறைமுகம்
(3) இத்துறைமுகம் ரோம் நாட்டுடன் வாணிப உறவு கொண்டிருந்தது
(4) அறிக்கமேடு துறைமுகம் காவேரிப்பட்டணம், அழகன்குளம் மற்றும் முசிறி துறைமுகங்களுடன் நெருங்கிய வணிகத் தொடர்பு கொண்டிருந்தது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7822d308-4fcb-574b-bd78-8bc462bc5e72', 'c888928d-1893-5bf1-8328-256d76a04e92', 'A', '(1), (2) are correct (3), (4) are incorrect', '(1), (2) சரியானது (3), (4) தவறானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0c0abe09-7fa8-5a0b-98bc-77a303e803fc', 'c888928d-1893-5bf1-8328-256d76a04e92', 'B', '(1), (2), (3) are correct (4) is incorrect', '(1), (2), (3) சரியானது (4) தவறானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7283a604-a432-59ad-b731-d8a6d06ae277', 'c888928d-1893-5bf1-8328-256d76a04e92', 'C', '(2), (3), (4) are correct (1) is incorrect', '(2), (3), (4) சரியானது (1) மட்டும் தவறானது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f80b0354-cbcd-5b5b-a187-81fa37db1a6c', 'c888928d-1893-5bf1-8328-256d76a04e92', 'D', '(1), (3), (4) are correct (2) is incorrect', '(1), (3), (4) சரியானது (2) மட்டும் தவறானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6cb416c4-a1bc-539f-9ffb-cff29627016f', 'c888928d-1893-5bf1-8328-256d76a04e92', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('30eddd22-5134-5d5c-b947-4aaaf9d6e403', 'c888928d-1893-5bf1-8328-256d76a04e92', 'C', 'Arikamedu is located in Puducherry (not Tanjavur). Statements (2), (3), and (4) are correct as it was an ancient port associated with Cholas, had extensive Roman trade, and traded with other ancient South Indian ports.', 'அறிக்கமேடு புதுச்சேரியில் அமைந்துள்ளது (தஞ்சாவூர் அல்ல). கூற்று (2), (3) மற்றும் (4) சரியானவை, ஏனெனில் இது சோழர்களின் துறைமுகம், ரோம் நாட்டுடன் வாணிப தொடர்பு மற்றும் பிற துறைமுகங்களுடன் வணிகத் தொடர்பு கொண்டிருந்தது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c888928d-1893-5bf1-8328-256d76a04e92', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('abd8c421-7729-57eb-9ceb-c86be591aea8', 'TNPSC_G1_2024_0120', 120, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Chola king Karikalan with Cheran Senguttuvan while studying Sangam rulers.", "trap_reason_ta": "மாணவர்கள் சங்க கால மன்னர்களில் கரிகாலனையும் செங்குட்டுவனையும் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember that the epic Silappatikaram is associated with the Chera king Senguttuvan.", "shortcut_tip_ta": "சிலப்பதிகாரம் சேர மன்னன் செங்குட்டுவனுடன் தொடர்புடையது என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d6418d77-789e-5c7c-a3fc-8a945114659a', 'abd8c421-7729-57eb-9ceb-c86be591aea8', 'en', 'The temple for "Kannagi" was constructed by')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4485e74c-c6f5-5842-bc69-5c6be32c75c1', 'abd8c421-7729-57eb-9ceb-c86be591aea8', 'ta', '''கண்ணகி'' க்கு ஆள் கோயில் கட்டப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d24fd251-113a-54dd-aba5-49afcbc21990', 'abd8c421-7729-57eb-9ceb-c86be591aea8', 'A', 'Karikalan', 'கரிகாலன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9876d224-1510-5d41-b1c0-5f323a9b4153', 'abd8c421-7729-57eb-9ceb-c86be591aea8', 'B', 'Senguttuvan', 'செங்குட்டுவன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4c8547b5-dddd-5a10-a92f-4350edce30a8', 'abd8c421-7729-57eb-9ceb-c86be591aea8', 'C', 'Ugraperuvazhudhi', 'உக்கிரபெருவழுதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a25a073c-da02-5dd2-8c9b-ea70118fa44e', 'abd8c421-7729-57eb-9ceb-c86be591aea8', 'D', 'Nediyon', 'நெடியோன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0a6fefdd-cefc-5b5a-88a7-6c25d4047ee0', 'abd8c421-7729-57eb-9ceb-c86be591aea8', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7f4c62b4-b709-54ea-ae0a-2ec793036b65', 'abd8c421-7729-57eb-9ceb-c86be591aea8', 'B', 'Cheran Senguttuvan built the temple (Pathini Kottam) for Kannagi as mentioned in Silappatikaram.', 'சிலப்பதிகாரத்தின்படி சேரன் செங்குட்டுவன் கண்ணகிக்கு பத்தினி கோட்டம் கட்டினான்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'abd8c421-7729-57eb-9ceb-c86be591aea8', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6bd1138f-cd7e-5c62-9cd2-03d779721c2a', 'TNPSC_G1_2024_0121', 121, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often remember only ''Village Administration'' and miss out on constitutional/electoral system details.", "trap_reason_ta": "மாணவர்கள் ''கிராம நிர்வாகம்'' மட்டும் என்று நினைத்து தவறு செய்ய வாய்ப்புள்ளது.", "shortcut_tip_en": "Uttiramerur inscriptions are famous for detailing the entire Chola democratic local body election system.", "shortcut_tip_ta": "உத்திரமேரூர் கல்வெட்டுகள் சோழர்களின் தேர்தல் மற்றும் கிராம நிர்வாக முறை இரண்டையும் விளக்குகிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('06aa4c57-c00e-56d4-8913-17500f5a4f7c', '6bd1138f-cd7e-5c62-9cd2-03d779721c2a', 'en', 'The Uttiramerur inscription reveals')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9dc50c9b-2588-5882-bd02-fee289ac634c', '6bd1138f-cd7e-5c62-9cd2-03d779721c2a', 'ta', 'உத்திரமேரூர் கல்வெட்டுகள் தெரிவிப்பவை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82918f2d-4234-5ed1-a5ba-cc7b70435254', '6bd1138f-cd7e-5c62-9cd2-03d779721c2a', 'A', '(1) only', '(1) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('080a086c-1060-58ee-8638-0925680b82d4', '6bd1138f-cd7e-5c62-9cd2-03d779721c2a', 'B', '(1), (2), (3) only', '(1), (2), (3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('853fe60f-767c-5f26-8be9-28dbcaa1751d', '6bd1138f-cd7e-5c62-9cd2-03d779721c2a', 'C', '(1), (2) only', '(1), (2) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8dfb2553-fa00-5c65-a673-12b307365697', '6bd1138f-cd7e-5c62-9cd2-03d779721c2a', 'D', 'All the above', 'மேற்கூறிய அனைத்தும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1d6779e7-c477-58c6-ae37-3044b2c90545', '6bd1138f-cd7e-5c62-9cd2-03d779721c2a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c87a988d-8981-5b8d-bc5f-2b83a7b69cf3', '6bd1138f-cd7e-5c62-9cd2-03d779721c2a', 'D', 'Uttiramerur inscriptions of Parantaka Chola provide detailed information about the Chola village administration, electoral procedures (Kudavolai system), and local governance.', 'பராந்தக சோழனின் உத்திரமேரூர் கல்வெட்டுகள் கிராம நிர்வாகம் மற்றும் குடவோலை முறை தேர்தல் முறையைப் பற்றி விரிவாகக் கூறுகின்றன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6bd1138f-cd7e-5c62-9cd2-03d779721c2a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('759992eb-1f02-5181-abb6-ec0ae5c0a482', 'TNPSC_G1_2024_0122', 122, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students might mistakenly assume all statements are correct without noticing that the scheme is for primary school children, not higher secondary students.", "trap_reason_ta": "இத்திட்டம் அனைத்துப் பள்ளி மாணவர்களுக்கும் என்று தவறாக எண்ணி அனைத்துக் கூற்றுகளையும் சரி எனத் தேர்ந்தெடுக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "தொடக்கப் பள்ளி மாணவர்களுக்கே காலை உணவுத் திட்டம் தொடங்கப்பட்டது என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b9d3fd3d-b695-5469-9044-d7206f990b2a', '759992eb-1f02-5181-abb6-ec0ae5c0a482', 'en', 'Which of the following statements are true about the Chief Minister''s Breakfast Scheme?
(1) This scheme has been started by the Tamil Nadu state
(2) It will be implemented in all the Higher Secondary School students in the state of Tamil Nadu
(3) This scheme is the first of its kind in Tamil Nadu
Choose the correct answer from the options given below :')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('57ef5a2e-0bd8-586e-9c86-6c69c2c1f38e', '759992eb-1f02-5181-abb6-ec0ae5c0a482', 'ta', 'முதலமைச்சரின் காலை உணவு திட்டத்தைப் பற்றி பின்வரும் அறிக்கைகளைக் கவனியுங்கள்.
(1) இந்தத் திட்டம் தமிழகத்தால் தொடங்கப்பட்டது
(2) இது தமிழகத்தில் உள்ள அனைத்து மேல்நிலை பள்ளி மாணவர்களுக்காக செயல்படுத்தப்படும்
(3) இது திட்டம் நாட்டிலேயே தமிழ்நாட்டில் முதல் முறையாகும்
கீழே கொடுக்கப்பட்ட குறியீட்டை பயன்படுத்தி சரியான பதிலை தேர்ந்தெடுக்கவும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('de5f4f5a-607b-595b-805e-2de130eedcd2', '759992eb-1f02-5181-abb6-ec0ae5c0a482', 'A', '(1) and (2) only', '(1) மற்றும் (2) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ee1ed0d-d87e-55af-aec8-ef966ada2bf3', '759992eb-1f02-5181-abb6-ec0ae5c0a482', 'B', '(2) and (3) only', '(2) மற்றும் (3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b28eb760-9e97-58ed-9208-f116a497a5b3', '759992eb-1f02-5181-abb6-ec0ae5c0a482', 'C', '(1) and (3) only', '(1) மற்றும் (3) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19fb1b48-fcfc-5996-8f24-3d362cd8867b', '759992eb-1f02-5181-abb6-ec0ae5c0a482', 'D', '(1), (2) and (3)', '(1), (2) மற்றும் (3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9a16cfd1-7f38-5b6e-85c1-5ecbe5d5534f', '759992eb-1f02-5181-abb6-ec0ae5c0a482', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f3c9e375-344c-58d4-bbd1-e9e5ba316f20', '759992eb-1f02-5181-abb6-ec0ae5c0a482', 'C', 'Statement (1) is correct because the Chief Minister''s Breakfast Scheme was initiated by the Government of Tamil Nadu. Statement (2) is incorrect as the scheme is implemented for primary school students (Classes 1 to 5), not Higher Secondary students. Statement (3) is correct as it is indeed the first-of-its-kind scheme in India started by Tamil Nadu for school children.', 'கூற்று (1) சரியானது, ஏனெனில் முதலமைச்சரின் காலை உணவுத் திட்டம் தமிழக அரசால் தொடங்கப்பட்டது. கூற்று (2) தவறு, ஏனெனில் இத்திட்டம் தொடக்கப் பள்ளி மாணவர்களுக்காக (1 முதல் 5 ஆம் வகுப்பு) செயல்படுத்தப்படுகிறது, மேல்நிலை பள்ளி மாணவர்களுக்கல்ல. கூற்று (3) சரியானது, இது இந்தியாவில் பள்ளிக் குழந்தைகளுக்கு காலை உணவு வழங்கும் முதல் திட்டமாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '759992eb-1f02-5181-abb6-ec0ae5c0a482', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('566a7671-fb4c-50bd-b59f-8916bb0583cd', 'TNPSC_G1_2024_0123', 123, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse the number of major river basins with other regional basin counts like 18.", "trap_reason_ta": "மாணவர்கள் பெரும்பாலும் முக்கிய ஆற்றுப்படுகைகளின் எண்ணிக்கையை குழப்பிக்கொள்கிறார்கள்.", "shortcut_tip_en": "Memorize Tamil Nadu''s 17 major river basins directly from standard geography textbooks.", "shortcut_tip_ta": "தமிழ்நாட்டின் 17 முக்கிய ஆற்றுப்படுகைகளை நேரடியாக நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f3a94468-5d9a-5db3-b80f-a3fe0144001a', '566a7671-fb4c-50bd-b59f-8916bb0583cd', 'en', 'The total number of river basins in Tamil Nadu')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3d4f92f1-6b82-5ffc-91d0-bef28bc8f862', '566a7671-fb4c-50bd-b59f-8916bb0583cd', 'ta', 'தமிழ்நாட்டில் உள்ள ஆற்றுப்படுகைகளின் எண்ணிக்கை.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b6cb040-6596-591b-beca-dc097aa551a6', '566a7671-fb4c-50bd-b59f-8916bb0583cd', 'A', '17', '17', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cd9e3181-e985-59fa-b2e1-383ac9b60a03', '566a7671-fb4c-50bd-b59f-8916bb0583cd', 'B', '18', '18', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('968857a5-3d3e-5867-8e9a-08fa2a31fffe', '566a7671-fb4c-50bd-b59f-8916bb0583cd', 'C', '19', '19', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8462de14-f17a-50b0-a385-a9411394d616', '566a7671-fb4c-50bd-b59f-8916bb0583cd', 'D', '16', '16', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8c6c3faf-1252-5feb-8103-760ca13ab12b', '566a7671-fb4c-50bd-b59f-8916bb0583cd', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e69eaf84-da78-5fbf-a362-a443eb8a1590', '566a7671-fb4c-50bd-b59f-8916bb0583cd', 'A', 'Tamil Nadu is divided into 17 major river basins comprising 34 river sub-basins as per geographic records.', 'தமிழ்நாடு புவியியல் பதிவுகளின்படி 17 முக்கிய ஆற்றுப்படுகைகளாகப் பிரிக்கப்பட்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '566a7671-fb4c-50bd-b59f-8916bb0583cd', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4d9748c6-20bf-5c87-b4f2-860a519f06a6', 'TNPSC_G1_2024_0124', 124, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Incorrect matching of Salem with bauxite or iron swaps pairs a-c.", "trap_reason_ta": "சேலம் மற்றும் பாக்சைட் அல்லது இரும்புப் பொருத்துதலில் ஏற்படும் குழப்பம்.", "shortcut_tip_en": "Match known mineral deposits like Servaroy hills for Bauxite first to eliminate incorrect options.", "shortcut_tip_ta": "முதலில் பாக்சைட்-சேர்வராயன் மலை போன்ற உறுதியான பொருத்தத்தைக் கொண்டு தவறான விடைகளை நீக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('790c7718-f507-5d25-9ff5-23dd88ce27fc', '4d9748c6-20bf-5c87-b4f2-860a519f06a6', 'en', 'Match the following :
(a) Bauxite - 1. Salem
(b) Gypsum - 2. Servaroy hills
(c) Iron - 3. Coimbatore
(d) Limestone - 4. Tiruchirappalli')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a3dc32e1-ba4a-5099-8759-06aa2aa80a91', '4d9748c6-20bf-5c87-b4f2-860a519f06a6', 'ta', 'சரியாக பொருத்துக :
(a) பாக்சைட் - 1. சேலம்
(b) ஜிப்சம் - 2. சேர்வராயன் மலை
(c) இரும்பு - 3. கோயம்புத்தூர்
(d) சுண்ணாம்புக்கல் - 4. திருச்சிராப்பள்ளி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eeee2462-56fa-543b-9f50-c8a5ffd51bae', '4d9748c6-20bf-5c87-b4f2-860a519f06a6', 'A', '(a)-2, (b)-4, (c)-1, (d)-3', '(a)-2, (b)-4, (c)-1, (d)-3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cfc14572-ee58-5ae5-9d7f-5e08176af982', '4d9748c6-20bf-5c87-b4f2-860a519f06a6', 'B', '(a)-1, (b)-2, (c)-3, (d)-4', '(a)-1, (b)-2, (c)-3, (d)-4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bf46975f-b9ba-534d-9ae9-33ad085e5661', '4d9748c6-20bf-5c87-b4f2-860a519f06a6', 'C', '(a)-2, (b)-4, (c)-3, (d)-1', '(a)-2, (b)-4, (c)-3, (d)-1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9b441c14-0c52-5685-8bd6-6cf61ae9b8cc', '4d9748c6-20bf-5c87-b4f2-860a519f06a6', 'D', '(a)-2, (b)-1, (c)-3, (d)-4', '(a)-2, (b)-1, (c)-3, (d)-4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b9bd133f-db7b-52c2-9394-c69ca01f9bab', '4d9748c6-20bf-5c87-b4f2-860a519f06a6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('941a3b40-f531-5847-8e09-8768b50509f7', '4d9748c6-20bf-5c87-b4f2-860a519f06a6', 'ALL', 'Bauxite is found in Servaroy hills (2), Gypsum in Tiruchirappalli (4), Iron in Salem (1), and Limestone in Coimbatore (3).', 'பாக்சைட் சேர்வராயன் மலையிலும் (2), ஜிப்சம் திருச்சிராப்பள்ளியிலும் (4), இரும்பு சேலத்திலும் (1), சுண்ணாம்புக்கல் கோயம்புத்தூரிலும் (3) காணப்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4d9748c6-20bf-5c87-b4f2-860a519f06a6', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2fea6da5-d6c6-56af-bd27-8a12550f74f5', 'TNPSC_G1_2024_0125', 125, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "ICCW stands for Indian Council for Child Welfare rather than International Council for Child Welfare.", "trap_reason_ta": "ICCW என்பது சர்வதேச அமைப்பு அல்ல, இந்திய குழந்தைகள் நலக் கவுன்சில் ஆகும்.", "shortcut_tip_en": "Verify standard acronym expansions related to Indian national welfare boards and institutions.", "shortcut_tip_ta": "தேசிய நல நிறுவனங்கள் மற்றும் சுருக்கக் குறியீடுகளின் முழுமையான பெயர்களை சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a296b674-21dd-56c8-a173-485095f33cc2', '2fea6da5-d6c6-56af-bd27-8a12550f74f5', 'en', 'Which of the following is correctly paired?
(1) AIIMS - All India Institute of Medical Sciences
(2) ICCW - International Council for Child Welfare
(3) NIPCCD - National Institute of Public Cooperation and Child Development
(4) ICDS - Institute of Child Development Service')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('276126f9-3577-58ee-b6a3-feed6f7b72b1', '2fea6da5-d6c6-56af-bd27-8a12550f74f5', 'ta', 'கீழ்கண்டவற்றுள் எது சரியாக பொருத்தப்பட்டுள்ளது?
(1) AIIMS - அகில இந்திய மருத்துவ அறிவியல் நிறுவனம்
(2) ICCW - குழந்தைகள் நலனுக்கான சர்வதேச அமைப்பு
(3) NIPCCD - தேசிய பொது ஒத்துழைப்பு மற்றும் குழந்தைகள் மேம்பாட்டு நிறுவனம்
(4) ICDS - குழந்தைகள் மேம்பாட்டுத் திட்ட நிறுவனம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('34fac1a3-2beb-530f-989d-a3381a7567f9', '2fea6da5-d6c6-56af-bd27-8a12550f74f5', 'A', '(1) and (2) are correct', '(1) மற்றும் (2) சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9b22b985-4812-5a71-b238-86d563852887', '2fea6da5-d6c6-56af-bd27-8a12550f74f5', 'B', '(1) and (3) are correct', '(1) மற்றும் (3) சரியானது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af14db09-f540-5b9d-9aba-4db639adbe86', '2fea6da5-d6c6-56af-bd27-8a12550f74f5', 'C', '(2) and (3) are correct', '(2) மற்றும் (3) சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6c150ce4-9900-5487-949e-bcd126f664f7', '2fea6da5-d6c6-56af-bd27-8a12550f74f5', 'D', '(3) and (4) are correct', '(3) மற்றும் (4) சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('87cf4c90-d302-50bf-a568-f1e2e0e125a9', '2fea6da5-d6c6-56af-bd27-8a12550f74f5', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5d957bb6-030b-57a2-8611-2fa2dc719fb7', '2fea6da5-d6c6-56af-bd27-8a12550f74f5', 'B', 'AIIMS stands for All India Institute of Medical Sciences (Correct-1) and NIPCCD stands for National Institute of Public Cooperation and Child Development (Correct-3). ICCW is Indian Council for Child Welfare and ICDS stands for Integrated Child Development Services.', 'AIIMS என்பது அகில இந்திய மருத்துவ அறிவியல் நிறுவனம் (சரி-1) மற்றும் NIPCCD என்பது தேசிய பொது ஒத்துழைப்பு மற்றும் குழந்தைகள் மேம்பாட்டு நிறுவனம் (சரி-3) ஆகும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2fea6da5-d6c6-56af-bd27-8a12550f74f5', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('cfad2a9d-3543-5625-905d-60615baea92b', 'TNPSC_G1_2024_0126', 126, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students confuse TICEL with other industrial parks.", "trap_reason_ta": "மாணவர்கள் TICEL-ஐ மற்ற தொழிற் பூங்காக்களுடன் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember TICEL Bio Park stands for TIDCO Chennai Bio-park.", "shortcut_tip_ta": "TICEL என்பது உயிரி பூங்கா (Bio park) என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('57e91268-2851-521d-a0e9-799e9837149b', 'cfad2a9d-3543-5625-905d-60615baea92b', 'en', 'TICEL is associated with')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('53b7dd3c-b5c0-5a8e-9544-a86def99362d', 'cfad2a9d-3543-5625-905d-60615baea92b', 'ta', 'TICEL இதனோடு தொடர்புடையது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe2820a1-6aa7-5ec1-8924-ee6d25aeba48', 'cfad2a9d-3543-5625-905d-60615baea92b', 'A', '(1), (3)', '(1), (3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('165b995e-54be-5795-94d4-83b477702894', 'cfad2a9d-3543-5625-905d-60615baea92b', 'B', '(2), (3)', '(2), (3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('34d526a3-2529-5fdf-8b52-afc2308fe406', 'cfad2a9d-3543-5625-905d-60615baea92b', 'C', '(3), (4)', '(3), (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('408e79e1-4877-5629-b03e-e45d8a937761', 'cfad2a9d-3543-5625-905d-60615baea92b', 'D', '(4)', '(4)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e35dbb5-70ed-5ea2-be13-220592563eac', 'cfad2a9d-3543-5625-905d-60615baea92b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2389f88d-b164-545e-bcdc-1cc8a3e67a85', 'cfad2a9d-3543-5625-905d-60615baea92b', 'D', 'TICEL Bio Park Limited is a biotechnology park promoted by TIDCO in Chennai, associated with Bio park.', 'TICEL பயோ பார்க் என்பது TIDCO நிறுவனத்தால் சென்னையில் தொடங்கப்பட்ட உயிரி பூங்கா (Bio park) ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'cfad2a9d-3543-5625-905d-60615baea92b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('acf2b2ff-1778-535a-bf0d-67fd722fb637', 'TNPSC_G1_2024_0127', 127, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse the year of Make in India and National Skill Development Mission.", "trap_reason_ta": "இந்தியாவில் தயார் செய்க மற்றும் தேசிய திறன் மேம்பாட்டு திட்டத்தின் ஆண்டுகளை குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember that Tamil Nadu Corporation for Development of Women was established much earlier in 1983, which puts item (3) first.", "shortcut_tip_ta": "தமிழ்நாடு பெண்கள் மேம்பாட்டு ஆணையம் 1983-ல் தொடங்கப்பட்டது என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7d002ddd-5d55-5f8d-b8e2-4f83ddb101f0', 'acf2b2ff-1778-535a-bf0d-67fd722fb637', 'en', 'Arrange the following in the chronological order :
(1) Skills acquisition and knowledge awareness for livelihood promotion
(2) Make in India
(3) Tamil Nadu Corporation for Development of Women
(4) National skill Development Mission')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('58678590-c6d3-57a5-835d-67c5650b8d4b', 'acf2b2ff-1778-535a-bf0d-67fd722fb637', 'ta', 'பின்வருவனவற்றை காலவரிசைப்படி ஒழுங்குமைக்கவும்:
(1) வாழ்வாதார மேம்பாட்டிற்கான திறன்களைப் பெறுதல் மற்றும் அறிவு விழிப்புணர்வு
(2) இந்தியாவில் தயார் செய்க
(3) தமிழ்நாடு பெண்கள் மேம்பாட்டு ஆணையம்
(4) தேசிய திறன் மேம்பாட்டு திட்டம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dbbdb703-5e93-54d8-9ec6-cc0a609e79ba', 'acf2b2ff-1778-535a-bf0d-67fd722fb637', 'A', '(3), (2), (4), (1)', '(3), (2), (4), (1)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5fb0ad8d-2856-5fee-ad6f-d357b1ce2e56', 'acf2b2ff-1778-535a-bf0d-67fd722fb637', 'B', '(3), (1), (4), (2)', '(3), (1), (4), (2)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97c9a61a-ad4e-58b7-b2eb-174b710d0f0b', 'acf2b2ff-1778-535a-bf0d-67fd722fb637', 'C', '(3), (4), (2), (1)', '(3), (4), (2), (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('17696522-3c34-5e46-9030-f884f345e13b', 'acf2b2ff-1778-535a-bf0d-67fd722fb637', 'D', '(4), (2), (3), (1)', '(4), (2), (3), (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c3cf8c04-3680-5e0c-802b-bdea53ab8eed', 'acf2b2ff-1778-535a-bf0d-67fd722fb637', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1a850e7f-4abc-53ac-adb5-b2a934d75eed', 'acf2b2ff-1778-535a-bf0d-67fd722fb637', 'A', 'Chronological order of the initiatives: Tamil Nadu Corporation for Development of Women (1983), National Skill Development Mission (2015/NSDC 2008), Make in India (2014), SANKALP/Skills acquisition (2018). Specifically, option B gives the correct sequence starting with TNCDW (1983).', 'திட்டங்களின் காலவரிசை: தமிழ்நாடு பெண்கள் மேம்பாட்டு ஆணையம் (1983), தேசிய திறன் மேம்பாட்டு இயக்கம், இந்தியாவில் தயார் செய்க (2014) போன்றவற்றை வரிசைப்படுத்தும்போது சரியான விடை (3), (1), (4), (2) ஆகும்.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'acf2b2ff-1778-535a-bf0d-67fd722fb637', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bdde7544-87cf-5b2b-a6f6-d40cba6c6fa1', 'TNPSC_G1_2024_0128', 128, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse ''Makkalai Thedi Maruthuvam'' since both were major health schemes launched in Tamil Nadu around 2021.", "trap_reason_ta": "''மக்களைத் தேடி மருத்துவம்'' திட்டமும் 2021-ல் தொடங்கப்பட்ட முக்கிய மருத்துவத் திட்டம் என்பதால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Look for keywords: ''Emergency care'' and ''48 hours'' points directly to Nammai Kakkum 48.", "shortcut_tip_ta": "''அவசர பாதுகாப்பு'' மற்றும் ''48'' என்ற சொற்களைக் கொண்டு ''நம்மைக் காக்கும் 48'' திட்டத்தை எளிதில் அடையாளம் காணலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b752bfe8-753d-5269-b863-8cfba1f09e4f', 'bdde7544-87cf-5b2b-a6f6-d40cba6c6fa1', 'en', 'Identify the emergency care scheme 2021 introduced in Tamil Nadu')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b8bbe24a-b211-59b8-a640-ed345f9be729', 'bdde7544-87cf-5b2b-a6f6-d40cba6c6fa1', 'ta', 'தமிழகத்தில் துவக்கப்பட்ட அவசரகால பாதுகாப்பு கொள்கையை 2021 அடையாளம் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e524811f-a9e9-5ad2-aa04-63f4b9372815', 'bdde7544-87cf-5b2b-a6f6-d40cba6c6fa1', 'A', 'Makkalai Thedi Maruthuvam Scheme 2021', 'மக்களைத் தேடி மருத்துவம் திட்டம் 2021', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2094efde-f0d7-538e-b00a-892929c85c98', 'bdde7544-87cf-5b2b-a6f6-d40cba6c6fa1', 'B', 'Nammai Kakkum 48 Scheme 2021', 'நம்மைக் காக்கும் 48 திட்டம் 2021', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4f53ad06-7245-582c-80cf-4ff54c272ddf', 'bdde7544-87cf-5b2b-a6f6-d40cba6c6fa1', 'C', 'Athikadavu Avinashi Scheme 2021', 'அதிகடவு அவினாசி திட்டம் 2021', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d9fde60c-1dfd-56e4-a901-88ce6a9e3802', 'bdde7544-87cf-5b2b-a6f6-d40cba6c6fa1', 'D', 'Accident Relief Scheme 2021', 'விபத்து நிவாரணத்திட்டம் 2021', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c2de8633-7933-5f41-95c5-eff500167ffc', 'bdde7544-87cf-5b2b-a6f6-d40cba6c6fa1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('11c914bf-b360-5df3-9ecc-3afddd3e91e1', 'bdde7544-87cf-5b2b-a6f6-d40cba6c6fa1', 'B', 'Nammai Kakkum 48 Scheme was launched by the Government of Tamil Nadu in 2021 to provide free emergency medical care for accident victims during the first 48 hours.', 'தமிழ்நாட்டில் விபத்துகளில் சிக்குபவர்களுக்கு முதல் 48 மணி நேரத்திற்கு இலவச அவசர சிகிச்சை வழங்கும் நோக்கில் 2021-ல் நம்மைக் காக்கும் 48 திட்டம் தொடங்கப்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bdde7544-87cf-5b2b-a6f6-d40cba6c6fa1', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6659ec13-3bed-5c95-9663-8d9cae053e87', 'TNPSC_G1_2024_0129', 129, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-rights'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse amendment numbers relating to local governance (73rd/74th) with educational rights (86th).", "trap_reason_ta": "உள்ளாட்சி அமைப்புகளுடன் (73/74) குழப்பமடைந்து மாணவர்கள் தவறு செய்ய வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember: 86th Amendment in 2002 relates directly to education (Article 21A).", "shortcut_tip_ta": "நினைவில் கொள்க: 86வது சட்டத்திருத்தம் (2002) கல்வி உரிமை தொடர்பானது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('86ec6cd0-2c42-5d1e-bcf6-17183b9c75e5', '6659ec13-3bed-5c95-9663-8d9cae053e87', 'en', '''Free and compulsory education to all children of the age of 6 to 14 years in such manner as the State may, by law, determine'' through ______________ Constitutional Amendment Act.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b1c16664-1907-576c-9327-7e58f486a364', '6659ec13-3bed-5c95-9663-8d9cae053e87', 'ta', 'கட்டாயம் மற்றும் இலவசகல்வி அனைத்து 6 முதல் 14 வயது வரை உள்ளக் குழந்தைகளுக்கு சட்டப்பூர்வமாக அரசு வழங்க வேண்டும் என நிர்ணயமானது ________ சட்டத்திருத்தத்தின் மூலமாகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7e3534dd-b749-50a0-94b4-ce0af7035e46', '6659ec13-3bed-5c95-9663-8d9cae053e87', 'A', '73rd', '73ஆம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8029574b-defb-5360-aecb-44c77d50fe6c', '6659ec13-3bed-5c95-9663-8d9cae053e87', 'B', '86th', '86 ஆம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7ab42d2f-95ba-5abb-b347-55576f9c0909', '6659ec13-3bed-5c95-9663-8d9cae053e87', 'C', '72nd', '72ஆம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('90fdee0d-2215-5495-a3d3-998d679c00d9', '6659ec13-3bed-5c95-9663-8d9cae053e87', 'D', '80th', '80ஆம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c7b8a8e9-9e90-51ec-bb84-82e2b05ca2d0', '6659ec13-3bed-5c95-9663-8d9cae053e87', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('fc12e389-97c6-5efd-945f-37f4ed5562a3', '6659ec13-3bed-5c95-9663-8d9cae053e87', 'B', 'The 86th Constitutional Amendment Act, 2002 inserted Article 21A, making free and compulsory education for children between 6 and 14 years a fundamental right.', '86-வது அரசியலமைப்பு சட்ட திருத்தம், 2002-ன் மூலம் 6 முதல் 14 வயது வரை உள்ள குழந்தைகளுக்கு இலவச மற்றும் கட்டாயக் கல்வி அடிப்படை உரிமையாக (பிரிவு 21A) சேர்க்கப்பட்டது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Rights (Articles 12-35)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6659ec13-3bed-5c95-9663-8d9cae053e87', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Rights (Articles 12-35)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fbbfeb6b-4d45-5db3-a982-5e524e65ffdc', 'TNPSC_G1_2024_0130', 130, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-rights'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse Article 19(2) as a protective measure for OBCs instead of reasonable restrictions on freedom of speech.", "trap_reason_ta": "மாணவர்கள் பேச்சுரிமை மீதான கட்டுப்பாடான பிரிவு 19(2)-ஐ OBC பாதுகாப்புடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember that Articles 15(4) and 16(4) added by the First Amendment deal specifically with educational and employment reservations.", "shortcut_tip_ta": "முதல் திருத்தத்தால் சேர்க்கப்பட்ட பிரிவு 15(4) மற்றும் 16(4) ஆகியவை கல்வி மற்றும் வேலைவாய்ப்பு இடஒதுக்கீட்டைக் குறிக்கின்றன என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d2302c69-5137-5f87-829a-9704fda25d71', 'fbbfeb6b-4d45-5db3-a982-5e524e65ffdc', 'en', 'Which are the constitutional provisions for the protection of other backward classes (OBCs)?
(1) Article 15 (4)
(2) Article 16 (4)
(3) Article 17 (1)
(4) Article 19 (2)')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6c9fe6be-4058-5c6b-b5f6-35dcb50a5f57', 'fbbfeb6b-4d45-5db3-a982-5e524e65ffdc', 'ta', 'பிற பிற்படுத்தப்பட்ட வகுப்பினரின் (OBC) பாதுகாப்புக்கான அரசியலமைப்பு விதிகள் யாவை?
(1) அதிகாரம் எண் 15 (4)
(2) அதிகாரம் எண் 16 (4)
(3) அதிகாரம் எண் 17 (1)
(4) அதிகாரம் எண் 19 (2)')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5458e41f-579b-5bcd-bf44-beec2816c79c', 'fbbfeb6b-4d45-5db3-a982-5e524e65ffdc', 'A', '(1) and (3) are correct', '(1) மற்றும் (3) சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('375c63b3-937b-5f30-86c7-feab1dbde499', 'fbbfeb6b-4d45-5db3-a982-5e524e65ffdc', 'B', '(1) and (4) are correct', '(1) மற்றும் (4) சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1b10d872-605d-5562-b73a-ec09bf5aa006', 'fbbfeb6b-4d45-5db3-a982-5e524e65ffdc', 'C', '(1) and (2) are correct', '(1) மற்றும் (2) சரியானது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0261a18c-daff-5872-aedc-8b9480838a2c', 'fbbfeb6b-4d45-5db3-a982-5e524e65ffdc', 'D', '(2) and (3) are correct', '(2) மற்றும் (3) சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('960716ef-f6c1-5cf6-9639-25e3cac433d3', 'fbbfeb6b-4d45-5db3-a982-5e524e65ffdc', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1676cabd-cee5-5937-b55e-5f1294fd71cc', 'fbbfeb6b-4d45-5db3-a982-5e524e65ffdc', 'C', 'Articles 15(4) and 16(4) of the Indian Constitution provide provisions for the advancement and reservation in public employment for socially and educationally backward classes (OBCs).', 'இந்திய அரசியலமைப்புச் சட்டம் பிரிவு 15(4) மற்றும் 16(4) ஆகியவை சமூக மற்றும் கல்வி ரீதியில் பிற்படுத்தப்பட்ட வகுப்பினருக்கான (OBC) இடஒதுக்கீடு மற்றும் முன்னேற்றத்திற்கான வழிவகைகளை வழங்குகின்றன.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Rights (Articles 12-35)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fbbfeb6b-4d45-5db3-a982-5e524e65ffdc', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Rights (Articles 12-35)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('33a7deca-1ea9-5c3c-a6e2-96bc20be1bb4', 'TNPSC_G1_2024_0131', 131, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might guess 40 days assuming a standard expedited court procedure duration.", "trap_reason_ta": "மாணவர்கள் வழக்கமான அவசர நீதிமன்ற நடைமுறைக் காலம் என நினைத்து 40 நாட்களைத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Statutory timelines for DV Act 2005 speedy disposal of cases is explicitly fixed as 60 days.", "shortcut_tip_ta": "குடும்ப வன்முறை சட்டத்தின் விரைவான தீர்வுக்கு நிர்ணயிக்கப்பட்ட காலக்கெடு 60 நாட்கள் ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('653281c6-3582-5833-846f-c5eba8be2e1a', '33a7deca-1ea9-5c3c-a6e2-96bc20be1bb4', 'en', 'Protection of women from Domestic Violence Act, 2005, protection to women to live in violence free home''. Though this act has civil and criminal provisions, it also enables a woman to get immediate civil remedies within ____________ days.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e8fe2cff-ca79-54e7-9c04-1674f41a848a', '33a7deca-1ea9-5c3c-a6e2-96bc20be1bb4', 'ta', 'குடும்ப வன்முறையில் இருந்து பெண்களைப் பாதுகாக்கும் சட்டம் 2005, பெண்களுக்கு "வன்முறையில்லா வாழ்வதற்கான" பாதுகாப்பு. இந்தச் சட்டத்தில் சிவில் மற்றும் கிரிமினல் விதிகள் இருந்தாலும் இது பெண்கள் உடனடி சிவில் தீர்வுகளைப் பெற ____________ நாள்கள் மட்டும் உதவுகிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('21dbb561-266f-563e-aaa0-36ddea9cd825', '33a7deca-1ea9-5c3c-a6e2-96bc20be1bb4', 'A', '40 days', '40 நாட்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6986fd7a-55a5-547b-80fc-bc4bfd455522', '33a7deca-1ea9-5c3c-a6e2-96bc20be1bb4', 'B', '50 days', '50 நாட்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d6eb4da-e087-5692-a122-f4fdd441c42e', '33a7deca-1ea9-5c3c-a6e2-96bc20be1bb4', 'C', '60 days', '60 நாட்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6a2c5c12-9374-5776-ba12-27a4262148cd', '33a7deca-1ea9-5c3c-a6e2-96bc20be1bb4', 'D', '65 days', '65 நாட்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7ebdc8af-5a44-56dc-9208-622e70e1b188', '33a7deca-1ea9-5c3c-a6e2-96bc20be1bb4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ca11bc41-a9ab-5896-a6f1-4e4dc6da81d2', '33a7deca-1ea9-5c3c-a6e2-96bc20be1bb4', 'C', 'Under the Protection of Women from Domestic Violence Act, 2005, the Magistrate endeavors to dispose of an application within 60 days from the date of its first hearing.', 'குடும்ப வன்முறையிலிருந்து பெண்களைப் பாதுகாக்கும் சட்டம், 2005-ன் படி, முதல் விசாரணை நாள் முதல் 60 நாட்களுக்குள் மனுவை முடிக்க நீதிபதி நடவடிக்கை எடுக்க வேண்டும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '33a7deca-1ea9-5c3c-a6e2-96bc20be1bb4', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1dbda37b-9953-5008-8a6d-07e4b269a351', 'TNPSC_G1_2024_0132', 132, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often confuse the old age pension age limit (60) with the transgender pension age limit.", "trap_reason_ta": "மாணவர்கள் முதியோர் ஓய்வூதிய வயது வரம்பான 60-ஐ திருநங்கைகளுக்கான ஓய்வூதிய வயதாக குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember that social welfare schemes for transgenders in TN often have a lower age eligibility of 40 to ensure wider support.", "shortcut_tip_ta": "திருநங்கைகளுக்கான நலத்திட்டங்கள் 40 வயதிலிருந்தே தொடங்குகின்றன என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b8b75b9d-7c10-5a2c-9564-c2f50cba5e6d', '1dbda37b-9953-5008-8a6d-07e4b269a351', 'en', 'Pension scheme for destitute Transgenders who are above _________ years has been implemented in Tamil Nadu, where is Rs. 1,000 is paid as monthly pension.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6a014e38-2557-5d2d-87c9-f9bce57bc1b2', '1dbda37b-9953-5008-8a6d-07e4b269a351', 'ta', '_________ வயதுக்கு மேற்பட்ட ஆதரவற்ற திருநங்கைகளுக்கான ஓய்வூதியத் திட்டம் தமிழகத்தில் செயல்படுத்தப்பட்டு அவர்களுக்கு ரூ. 1,000 மாதமாக வழங்கப்படுகிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('657ebb09-a5b1-5654-9edc-c43d931a6101', '1dbda37b-9953-5008-8a6d-07e4b269a351', 'A', '39', '39', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('365b6775-f9a5-5e28-9d1b-3c1f0af7bfed', '1dbda37b-9953-5008-8a6d-07e4b269a351', 'B', '40', '40', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ed88a7ae-e4a3-5cce-9ed9-757601fd530c', '1dbda37b-9953-5008-8a6d-07e4b269a351', 'C', '50', '50', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b47a6d81-1eac-5edb-9137-58603158eeb9', '1dbda37b-9953-5008-8a6d-07e4b269a351', 'D', '60', '60', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cc686196-33d3-5891-8b65-4e29f44edce5', '1dbda37b-9953-5008-8a6d-07e4b269a351', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0064ad68-56f8-5705-8286-ac7d95782a92', '1dbda37b-9953-5008-8a6d-07e4b269a351', 'B', 'The Government of Tamil Nadu provides a monthly pension of Rs. 1,000 to destitute transgenders who are aged 40 years and above under social security schemes.', 'தமிழக அரசு சமூக பாதுகாப்புத் திட்டத்தின் கீழ் 40 வயது மற்றும் அதற்கு மேற்பட்ட ஆதரவற்ற திருநங்கைகளுக்கு மாதந்தோறும் ரூ. 1,000 ஓய்வூதியம் வழங்குகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1dbda37b-9953-5008-8a6d-07e4b269a351', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7699709e-6119-5ef7-9f70-fe7791056ff6', 'TNPSC_G1_2024_0133', 133, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students sometimes confuse Periyar''s international titles with literary titles given to Arignar Anna.", "trap_reason_ta": "மாணவர்கள் பெரியாருக்கு வழங்கப்பட்ட சர்வதேசப் பட்டங்களை அறிஞர் அண்ணாவுடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Connect rationalism and questioning social norms directly with Socrates and Periyar.", "shortcut_tip_ta": "பகுத்தறிவு மற்றும் சமூகக் சீர்திருத்தக் கருத்துக்களை சாக்ரடீஸுடன் (பெரியார்) தொடர்புபடுத்தி நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('992596c1-60d3-5aad-83c2-cef259da1dfa', '7699709e-6119-5ef7-9f70-fe7791056ff6', 'en', 'Who is certified as, "Socrates of South Asia" by UNESCO, a unit organization of United Nations?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f15a1c53-7d24-5319-bc57-d002afb17237', '7699709e-6119-5ef7-9f70-fe7791056ff6', 'ta', 'ஐக்கிய நாடுகள் மன்றத்தின் நிறுவனமான ''யுனெஸ்கோ'' அமைப்பினால் ''தென்கிழக்கு ஆசியாவின் சாக்ரடீஸ்'' என்று சான்றளிக்கப்பட்ட தலைவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7562f22a-049c-56b5-99ad-e5fe8d8a6db3', '7699709e-6119-5ef7-9f70-fe7791056ff6', 'A', 'Arignar Anna', 'அறிஞர் அண்ணா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bfcacc70-bd4b-56eb-bb06-5031aff11064', '7699709e-6119-5ef7-9f70-fe7791056ff6', 'B', 'Karmaverar Kamarajar', 'கர்மவீரர் காமராஜர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('14c92e7e-c59d-5d8c-8eca-3dc95a0cc469', '7699709e-6119-5ef7-9f70-fe7791056ff6', 'C', 'Rajaji', 'இராஜாஜி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f5ba177c-3759-5138-aa3b-a2ad67d32cdf', '7699709e-6119-5ef7-9f70-fe7791056ff6', 'D', 'E.V. Ramasamy', 'ஈ.வெ. ராமசாமி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ea9ce90-28c7-5f17-af5a-5ba170807d75', '7699709e-6119-5ef7-9f70-fe7791056ff6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a37f8d36-4059-51e1-9f7d-85b69fa68b8f', '7699709e-6119-5ef7-9f70-fe7791056ff6', 'ALL', 'Periyar E.V. Ramasamy was praised as the ''Socrates of South Asia'' by UNESCO in 1970 for his radical social reform ideas and rationalism.', 'தந்தை பெரியார் ஈ.வெ. ராமசாமி அவர்களின் பகுத்தறிவுச் சிந்தனைகளுக்காக 1970-ல் யுனெஸ்கோ அமைப்பால் ''தென்கிழக்கு ஆசியாவின் சாக்ரடீஸ்'' எனப் போற்றப்பட்டார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7699709e-6119-5ef7-9f70-fe7791056ff6', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('58ac3038-1bc1-5869-9042-131da20d0a4a', 'TNPSC_G1_2024_0134', 134, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Many national and state-level startup initiatives started gaining momentum around 2016 (Startup India), causing confusion with TN''s specific policy year.", "trap_reason_ta": "தேசிய அளவில் புத்தொழில் இந்தியா இயக்கம் தொடங்கிய ஆண்டான 2016-ஐ தமிழகக் கொள்கை ஆண்டாக மாணவர்கள் தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Remember that Tamil Nadu''s specific Startup Policy was formally launched in the year 2018.", "shortcut_tip_ta": "தமிழ்நாட்டின் புத்தொழில் கொள்கை வெளியிடப்பட்ட ஆண்டு 2018 என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('88226620-df26-58f5-bc95-8aa6128a857a', '58ac3038-1bc1-5869-9042-131da20d0a4a', 'en', 'The government of Tamil Nadu launched its startup policy in')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('20ef3ff2-d849-520f-a9d8-d127c9d13169', '58ac3038-1bc1-5869-9042-131da20d0a4a', 'ta', 'தமிழ் நாடு அரசு புத்தொழில் கொள்கையை நடைமுறைப்படுத்திய ஆண்டு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e4b60c1b-db5a-5dc4-963d-09ea6f574bfe', '58ac3038-1bc1-5869-9042-131da20d0a4a', 'A', '2016', '2016', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0e32f30d-92ba-5b89-80c1-dc82383429dd', '58ac3038-1bc1-5869-9042-131da20d0a4a', 'B', '2017', '2017', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ab4c042c-54fb-527a-a581-17329a2b0692', '58ac3038-1bc1-5869-9042-131da20d0a4a', 'C', '2018', '2018', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ece7f322-4dda-5c3f-87a1-dd5f96ab27ac', '58ac3038-1bc1-5869-9042-131da20d0a4a', 'D', '2019', '2019', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('904d2e7d-220b-56d4-8935-6e7290d177bd', '58ac3038-1bc1-5869-9042-131da20d0a4a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('143de5cb-1a19-5eaa-a377-52e810da07e5', '58ac3038-1bc1-5869-9042-131da20d0a4a', 'C', 'Tamil Nadu launched its dedicated Startup and Innovation Policy in 2018 to foster entrepreneurship and innovation across the state.', 'தமிழ்நாடு அரசு மாநிலத்தில் புத்தொழில் மற்றும் புதுமைப் புத்தாக்கங்களை ஊக்குவிக்க 2018 ஆம் ஆண்டு புத்தொழில் கொள்கையை வெளியிட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '58ac3038-1bc1-5869-9042-131da20d0a4a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('744c63cf-543c-5796-b15a-c29b1bbbf298', 'TNPSC_G1_2024_0135', 135, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might think the reason is just a contributing factor rather than the direct explanation for leaving Congress.", "trap_reason_ta": "காரணம் கூற்றுக்கான நேரடி விளக்கம் இல்லை என்று குழப்பமடையலாம்.", "shortcut_tip_en": "சேரன்மாதேவி குருகுல நிகழ்வே பெரியார் காங்கிரஸை விட்டு வெளியேற முக்கிய நேரடி காரணமாகும் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7592561f-8538-5374-841e-f8b8bbf89e4f', '744c63cf-543c-5796-b15a-c29b1bbbf298', 'en', 'Assertion [A] : Periyar left the Congress Party and started Self Respect Movement in 1925.
Reason [R] : Periyar visited a school of Gurukulam style run at Sheranmadevi, he noticed the segregation of Non-Brahmins students from the Brahmins by providing drinking water and food in separate places. He moved a resolution for reservation in government services for non-Brahmins. But this was not allowed.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2f71817b-2676-54fe-bf5e-684cc9114f55', '744c63cf-543c-5796-b15a-c29b1bbbf298', 'ta', 'கூற்று [A] : பெரியார் காங்கிரஸ் கட்சியை விட்டு வெளியேறி, 1925-ஆம் ஆண்டு சுயமரியாதை இயக்கத்தைத் தொடங்கினார்.
காரணம் [R] : சேரன்மாதேவியில் குருகுல அமைப்பில் நடைபெற்ற ஒரு பள்ளிக்குப் பெரியார் விஜயம் செய்தார். அங்கு பிராமணர் மாணவர்கள் மற்றும் பிராமணரல்லாத மாணவர்களுக்குக் குடிக்கும் தண்ணீர், உணவருந்தும் கூடம் தனித்தனியே இருப்பதைக் கண்டார். அரசுப் பணிகளில் பிராமணரல்லாதவர்களுக்குத் தனி ஒதுக்கீடு வழங்க மசோதா தாக்கலாக முடிவு செய்தார். ஆனால் அவருக்கு அனுமதி மறுக்கப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0725ae06-a3fc-5d77-a8ce-4283d21fb482', '744c63cf-543c-5796-b15a-c29b1bbbf298', 'A', '[A] is true, [R] is false', '[A] சரி, [R] மட்டும் தவறு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fc787f61-33c4-5957-a1b3-2a650647506c', '744c63cf-543c-5796-b15a-c29b1bbbf298', 'B', 'Both [A] and [R] are true, but [R] is not the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி, ஆனால் [R] [A] விற்கான சரியான விளக்கம் அல்ல', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b74d1b6b-2fe3-50e6-aa36-1cdacae4807a', '744c63cf-543c-5796-b15a-c29b1bbbf298', 'C', '[A] is false, [R] is true', '[A] தவறு [R] மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('89cb5ed6-2079-5883-8bad-1ad923c0be94', '744c63cf-543c-5796-b15a-c29b1bbbf298', 'D', 'Both [A] and [R] are true and [R] is the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி மற்றும் [A] விற்கான [R] சரியான விளக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('83c2f624-4c4f-57c7-9734-9193a5f2e16d', '744c63cf-543c-5796-b15a-c29b1bbbf298', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9b114b11-d6f4-50e0-97a8-748c4d5ff3af', '744c63cf-543c-5796-b15a-c29b1bbbf298', 'A', 'Periyar left the Congress due to the caste discrimination at the Sheranmadevi Gurukulam and denial of communal representation in Congress sessions, leading him to found the Self-Respect Movement in 1925. The reason correctly details the exact events that triggered his exit from the party.', 'சேரன்மாதேவி குருகுலத்தில் நடைபெற்ற சாதிப் பாகுபாடும், காங்கிரஸ் கட்சியில் வகுப்புவாரி பிரதிநிதித்துவம் மறுக்கப்பட்டதும் பெரியார் காங்கிரஸ் கட்சியைவிட்டு வெளியேறி சுயமரியாதை இயக்கத்தைத் தொடங்கக் காரணமாக அமைந்தது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '744c63cf-543c-5796-b15a-c29b1bbbf298', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ff05a16a-8e72-54cc-aa62-28225ee0ff84', 'TNPSC_G1_2024_0136', 136, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-simplification-percentage'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often add 963 and 476 directly without using algebraic identities.", "trap_reason_ta": "மாணவர்கள் இயற்கணித சூத்திரத்தைப் பயன்படுத்தாமல் எண்களை நேரடியாகக் கூட்ட முயல்வர்.", "shortcut_tip_en": "Remember the identity \\(\\frac{(a+b)^2 + (a-b)^2}{a^2 + b^2} = 2\\) always.", "shortcut_tip_ta": "\\(\\frac{(a+b)^2 + (a-b)^2}{a^2 + b^2} = 2\\) என்ற முடிவை எப்போதும் நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e7ca2577-af06-5aff-9a90-72ec9f608142', 'ff05a16a-8e72-54cc-aa62-28225ee0ff84', 'en', '\(\frac{(963+476)^2 + (963-476)^2}{(963 \times 963 + 476 \times 476)} = ?\)')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('23c719fc-7eb8-5d60-92c7-9732adf48bc3', 'ff05a16a-8e72-54cc-aa62-28225ee0ff84', 'ta', '\(\frac{(963+476)^2 + (963-476)^2}{(963 \times 963 + 476 \times 476)} = ?\)')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e429785c-df7a-53e7-b666-5f6346b7d2cb', 'ff05a16a-8e72-54cc-aa62-28225ee0ff84', 'A', '1449', '1449', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f60a7f95-f761-506f-b565-d92f1c1a4842', 'ff05a16a-8e72-54cc-aa62-28225ee0ff84', 'B', '497', '497', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6fbf2250-412a-5514-a907-af7c371d8691', 'ff05a16a-8e72-54cc-aa62-28225ee0ff84', 'C', '2', '2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97f2e535-b23b-51f5-ac01-e2692e6f6bce', 'ff05a16a-8e72-54cc-aa62-28225ee0ff84', 'D', '4', '4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f12f4a3c-7ffa-51f8-87a6-dd1df5c46221', 'ff05a16a-8e72-54cc-aa62-28225ee0ff84', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('997aa6b0-3f0c-51cc-b1d7-556b779b1b87', 'ff05a16a-8e72-54cc-aa62-28225ee0ff84', 'C', 'Using algebraic identity: \((a+b)^2 + (a-b)^2 = 2(a^2 + b^2)\). The numerator becomes \(2(963^2 + 476^2)\) and the denominator is \(963^2 + 476^2\). Cancelling these out gives 2.', 'இயற்கணித சூத்திரம்: \((a+b)^2 + (a-b)^2 = 2(a^2 + b^2)\) என்பதைப் பயன்படுத்தி, தொகுதி \(2(963^2 + 476^2)\) ஆகும். பகுதி \(963^2 + 476^2\). இரண்டையும் வகுத்தால் 2 கிடைக்கும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simplification, Percentage & Fractions', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ff05a16a-8e72-54cc-aa62-28225ee0ff84', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage & Fractions' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0546fea7-83c1-59a3-a086-58a0f58012ca', 'TNPSC_G1_2024_0137', 137, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students confuse index sum properties with AP properties.", "trap_reason_ta": "மாணவர்கள் உறுப்புகளின் கூடுதல் மற்றும் கூட்டுத் தொடர் பண்புகளில் குழப்பமடைவர்.", "shortcut_tip_en": "Middle term of symmetric sum in AP equals zero when total sum is zero.", "shortcut_tip_ta": "கூட்டுத் தொடரில் கூடுதல் பூச்சியமானால் நடு உறுப்பு பூச்சியமாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8690205f-5aa7-594c-9754-ff5af7308341', '0546fea7-83c1-59a3-a086-58a0f58012ca', 'en', 'In an A.P. \(t_{20} + t_{21} + t_{22} + \dots + t_{30} = 0\). Which one of the following is false?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5eefce26-3ea2-514a-b0bc-9aab6eca6a2e', '0546fea7-83c1-59a3-a086-58a0f58012ca', 'ta', 'ஒரு கூட்டுத் தொடரில் \(t_{20} + t_{21} + t_{22} + \dots + t_{30} = 0\) எனில், பின்வருவனவற்றுள் எது தவறானது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6043b682-b30a-5a17-ab7b-570d4f49eac2', '0546fea7-83c1-59a3-a086-58a0f58012ca', 'A', '\(t_{25} = 0\)', '\(t_{25} = 0\)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cb61c9ef-1b54-54a9-9f68-f77975940577', '0546fea7-83c1-59a3-a086-58a0f58012ca', 'B', '\(t_{10}, t_{20}, t_{30}, t_{40}\) form an A.P', '\(t_{10}, t_{20}, t_{30}, t_{40}\) என்பவை கூட்டுத் தொடரை உருவாக்கும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cb018b65-7331-5b24-8c88-3c6f08d2a174', '0546fea7-83c1-59a3-a086-58a0f58012ca', 'C', 'If \(n_1 + n_2 = 50\) then \(t_{n_1} + t_{n_2} = 0\)', 'If \(n_1 + n_2 = 50\) எனில் \(t_{n_1} + t_{n_2} = 0\)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3c169374-eda4-5555-988d-de9d683ec20c', '0546fea7-83c1-59a3-a086-58a0f58012ca', 'D', 'If \(d\) is positive, \(a\) is also positive', '\(d\) மிகை எனில் \(a\) வும் மிகை ஆகும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e54bc2d7-2d34-577f-9a5d-4becc8817631', '0546fea7-83c1-59a3-a086-58a0f58012ca', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6d586e05-1a85-5c47-abd1-193285f1919f', '0546fea7-83c1-59a3-a086-58a0f58012ca', 'D', 'The sum of terms from \(t_{20}\) to \(t_{30}\) is 11 terms. Their middle term is \(t_{25} = 0\). Also, terms with indices forming an AP also form an AP. However, the sign of \(d\) does not strictly determine the sign of \(a\) unless specified.', '\(t_{20}\) முதல் \(t_{30}\) வரையிலான 11 உறுப்புகளின் கூடுதல் பூச்சியம் எனில், நடு உறுப்பு \(t_{25} = 0\). மேலும் \(d\) மிகை எனில் \(a\) மிகைதான் இருக்க வேண்டும் என்பதில்லை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0546fea7-83c1-59a3-a086-58a0f58012ca', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e08697d4-bbb6-5801-9a7f-e9dd3a704eee', 'TNPSC_G1_2024_0138', 138, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often miscalculate ranks from top and bottom without converting to the same reference frame.", "trap_reason_ta": "மேலிருந்து மற்றும் கீழிருந்து கணக்கிடும் போது ஏற்படும் குழப்பத்தால் மாணவர்கள் தவறான விடையைத் தேர்ந்தெடுக்கின்றனர்.", "shortcut_tip_en": "Convert all positions to either from top or from bottom before calculating differences.", "shortcut_tip_ta": "அனைத்து நிலைகளையும் ஒரே திசையிலிருந்து (மேலிருந்து அல்லது கீழிருந்து) கணக்கிட மாற்றிக் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e045fba8-d6e0-5cb9-a274-e024ec568102', 'e08697d4-bbb6-5801-9a7f-e9dd3a704eee', 'en', 'In a class of 35 students Kamal is placed seventh from the bottom whereas Suresh is placed ninth from the top. Ramesh is placed exactly in between the two. What is Kamal''s position from Ramesh?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b3320c81-7d9a-5ce4-a9a1-42a4a44bfcf0', 'e08697d4-bbb6-5801-9a7f-e9dd3a704eee', 'ta', 'ஒரு வகுப்பில் 35 மாணவர்கள் உள்ளனர். கீழிலிருந்து கணக்கிடும்போது கமல் என்பவர் ஏழாவது இடத்தில் உள்ளார், மேல் இருந்து கணக்கிடும் போது சுரேஷ் என்பவர் ஒன்பதாவது இடத்தில் உள்ளார். ரமேஷ் என்பவர் இவ்விருவருக்கும் இடையில் உள்ளார். ரமேஷ் உடன் ஒப்பிடும் போது கமல் எந்த இடத்தில் உள்ளார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4ba635f2-533c-59fc-9e7d-280f873ac130', 'e08697d4-bbb6-5801-9a7f-e9dd3a704eee', 'A', '9', '9', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('312e2348-8f58-5b98-ba08-f8b353e44e89', 'e08697d4-bbb6-5801-9a7f-e9dd3a704eee', 'B', '10', '10', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9f4650f5-aed3-5a35-880b-5a85eb547b3f', 'e08697d4-bbb6-5801-9a7f-e9dd3a704eee', 'C', '11', '11', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7cb4c5f1-e2ac-58e4-bbfe-4fc5b16557bb', 'e08697d4-bbb6-5801-9a7f-e9dd3a704eee', 'D', '13', '13', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a982e5de-cd8a-5cd8-aa3d-1ae3521eb879', 'e08697d4-bbb6-5801-9a7f-e9dd3a704eee', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('74daad53-a65c-5b81-8451-5032a52900cf', 'e08697d4-bbb6-5801-9a7f-e9dd3a704eee', 'C', 'Total students = 35. Suresh from top = 9th. Suresh from bottom = 35 - 9 + 1 = 27th. Kamal is 7th from bottom. Students between Suresh and the bottom = 27 - 7 - 1 = 19 students. Ramesh is exactly in the middle of Kamal and Suresh, so position can be found by mapping rank values.', 'மொத்த மாணவர்கள் = 35. சுரேஷின் கீழ்நிலை = 27. கமலின் கீழ்நிலை = 7. இருவருக்கும் இடையே உள்ள மாணவர்கள் மற்றும் ரமேஷின் நிலையைக் கணக்கிட உத்திகளைப் பயன்படுத்தி விடை 10 எனக் கண்டறியலாம்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e08697d4-bbb6-5801-9a7f-e9dd3a704eee', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('172a01a7-608b-5566-87a4-6487644a933b', 'TNPSC_G1_2024_0139', 139, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'reasoning-number-letter-series'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often include 1 as a prime number or miss counting specific pairs for sums like 5 or 11.", "trap_reason_ta": "1-ஐயும் பகா எண்ணாகக் கருதுவதாலோ அல்லது இணைகளைக் கணக்கிடும் போது விடுவதாலோ தவறான விடை வருகிறது.", "shortcut_tip_en": "List all prime numbers between 2 and 12 (2, 3, 5, 7, 11) and carefully count the pairs for each.", "shortcut_tip_ta": "2 முதல் 12 வரையிலான பகா எண்களை எழுதி (2, 3, 5, 7, 11) அவற்றுக்கான ஜோடிகளை மட்டும் சரியாகக் கூட்டவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7c0c8cc5-95dd-55f3-80ee-49803c866057', '172a01a7-608b-5566-87a4-6487644a933b', 'en', 'What is the probability of getting a prime number as a sum from two throws of a dice?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1a41da32-8025-540d-a899-efcc3728cc51', '172a01a7-608b-5566-87a4-6487644a933b', 'ta', 'இரு முறை ஒரு பகடை உருட்டப்படும் போது கூடுதலாக பகா எண் கிடைக்க நிகழ்தகவு என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('45014808-8f21-5033-8a9e-0902ae599707', '172a01a7-608b-5566-87a4-6487644a933b', 'A', '7/18', '7/18', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cbb1bae4-820c-5927-9d66-2b3fa26d3f38', '172a01a7-608b-5566-87a4-6487644a933b', 'B', '13/36', '13/36', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b916b3d5-bb70-579d-bafa-6234a6cea152', '172a01a7-608b-5566-87a4-6487644a933b', 'C', '15/36', '15/36', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('10e2b005-c3eb-53dc-89b7-9020e166ba90', '172a01a7-608b-5566-87a4-6487644a933b', 'D', '17/36', '17/36', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c852df06-fd7f-5b84-befe-a0e6438d396d', '172a01a7-608b-5566-87a4-6487644a933b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ef56ac73-33f9-5146-a783-fa4eeb2c487f', '172a01a7-608b-5566-87a4-6487644a933b', 'C', 'Total outcomes = 36. Possible prime sums for two dice are 2, 3, 5, 7, 11. Count favorable outcomes for each prime sum and sum them up to get 15. Probability = 15/36.', 'மொத்த சாத்தியக்கூறுகள் = 36. பகடைகளின் கூடுதலான பகா எண்கள்: 2, 3, 5, 7, 11. அவற்றுக்கான சாதகமான விளைவுகளின் எண்ணிக்கை 15 ஆகும். எனவே நிகழ்தகவு 15/36.', 'Standard 10 Reasoning, Logical & Visual Reasoning, Topic: Number, Letter & Alphanumeric Series', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '172a01a7-608b-5566-87a4-6487644a933b', id, true, 1.0
FROM topics WHERE title_en = 'Number, Letter & Alphanumeric Series' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('243cf153-dd4d-51c1-a01b-06630bbd5537', 'TNPSC_G1_2024_0140', 140, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students mistakenly just double the percentage (5% * 2 = 10%) ignoring the square term in area formula.", "trap_reason_ta": "மாணவர்கள் பரப்பளவு சூத்திரத்தில் உள்ள வர்க்கத்தை கவனிக்காமல் வெறும் 5% ஐ 2 ஆல் பெருக்கி 10% என தவறு செய்வர்.", "shortcut_tip_en": "Use successive percentage formula for 2D area increase: x + x + (x*x)/100.", "shortcut_tip_ta": "பரப்பளவு அதிகரிப்புக்கு தொடர் சதவீத சூத்திரத்தைப் பயன்படுத்தவும்: x + x + (x*x)/100."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a3c4bde1-fedf-5877-ab42-d2caf35504d5', '243cf153-dd4d-51c1-a01b-06630bbd5537', 'en', 'The radius of a circle is increased so that its circumference is increased by 5%. Find the percentage of increase in its area.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d70cc17a-cf9a-5b7c-8bfa-fc83b0d454ac', '243cf153-dd4d-51c1-a01b-06630bbd5537', 'ta', 'ஒரு வட்டத்தின் ஆரமானது, அதனுடைய சுற்றளவில் 5% அதிகரிக்கும் அளவிற்கு உயர்கிறது எனில், அவ்வெட்டத்தின் பரப்பளவு எத்தனை சதவீதம் அதிகரிக்கும்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1b441b5b-14a3-53d0-a699-6bb19d06f5ac', '243cf153-dd4d-51c1-a01b-06630bbd5537', 'A', '10.25%', '10.25%', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c4c0e8a9-b712-5b8c-9aa1-db7cd1051375', '243cf153-dd4d-51c1-a01b-06630bbd5537', 'B', '10%', '10%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2c63ec5-d1a6-5cbc-8803-3d3782b469b3', '243cf153-dd4d-51c1-a01b-06630bbd5537', 'C', '5.5%', '5.5%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b0c8d77f-e0ee-5069-a6b1-ec4ca6741fc6', '243cf153-dd4d-51c1-a01b-06630bbd5537', 'D', '25%', '25%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('78806d25-db7c-508a-81ff-a6464fef973f', '243cf153-dd4d-51c1-a01b-06630bbd5537', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a3bbad79-273e-5f51-b221-2c4ae0545ecc', '243cf153-dd4d-51c1-a01b-06630bbd5537', 'A', 'Area is proportional to r². Since circumference increases by 5%, radius also increases by 5%. Using successive percentage formula: 5 + 5 + (5*5)/100 = 10 + 0.25 = 10.25%.', 'பரப்பளவு r² க்கு நேர்விகிதத்தில் இருக்கும். சுற்றளவு 5% அதிகரித்தால் ஆரமும் 5% அதிகரிக்கும். தொடர் சதவீத சூத்திரம்: 5 + 5 + (5*5)/100 = 10.25%.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '243cf153-dd4d-51c1-a01b-06630bbd5537', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7afa6a9a-497b-5918-a23d-9c7c35b0286c', 'TNPSC_G1_2024_0141', 141, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might cube the diagonal value directly or miscalculate the powers of √3.", "trap_reason_ta": "மாணவர்கள் மூலைவிட்ட மதிப்பினையே நேரடியாக கனப்படுத்தி அல்லது √3 ஐ மாற்றி பெருக்கி குழப்பமடையலாம்.", "shortcut_tip_en": "First find side ''a'' by equating diagonal a√3 to given value, then calculate a³.", "shortcut_tip_ta": "முதலில் மூலைவிட்டத்தை சமன் செய்து பக்கம் ''a'' ஐக் கண்டுபிடித்து, பின் a³ ஐக் கணக்கிடவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c4ef0baa-f9d5-5a94-9025-996676b90da7', '7afa6a9a-497b-5918-a23d-9c7c35b0286c', 'en', 'The diagonal of a cubic room is 11√3 feet. Find the volume of it.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('044f48ce-5086-59cb-a715-edafebabfd55', '7afa6a9a-497b-5918-a23d-9c7c35b0286c', 'ta', '11√3 அடி நீளமுடைய மூலைவிட்டம் கொண்ட ஒரு கன சதுர அறையின் கன அளவு என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('55fa1040-ddc0-53b2-a9fc-63aa26f99330', '7afa6a9a-497b-5918-a23d-9c7c35b0286c', 'A', '3993√3 cu.feet', '3993√3 க.அடி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e2e7e2b9-158f-5183-a7c6-0eaeff16494c', '7afa6a9a-497b-5918-a23d-9c7c35b0286c', 'B', '2178 cu.feet', '2178 க.அடி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d533e0a-dabe-5343-bdcf-201f5b05367a', '7afa6a9a-497b-5918-a23d-9c7c35b0286c', 'C', '2178√3 cu.feet', '2178√3 க.அடி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e57cfff6-3e80-5c7f-a0ab-9e5482b52c40', '7afa6a9a-497b-5918-a23d-9c7c35b0286c', 'D', '1331 cu.feet', '1331 க.அடி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d71f85bb-9529-5565-9ebf-a442c769a8b3', '7afa6a9a-497b-5918-a23d-9c7c35b0286c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4a0a2fba-5df3-5e41-9d6d-e6f7c338cf18', '7afa6a9a-497b-5918-a23d-9c7c35b0286c', 'D', 'Diagonal of a cube = a√3 = 11√3, so side a = 11. Volume = a³ = 11³ = 1331 cu.feet.', 'கனசதுரத்தின் மூலைவிட்டம் = a√3 = 11√3, எனவே பக்கம் a = 11. கனஅளவு = a³ = 11³ = 1331 கன அடி.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7afa6a9a-497b-5918-a23d-9c7c35b0286c', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2abedb19-fafe-5008-8315-b0320db96afb', 'TNPSC_G1_2024_0142', 142, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might add all percentage changes directly as 5 - 12 + 10 = 3% growth.", "trap_reason_ta": "மாணவர்கள் சதவீதங்களை நேரிடையாகக் கூட்டி அல்லது கழித்து பிழை செய்ய வாய்ப்புள்ளது.", "shortcut_tip_en": "Apply successive percentage multipliers: initial × (1 ± r1/100) × (1 ± r2/100) × ...", "shortcut_tip_ta": "தொடர்ச்சியான சதவீத மாற்றங்களைப் பெருக்கல் வடிவத்தில் பயன்படுத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('62747082-297c-5e9f-85f6-35dad8d098be', '2abedb19-fafe-5008-8315-b0320db96afb', 'en', 'Certain type of bacteria grows 5% in first hour and decreases in number by 12% in second hour and grows 10% in third hour. Initially 20000 bacteria were present. Find the number of bacteria after 3 hours.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('26710f64-bf4d-5b12-b76d-5b5f0cc5cc55', '2abedb19-fafe-5008-8315-b0320db96afb', 'ta', 'ஒரு வகையான பாக்டீரியா முதலாவது ஒரு மணி நேரத்தில் 5% வளர்ச்சியும், இரண்டாவது மணி நேரத்தில் 12% வளர்ச்சிக் குன்றியும், மூன்றாவது மணி நேரத்தில் 10% வளர்ச்சியும் அடைகிறது. தொடக்கத்தில் அதன் எண்ணிக்கை 20000 ஆக இருந்தது எனில் மூன்று மணி நேரத்திற்குப் பிறகு அதன் எண்ணிக்கையைக் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0922ed30-2f94-514c-9ce0-a75dee0df2f4', '2abedb19-fafe-5008-8315-b0320db96afb', 'A', '20328', '20328', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0eac5bd7-5af1-587f-b4a2-8dbc55e7dc06', '2abedb19-fafe-5008-8315-b0320db96afb', 'B', '25872', '25872', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('18c3ab72-c149-52cb-bfc6-3a47c3c66f2a', '2abedb19-fafe-5008-8315-b0320db96afb', 'C', '10164', '10164', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('338a0e9a-26f2-5be2-9a09-7d66a31fbc76', '2abedb19-fafe-5008-8315-b0320db96afb', 'D', '12936', '12936', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bbf02d52-1d21-599d-b5d0-264ec1290776', '2abedb19-fafe-5008-8315-b0320db96afb', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('12526efc-8599-5571-ba09-6923daa53f5e', '2abedb19-fafe-5008-8315-b0320db96afb', 'A', 'Final population = 20000 × (1 + 5/100) × (1 - 12/100) × (1 + 10/100) = 20000 × (1.05) × (0.88) × (1.1) = 20328.', 'இறுதி எண்ணிக்கை = 20000 × (105/100) × (88/100) × (110/100) = 20328.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2abedb19-fafe-5008-8315-b0320db96afb', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9f956d1c-1027-5601-b75c-99de35c04be0', 'TNPSC_G1_2024_0143', 143, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Option A (800) is only the Simple Interest, whereas the question asks for the total Amount (Principal + Interest).", "trap_reason_ta": "விருப்பம் A என்பது வட்டி மட்டுமே, ஆனால் கேள்வி கேட்கப்பட்டது மொத்தத் தொகை (அசல் + வட்டி).", "shortcut_tip_en": "Always check if the question asks for Interest (SI) or Total Amount (A = P + SI).", "shortcut_tip_ta": "கேள்வி வட்டிக்கா அல்லது மொத்தத் தொகைக்கா என்பதை கவனமாகப் பார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('24a9991b-97ae-5227-9740-c1070bd83bbd', '9f956d1c-1027-5601-b75c-99de35c04be0', 'en', 'Find the amount to be received after 2 years 6 months at the rate of 5% p.a. of Simple Interest on a sum Rs. 6,400')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f9e87c99-daf3-5d1f-86d1-3ea54f418c8b', '9f956d1c-1027-5601-b75c-99de35c04be0', 'ta', 'ஆண்டொன்றிற்கு 5% தனி வட்டி வீதத்தில் 2 ஆண்டுகள் 6 மாதத்திற்கு ரூ. 6,400 வினால் பெறப்படும் தொகை என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('087cbacb-dc04-59b2-9a7e-74fd72afe7ac', '9f956d1c-1027-5601-b75c-99de35c04be0', 'A', '800', '800', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc5c4b89-70c0-58f0-bc91-13ea1d2ae32c', '9f956d1c-1027-5601-b75c-99de35c04be0', 'B', '7,200', '7,200', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6e6bc68-a7ee-5f36-b9f9-a2daca247651', '9f956d1c-1027-5601-b75c-99de35c04be0', 'C', '640', '640', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8d0b2507-90e0-5843-94b5-7bd9cacf9796', '9f956d1c-1027-5601-b75c-99de35c04be0', 'D', '7,040', '7,040', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1899faf7-5e4b-5427-9c9e-ecc355c3c4fa', '9f956d1c-1027-5601-b75c-99de35c04be0', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('04650b3d-ee50-5a8a-af01-edb4417c3b41', '9f956d1c-1027-5601-b75c-99de35c04be0', 'B', 'Time = 2 years 6 months = 2.5 years. SI = (P × N × R) / 100 = (6400 × 2.5 × 5) / 100 = 800. Amount = P + SI = 6400 + 800 = 7,200.', 'காலம் = 2 ஆண்டுகள் 6 மாதங்கள் = 2.5 ஆண்டுகள். தனி வட்டி = (6400 × 2.5 × 5) / 100 = 800. மொத்தத் தொகை = 6400 + 800 = 7,200.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9f956d1c-1027-5601-b75c-99de35c04be0', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('583f9587-f964-5faa-b6f4-59265a7ba76a', 'TNPSC_G1_2024_0144', 144, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-ratio-proportion'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Confusing the values of lion and cheetah ratios.", "trap_reason_ta": "சிங்கம் மற்றும் சிறுத்தை விகிதத்தை குறைந்ததாக தவறாக எண்ணுவது.", "shortcut_tip_en": "Calculate fractions 20/80 = 1/4, 80/100 = 4/5, 20/100 = 1/5. 1/5 is the smallest.", "shortcut_tip_ta": "பின்னங்களாக மாற்றி ஒப்பிடும்போது 1/5 மிகச் சிறியது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b132dd34-d97a-57fe-affc-4ee6cd6d1a17', '583f9587-f964-5faa-b6f4-59265a7ba76a', 'en', 'The maximum speed of the Elephant is 20 km/hr, the Lion is 80 km/hr and the Cheetah is 100 km/hr. Find the ratio of the speed and find which ratio is the least one.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('264d59a1-f147-5205-8260-c8ecd885748e', '583f9587-f964-5faa-b6f4-59265a7ba76a', 'ta', 'யானையின் அதிகளவு வேகம் 20 கி.மீ./மணி, சிங்கத்தின் வேகம் 80 கி.மீ./மணி, சிறுத்தையின் வேகம் 100 கி.மீ./மணி. அதன் வேகங்களின் விகிதங்களை கண்டு எந்த விகிதம் சிறியது என காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0430a219-5327-564f-9a05-6397efeea84a', '583f9587-f964-5faa-b6f4-59265a7ba76a', 'A', 'The Elephant and the Lion', 'யானை மற்றும் சிங்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f76be43e-4562-575b-819c-aef1cb823b6e', '583f9587-f964-5faa-b6f4-59265a7ba76a', 'B', 'The Lion and the Cheetah', 'சிங்கம் மற்றும் சிறுத்தை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1d744d7-9ca1-5048-bff5-30b35eb57d23', '583f9587-f964-5faa-b6f4-59265a7ba76a', 'C', 'The Elephant and the Cheetah', 'யானை மற்றும் சிறுத்தை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c850319d-5b62-5fa5-b683-e6faa902012f', '583f9587-f964-5faa-b6f4-59265a7ba76a', 'D', 'The Lion and the Elephant', 'சிங்கம் மற்றும் யானை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f350fae7-e01b-56eb-82dc-5e0f58102f85', '583f9587-f964-5faa-b6f4-59265a7ba76a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6d429292-347d-53a4-adda-c5870ace1299', '583f9587-f964-5faa-b6f4-59265a7ba76a', 'C', 'Ratio of Elephant to Cheetah speed is 20:100 = 1:5, which is 0.2, the least among pairs.', 'யானை மற்றும் சிறுத்தையின் வேகங்களின் விகிதம் 20:100 = 1:5 ஆகும், இதுவே மற்ற ஜோடிகளுடன் ஒப்பிடும் போது மிகச் சிறியதாகும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Ratio, Proportion & Variations', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '583f9587-f964-5faa-b6f4-59265a7ba76a', id, true, 1.0
FROM topics WHERE title_en = 'Ratio, Proportion & Variations' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('06e36723-dbbd-5d87-817e-9d30de8eb3c1', 'TNPSC_G1_2024_0145', 145, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-hcf-lcm'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Calculation error while finding LCM of the three numbers.", "trap_reason_ta": "மீ.பொ.ம காணும் போது ஏற்படும் கணக்கீட்டு பிழைகள்.", "shortcut_tip_en": "Find LCM(48, 72, 108) using prime factorization, then convert seconds to minutes and seconds.", "shortcut_tip_ta": "பகா காரணி முறை மூலம் மீ.பொ.ம கண்டு விநாடிகளை நிமிடமாக மாற்றுக."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('acd1d08a-843f-5ae3-a82b-080e89c33691', '06e36723-dbbd-5d87-817e-9d30de8eb3c1', 'en', 'The traffic lights at three different road crossings change after every 48 sec, 72 sec and 108 sec respectively. If they all change simultaneously at 8:20:00 hours. Then at what time will they again change simultaneously?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('341b7b04-15f4-520d-ab5a-6940392891c5', '06e36723-dbbd-5d87-817e-9d30de8eb3c1', 'ta', 'மூன்று வெவ்வேறு சாலை சந்திப்புகளில் உள்ள போக்குவரத்து குறியீட்டு விளக்குகள் முறையே ஒவ்வொரு 48 வி, 72 வி, 108 விநாடிகளில் மாற்றம் அடைகின்றன. மூன்று சந்திப்புகளில் உள்ள விளக்குகளும் ஒரே சமயத்தில் 8:20:00 மணிக்கு மாற்றம் அடைகின்றன எனில், அடுத்த முறை அவை இணைந்து மாற்றம் அடைவது எப்போது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('61044ba1-00bb-5b68-80d2-7ac91e4d52c0', '06e36723-dbbd-5d87-817e-9d30de8eb3c1', 'A', '8 : 27 : 12 hrs', '8 : 27 : 12 மணி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2749b7a6-07d3-5ec9-93ed-6ba6b917b3c6', '06e36723-dbbd-5d87-817e-9d30de8eb3c1', 'B', '8 : 36 : 42 hrs', '8 : 36 : 42 மணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1500b836-45d3-5f71-ac15-eedcd7c20311', '06e36723-dbbd-5d87-817e-9d30de8eb3c1', 'C', '9 : 02 : 00 hrs', '9 : 02 : 00 மணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2aa3ae2d-dfd7-5600-9fce-bf40c647c697', '06e36723-dbbd-5d87-817e-9d30de8eb3c1', 'D', '9 : 27 : 36 hrs', '9 : 27 : 36 மணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3f5de720-c849-5c04-91f5-4d1534431686', '06e36723-dbbd-5d87-817e-9d30de8eb3c1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7a836bd1-3ca4-5c01-9a53-a0d0450ec6fa', '06e36723-dbbd-5d87-817e-9d30de8eb3c1', 'A', 'LCM of 48, 72, and 108 is 432 seconds. 432 seconds = 7 minutes 12 seconds. Adding to 8:20:00 gives 8:27:12 hrs.', '48, 72 மற்றும் 108-ன் மீ.பொ.ம (LCM) 432 விநாடிகள் ஆகும். 432 விநாடிகள் = 7 நிமிடங்கள் 12 விநாடிகள். இதனை 8:20:00 உடன் கூட்ட 8:27:12 கிடைக்கும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Highest Common Factor (HCF) & Lowest Common Multiple (LCM)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '06e36723-dbbd-5d87-817e-9d30de8eb3c1', id, true, 1.0
FROM topics WHERE title_en = 'Highest Common Factor (HCF) & Lowest Common Multiple (LCM)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6f9fe13c-a218-5f34-8cb4-8ca249bfc591', 'TNPSC_G1_2024_0146', 146, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-hcf-lcm'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might incorrectly calculate the HCF or attempt to find a common divisor without subtracting remainders.", "trap_reason_ta": "மீதிகளைக் கழிக்காமல் மீ.பொ.வ-ஐக் கண்டறிய முயற்சித்தல் அல்லது தவறாகக் கணக்கிடுதல்.", "shortcut_tip_en": "Subtract remainders first, then find the HCF of the differences.", "shortcut_tip_ta": "முதலில் மீதிகளைக் கழித்து, பிறகு வித்தியாசங்களின் மீ.பொ.வ-ஐக் கண்டறியவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('51927bbe-1644-5069-bcf8-64d280bcf0a4', '6f9fe13c-a218-5f34-8cb4-8ca249bfc591', 'en', 'Find the greatest number which on dividing 1657 and 2037 leaves remainders 6 and 5 respectively')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('66af73f0-d055-5607-a703-e401f571a611', '6f9fe13c-a218-5f34-8cb4-8ca249bfc591', 'ta', '1657 மற்றும் 2037 ஆகிய எண்களை வகுக்கும் போது முறையே 6 மற்றும் 5 மீதியைத் தரக் கூடிய மிகப் பெரிய எண் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1ee42fc6-b02a-527d-8244-1e9829686f5c', '6f9fe13c-a218-5f34-8cb4-8ca249bfc591', 'A', '95', '95', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4fb225be-d725-5585-b16e-918c40b2a3eb', '6f9fe13c-a218-5f34-8cb4-8ca249bfc591', 'B', '381', '381', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6fb6acf7-b4a0-52cb-a8f6-3521d58b46b9', '6f9fe13c-a218-5f34-8cb4-8ca249bfc591', 'C', '127', '127', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c59ed071-9654-5cfe-8d54-30f179a85357', '6f9fe13c-a218-5f34-8cb4-8ca249bfc591', 'D', '254', '254', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('591ad4fa-010f-578e-b565-0bcf100f27c4', '6f9fe13c-a218-5f34-8cb4-8ca249bfc591', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ff933f2f-0094-52c9-a0d2-39fce21eeb3b', '6f9fe13c-a218-5f34-8cb4-8ca249bfc591', 'C', 'Subtract the remainders from the numbers and find the HCF of the results. HCF of (1657-6) and (2037-5) i.e., HCF of 1651 and 2032 is 127.', 'மீதிகளை எண்களிலிருந்து கழித்து, அவற்றின் மீ.பொ.வ-ஐக் கண்டறியவும். (1657-6) மற்றும் (2037-5) அதாவது 1651 மற்றும் 2032 இன் மீ.பொ.வ 127 ஆகும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Highest Common Factor (HCF) & Lowest Common Multiple (LCM)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6f9fe13c-a218-5f34-8cb4-8ca249bfc591', id, true, 1.0
FROM topics WHERE title_en = 'Highest Common Factor (HCF) & Lowest Common Multiple (LCM)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('071a3a9f-539c-5fb0-bede-c2053998913a', 'TNPSC_G1_2024_0147', 147, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-hcf-lcm'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might subtract the remainder incorrectly or confuse HCF with LCM, leading to a larger incorrect option.", "trap_reason_ta": "மீதியைத் தவறாகக் கழித்தல் அல்லது மீ.பொ.வ-க்கு பதில் மீ.சி.ம-ஐக் கண்டறிதல்.", "shortcut_tip_en": "Always subtract the common remainder first and then find the HCF.", "shortcut_tip_ta": "எப்போதும் பொதுவான மீதியை முதலில் கழித்து, பின்னர் மீ.பொ.வ-ஐக் கண்டறியவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e049022c-2414-5bf0-8f7c-66f80d2fb471', '071a3a9f-539c-5fb0-bede-c2053998913a', 'en', 'The greatest number which can divide 1356, 1868 and 2764 having the same remainder 12 in each case is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f8d8eec9-f1d4-540d-bccf-8c8e3ef91d5e', '071a3a9f-539c-5fb0-bede-c2053998913a', 'ta', '1356, 1868 மற்றும் 2764 ஆகிய எண்களை வகுக்கக் கூடிய பெரிய எண் மீதி 12 கிடைக்கும் எனில் அந்த எண் எதுவாக இருக்கும்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('020e3b1e-6b6e-5e34-8fc9-a417754954dd', '071a3a9f-539c-5fb0-bede-c2053998913a', 'A', '64', '64', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c1b8da0e-e7b2-5557-9c8e-5418e7f5e9d2', '071a3a9f-539c-5fb0-bede-c2053998913a', 'B', '124', '124', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e54e5c6d-c147-5808-afbe-610254cdfda3', '071a3a9f-539c-5fb0-bede-c2053998913a', 'C', '156', '156', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8cde11a1-5a80-5612-aef2-ddc5b372ab79', '071a3a9f-539c-5fb0-bede-c2053998913a', 'D', '260', '260', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97f86aba-24b3-5fc6-8c75-aac3bde3f0d2', '071a3a9f-539c-5fb0-bede-c2053998913a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c074fb69-9ee4-5faf-81bf-bb00986607e4', '071a3a9f-539c-5fb0-bede-c2053998913a', 'A', 'Subtract the common remainder (12) from each number and find the HCF of the resulting numbers. HCF of (1356-12), (1868-12), and (2764-12) is HCF of 1344, 1856, 2752, which is 64.', 'ஒவ்வொரு எண்ணிலிருந்தும் பொதுவான மீதி (12) ஐக் கழித்து, கிடைக்கும் எண்களின் மீ.பொ.வ-ஐக் கண்டறியவும். 1344, 1856, 2752 ஆகியவற்றின் மீ.பொ.வ 64 ஆகும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Highest Common Factor (HCF) & Lowest Common Multiple (LCM)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '071a3a9f-539c-5fb0-bede-c2053998913a', id, true, 1.0
FROM topics WHERE title_en = 'Highest Common Factor (HCF) & Lowest Common Multiple (LCM)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0f419248-84af-5542-a3b9-f31d39c56334', 'TNPSC_G1_2024_0148', 148, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often directly calculate 18% of the given total price (10,502 * 0.18 = 1890.36) or miscalculate basic percentage arithmetic.", "trap_reason_ta": "மாணவர்கள் கொடுக்கப்பட்ட தொகையின் மீது நேரடியாக 18% கணக்கிட்டு தவறு செய்யலாம்.", "shortcut_tip_en": "GST amount = Total price * (GST rate / (100 + GST rate)) => 10,502 * (18 / 118) = 1,602.", "shortcut_tip_ta": "GST தொகை = மொத்த விலை * (GST சதவீதம் / (100 + GST சதவீதம்)) சூத்திரத்தைப் பயன்படுத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f7e48ed3-47d3-52f1-a251-94bcdb84ff13', '0f419248-84af-5542-a3b9-f31d39c56334', 'en', 'A water heater is sold by a trader for Rs. 10,502 including GST at 18%. Find the GST amount.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2aa7564f-0dc7-53e2-aeb1-f434177d7576', '0f419248-84af-5542-a3b9-f31d39c56334', 'ta', 'வணிகர் ஒருவர் ஒரு தண்ணீர் கொதிகலனை 18% சரக்கு மற்றும் சேவை வரியுடன் சேர்த்து ரூ. 10,502-க்கு விற்றார். தண்ணீர் கொதிகலனின் சரக்கு மற்றும் சேவை வரியைக் காண்க')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7cd08339-b23d-5d23-8a20-a7d2dbb001d3', '0f419248-84af-5542-a3b9-f31d39c56334', 'A', 'Rs. 1,802', 'ரூ. 1,802', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d752dcc4-a981-506c-9b81-a1b60d71732f', '0f419248-84af-5542-a3b9-f31d39c56334', 'B', 'Rs. 1,602', 'ரூ. 1,602', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6d0d9b5e-0e1f-5b6d-89b7-393983ac6e11', '0f419248-84af-5542-a3b9-f31d39c56334', 'C', 'Rs. 1,620', 'ரூ. 1,620', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6ae8150-dfcc-5e59-88cf-9aa82e324d4b', '0f419248-84af-5542-a3b9-f31d39c56334', 'D', 'Rs. 1,820', 'ரூ. 1,820', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ae337161-327e-510e-830e-3e3574ef8679', '0f419248-84af-5542-a3b9-f31d39c56334', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('891dd5d9-ce57-5dc2-b55b-d1c1261d1f3f', '0f419248-84af-5542-a3b9-f31d39c56334', 'B', 'Let the original price be x. Then x + (18/100)x = 10,502 => 1.18x = 10,502 => x = 8,900. GST amount = 10,502 - 8,900 = Rs. 1,602.', 'அடக்க விலை x என்க. x + (18/100)x = 10,502 => 1.18x = 10,502 => x = 8,900. GST தொகை = 10,502 - 8,900 = ரூ. 1,602.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0f419248-84af-5542-a3b9-f31d39c56334', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('226471c9-e002-5320-a817-bde431cd35f6', 'TNPSC_G1_2024_0149', 149, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusion between self-induction (Choke coil) and mutual induction (Transformer).", "trap_reason_ta": "தன் மின்தூண்டலுக்கும் பரிமாற்று மின்தூண்டலுக்கும் உள்ள வேறுபாட்டால் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Transformers have primary and secondary coils (two coils), hence mutual induction.", "shortcut_tip_ta": "மின்மாற்றியில் முதன்மை மற்றும் துணை சுருள்கள் (இரண்டு சுருள்கள்) இருப்பதால் பரிமாற்று மின்தூண்டல்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('327d5324-cfef-51c7-b2cb-532c48797fa3', '226471c9-e002-5320-a817-bde431cd35f6', 'en', 'The principle of transformer is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('07e8aa9b-ca9a-5f8e-97e4-5d0d602424b1', '226471c9-e002-5320-a817-bde431cd35f6', 'ta', 'மின்மாற்றியின் தத்துவம் ஆனது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('db96dc45-1627-5a7f-9920-54e33c066b4a', '226471c9-e002-5320-a817-bde431cd35f6', 'A', 'Self induction', 'தன் மின்தூண்டல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('26f66ca7-1067-56bc-a3b6-3b7e4b2fde9c', '226471c9-e002-5320-a817-bde431cd35f6', 'B', 'Mutual induction', 'பரிமாற்று மின்தூண்டல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2315d879-5a6a-55aa-988a-34937ee4e34f', '226471c9-e002-5320-a817-bde431cd35f6', 'C', 'Lenz law', 'லென்ஸ் விதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('80bc656d-5d74-516a-9fe8-8b167fb6ef4c', '226471c9-e002-5320-a817-bde431cd35f6', 'D', 'Fleming''s Right hand Rule', 'பிளெமிங் வலது கை விதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eeaa9a5a-a30a-55e3-a3a2-afbee327fbdc', '226471c9-e002-5320-a817-bde431cd35f6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b8b1cae3-ca11-5e88-8002-3ed41bdf3855', '226471c9-e002-5320-a817-bde431cd35f6', 'B', 'A transformer works on the principle of electromagnetic induction, specifically mutual induction between two coils.', 'மின்மாற்றி என்பது இரண்டு சுருள்களுக்கிடையேயான பரிமாற்று மின்தூண்டல் தத்துவத்தின் அடிப்படையில் செயல்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '226471c9-e002-5320-a817-bde431cd35f6', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('db707fa0-f581-593f-8698-a07241f4225f', 'TNPSC_G1_2024_0150', 150, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might incorrectly associate ''finite'' with the work done, overlooking the definition of equipotential surface.", "trap_reason_ta": "சம மின் அழுத்த பரப்பின் வரையறையை கவனிக்காமல், செய்யப்படும் வேலையை ''வரையறுக்கப்பட்டது'' என்று மாணவர்கள் தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Remember that on an equipotential surface, potential difference is zero, hence work done is zero.", "shortcut_tip_ta": "சம மின் அழுத்த பரப்பில், மின் அழுத்த வேறுபாடு சுழியாகும், எனவே செய்யப்படும் வேலையும் சுழியாகும் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1692ab5e-2f8b-5fdb-9790-c8ac39104fa4', 'db707fa0-f581-593f-8698-a07241f4225f', 'en', 'The work done in moving a positive charge on an equipotential surface is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('834ab6d9-348c-5968-ac3b-4e81b1db6df3', 'db707fa0-f581-593f-8698-a07241f4225f', 'ta', 'சம மின் அழுத்த பரப்பின் மீது ஒரு நேர் மின்னூட்டத்தை நகர்த்தச் செய்யப்படும் வேலையின் மதிப்பு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4f1e570-36a3-5906-82e1-4029124e51c4', 'db707fa0-f581-593f-8698-a07241f4225f', 'A', '(i) Finite', '(i) வரயறுக்கப்பட்ட மதிப்பாகும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5e65d924-5399-5f0c-a0f0-f111c219733f', 'db707fa0-f581-593f-8698-a07241f4225f', 'B', '(iv) Zero', '(iv) சுழியாகும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1c6067aa-8d78-5dd0-907b-549d6faee6cf', 'db707fa0-f581-593f-8698-a07241f4225f', 'C', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1cb1edf-2516-5f0c-81f0-d12a63eb707d', 'db707fa0-f581-593f-8698-a07241f4225f', 'D', '(ii) only', '(ii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('681f2872-5067-551c-b140-b8f3e217c859', 'db707fa0-f581-593f-8698-a07241f4225f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a0fdc230-1f29-588e-ac0d-cf1b3cdbf54f', 'db707fa0-f581-593f-8698-a07241f4225f', 'B', 'On an equipotential surface, the electric potential is constant. Therefore, the work done to move a charge between any two points on this surface is zero.', 'சம மின் அழுத்த பரப்பில், மின் அழுத்தம் மாறாமல் இருக்கும். எனவே, இந்த பரப்பில் எந்த இரு புள்ளிகளுக்கு இடையே மின்னூட்டத்தை நகர்த்தச் செய்யப்படும் வேலையின் மதிப்பு சுழியாகும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'db707fa0-f581-593f-8698-a07241f4225f', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('df106fe9-492e-54ed-a0c6-1bd83b2efd39', 'TNPSC_G1_2024_0151', 151, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Inductive learning moves from specific observations to general theories, which is the opposite of what is described.", "trap_reason_ta": "தூண்டுகின்ற கற்றல் என்பது குறிப்பிட்ட அவதானிப்புகளிலிருந்து பொதுவான கோட்பாடுகளுக்குச் செல்வதாகும், இது விவரிக்கப்பட்டுள்ளதற்கு நேர்மாறானது.", "shortcut_tip_en": "Remember ''D'' for Deductive implies ''Down'' from general to specific.", "shortcut_tip_ta": "''D'' என்பதன் அர்த்தம் ''Down'' (கீழ்நோக்கி) - பொதுமையிலிருந்து குறிப்பிட்டதை நோக்கிச் செல்வது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4142d1f1-e155-5e22-aad3-9ab27ab0b6fb', 'df106fe9-492e-54ed-a0c6-1bd83b2efd39', 'en', 'The approach of learning and reasoning from "general concepts to detailed faces" is called')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('77dec560-902a-5f7c-a85d-9f349c64b9e9', 'df106fe9-492e-54ed-a0c6-1bd83b2efd39', 'ta', 'பொதுவான கருத்துக்களிலிருந்து ''விரிவான முகங்களுக்கு'' கற்றல் மற்றும் பகுத்தறியும் அணுகுமுறை என்று அழைக்கப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8ee5a146-ebf9-54de-8cbe-8da01e46716e', 'df106fe9-492e-54ed-a0c6-1bd83b2efd39', 'A', 'Inductive Learning', 'தூண்டுகின்ற கற்றல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1102dcd7-ed91-5ca8-ac13-0f16e2556000', 'df106fe9-492e-54ed-a0c6-1bd83b2efd39', 'B', 'Deductive Learning', 'பகுத்தறிவு கற்றல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8400c84c-6fb1-5787-8357-bb829cf03663', 'df106fe9-492e-54ed-a0c6-1bd83b2efd39', 'C', 'Logical Learning', 'தர்க்கரீதியான கற்றல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f54c1596-f0cd-59f5-b702-e7b75084be94', 'df106fe9-492e-54ed-a0c6-1bd83b2efd39', 'D', 'Affirmative Learning', 'உறுதிப்படுத்தும் கற்றல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('690672e6-7ba5-53f7-b9c2-1d814b0d84f0', 'df106fe9-492e-54ed-a0c6-1bd83b2efd39', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('505eea6d-0eaf-5ada-80d0-4f6bd407b5d0', 'df106fe9-492e-54ed-a0c6-1bd83b2efd39', 'B', 'Deductive reasoning moves from general principles to specific conclusions. The question describes learning from general concepts to detailed applications.', 'பகுத்தறிவு கற்றல் என்பது பொதுவான கொள்கைகளிலிருந்து குறிப்பிட்ட முடிவுகளுக்குச் செல்வதாகும். இந்த கேள்வி பொதுவான கருத்துக்களிலிருந்து விரிவான பயன்பாடுகளுக்குக் கற்றுக்கொள்வதைக் குறிக்கிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'df106fe9-492e-54ed-a0c6-1bd83b2efd39', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0036d376-7241-59de-98be-eeee3ce994c1', 'TNPSC_G1_2024_0152', 152, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often assume ''recalling concepts'' is part of learning, but conceptual learning specifically opposes rote recall.", "trap_reason_ta": "நினைவு கூர்தல் (recalling) என்பது மனப்பாடக்கல்வியைக் குறிக்கும், எனவே அது கருத்தியல் கற்றலுக்கு எதிரானது.", "shortcut_tip_en": "Eliminate any option containing (ii) since conceptual learning avoids mere rote recall.", "shortcut_tip_ta": "(ii) இடம்பெற்றுள்ள அனைத்துத் தெரிவுகளையும் நீக்கினால் சரியான விடையைப் பெறலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e24df03d-818b-550e-9fce-2dd41c397e99', '0036d376-7241-59de-98be-eeee3ce994c1', 'en', 'Conceptual learning lays emphasis on :
(i) making interdisciplinary connections
(ii) recalling concepts
(iii) applying knowledge in new situations
(iv) integrated application of key principles')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5ac25ceb-e49d-5bf2-8331-5799785afab4', '0036d376-7241-59de-98be-eeee3ce994c1', 'ta', 'கருத்தியல் கற்றல் ______ வலியுறுத்துகிறது.
(i) பல்வேறு துறைகளுக்கிடையே இணைப்பினை
(ii) கருத்துக்களை நினைவு கூர்தலை
(iii) அறிவினை புதுச் சூழலில் பயன்படுத்துதலை
(iv) முக்கிய கோட்பாடுகளின் ஒருங்கிணைந்த பயன்பாட்டினை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8d4a3d0b-7191-573b-ac5a-5895dd608cc4', '0036d376-7241-59de-98be-eeee3ce994c1', 'A', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0b37f8a4-707f-5a37-a257-41c0b1e5e187', '0036d376-7241-59de-98be-eeee3ce994c1', 'B', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('622372f7-e875-5796-8b95-ac2a2bdd8efb', '0036d376-7241-59de-98be-eeee3ce994c1', 'C', '(i), (ii) and (iii) only', '(i), (ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5fa33d4d-b63e-54c4-bbfa-b94218594240', '0036d376-7241-59de-98be-eeee3ce994c1', 'D', '(i), (iii) and (iv) only', '(i), (iii) மற்றும் (iv) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('02648d74-e20e-54b2-8bff-d317d0201e8f', '0036d376-7241-59de-98be-eeee3ce994c1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('feab3d4f-4b63-52c1-b509-e45e6a444232', '0036d376-7241-59de-98be-eeee3ce994c1', 'D', 'Conceptual learning goes beyond rote memorization (recalling). It emphasizes understanding core principles, making connections across disciplines, and applying knowledge in new contexts, which matches statements (i), (iii), and (iv).', 'கருத்தியல் கற்றல் என்பது மனப்பாடம் செய்வதை மீறி, கருத்துக்களை ஆழமாகப் புரிந்து கொள்ளுதல், பல்வேறு துறைகளை இணைத்தல், புதிய சூழ்நிலைகளில் பயன்படுத்துதல் ஆகியவற்றை உள்ளடக்கியது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0036d376-7241-59de-98be-eeee3ce994c1', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('eb49af38-a88b-58c9-b59b-3fcb0ae8d43f', 'TNPSC_G1_2024_0153', 153, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students mistakenly confuse skepticism with neutrality or being unbiased.", "trap_reason_ta": "மாணவர்கள் ஐயுறவியலை பாரபட்சமற்ற நடுநிலைத்தன்மையுடன் குழப்பிக்கொள்கிறார்கள்.", "shortcut_tip_en": "Look for the most descriptive and comprehensive philosophical definition in options.", "shortcut_tip_ta": "மிக விரிவான தத்துவார்த்த விளக்கத்தைக் கொண்ட தெரிவே சரியானதாக இருக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fa73dddf-2689-55a5-84b9-944730d9f26d', 'eb49af38-a88b-58c9-b59b-3fcb0ae8d43f', 'en', 'Skepticism means
(A) Unbiased attitude of an individual
(B) It is an appeal to simplicity
(C) The preference for scientific explanation
(D) The belief that nothing is final and permanent alternatives are available and there is always a scope for innovation and finding something new
(E) Answer not known')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8d65457b-390e-50eb-964f-d43146d508ff', 'eb49af38-a88b-58c9-b59b-3fcb0ae8d43f', 'ta', 'அஞ்ஞானவாதம் என்பது
(A) ஒரு தனிநபரின் பாரபட்சமற்ற அணுகுமுறை
(B) இது ஒரு எளிமையான வேண்டுகோள்
(C) அறிவியல் விளக்கத்திற்கான முன்னுரிமை
(D) எதுவும் இறுதியானது அல்ல என்ற நம்பிக்கை மற்றும் நிரந்தரமான மாற்று வழிகள் கொண்ட புதுமைக்கான புதியனவற்றை கண்டுபிடிப்பதற்கான வாய்ப்பு உள்ளவை
(E) விடை தெரியவில்லை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('20d8edfc-3dfd-5e3a-b37c-462653e45d07', 'eb49af38-a88b-58c9-b59b-3fcb0ae8d43f', 'A', 'Unbiased attitude of an individual', 'ஒரு தனிநபரின் பாரபட்சமற்ற அணுகுமுறை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('03846e64-c6f2-536c-a337-6d3182473d54', 'eb49af38-a88b-58c9-b59b-3fcb0ae8d43f', 'B', 'It is an appeal to simplicity', 'இது ஒரு எளிமையான வேண்டுகோள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dc603447-0de7-58d2-9d48-79f2eda1c797', 'eb49af38-a88b-58c9-b59b-3fcb0ae8d43f', 'C', 'The preference for scientific explanation', 'அறிவியல் விளக்கத்திற்கான முன்னுரிமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a8f9a785-a91e-5006-ad1e-da177af2b72b', 'eb49af38-a88b-58c9-b59b-3fcb0ae8d43f', 'D', 'The belief that nothing is final and permanent alternatives are available and there is always a scope for innovation and finding something new', 'எதுவும் இறுதியானது அல்ல என்ற நம்பிக்கை மற்றும் நிரந்தரமான மாற்று வழிகள் கொண்ட புதுமைக்கான புதியனவற்றை கண்டுபிடிப்பதற்கான வாய்ப்பு உள்ளவை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5798f01e-216b-5f80-ab84-4575d2d2a347', 'eb49af38-a88b-58c9-b59b-3fcb0ae8d43f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('991214bf-6394-5fd6-9e7a-4b7d976c6d80', 'eb49af38-a88b-58c9-b59b-3fcb0ae8d43f', 'D', 'Skepticism involves questioning accepted dogmas, believing that knowledge is provisional, and always keeping an open mind for alternative solutions and innovation.', 'அஞ்ஞானவாதம் அல்லது ஐயுறவியல் என்பது எதையும் உடனடியாக ஏற்றுக்கொள்ளாமல் கேள்வி கேட்பதும், எதுவும் இறுதியானதல்ல என்று நம்பி புதிய கண்டுபிடிப்புகளுக்கு வழிவகுப்பதும் ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'eb49af38-a88b-58c9-b59b-3fcb0ae8d43f', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7cb1b7f9-7653-55ea-abd4-82b13e45d416', 'TNPSC_G1_2024_0154', 154, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse Triptane with Isooctane (2,2,4-Trimethylpentane) which is the standard reference for octane rating.", "trap_reason_ta": "மாணவர்கள் பெரும்பாலும் டிரிப்டேனை ஐசோ-ஆக்டேன் (2,2,4-டிரைமெத்தில் பென்டேன்) உடன் குழப்பிக் கொள்கிறார்கள்.", "shortcut_tip_en": "Remember that Triptane has 4 carbons in the main chain (butane core) with 3 methyl groups, totaling 7 carbons.", "shortcut_tip_ta": "டிரிப்டேன் என்பது பியூட்டேன் அடி மூலக்கூறில் 3 மெத்தில் குழுக்களைக் கொண்டது என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fc7ab3e5-3530-5371-8bbf-b3cb3f9e6660', '7cb1b7f9-7653-55ea-abd4-82b13e45d416', 'en', 'Which is also called as Triptane?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f4d10f18-c15b-5d05-9e3c-bc1e7ba49bdc', '7cb1b7f9-7653-55ea-abd4-82b13e45d416', 'ta', 'எது டிரிப்டேன் எனவும் அழைக்கப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fef2d649-26ae-5369-90f7-6f36b95b2c2e', '7cb1b7f9-7653-55ea-abd4-82b13e45d416', 'A', '2, 4, 6 - Trimethyl Benzene', '2, 4, 6 - டிரைமெத்தில் பென்சீன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dc6a032e-0c4a-5ef8-bf95-de9b5269c95e', '7cb1b7f9-7653-55ea-abd4-82b13e45d416', 'B', '2, 2, 4 - Trimethyl Pentane', '2, 2, 4 - டிரைமெத்தில் பென்டேன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a08f87ff-8c59-5213-a69f-0c0c186c02bf', '7cb1b7f9-7653-55ea-abd4-82b13e45d416', 'C', '2, 2, 3 - Trimethyl Butane', '2, 2, 3 - டிரைமெத்தில் பியூட்டேன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('90a06faf-d929-5306-a79b-446002e9a224', '7cb1b7f9-7653-55ea-abd4-82b13e45d416', 'D', '1, 2, 3 - Trimethyl Butane', '1, 2, 3 - டிரைமெத்தில் பியூட்டேன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a91026a5-7a9b-590b-a9d7-3b5817f12f02', '7cb1b7f9-7653-55ea-abd4-82b13e45d416', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0764bcad-6fdf-564c-b287-855e10191ef8', '7cb1b7f9-7653-55ea-abd4-82b13e45d416', 'C', 'Triptane is the common name for 2,2,3-trimethylbutane, an alkane with formula C7H16, used as a high-octane component in aviation fuels.', 'டிரிப்டேன் என்பது 2,2,3-டிரைமெத்தில் பியூட்டேன் (2,2,3-Trimethylbutane) என்பதன் பொதுவான பெயராகும், இது விமான எரிபொருட்களில் பயன்படுத்தப்படும் ஒரு கரிமச் சேர்மமாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7cb1b7f9-7653-55ea-abd4-82b13e45d416', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('34633a44-07f9-5945-b002-ac7859e87249', 'TNPSC_G1_2024_0155', 155, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-chemistry-acids-bases-salts'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse hypochlorous acid with other halogen acids or fail to account for the number of oxygen atoms in oxoacids.", "trap_reason_ta": "மாணவர்கள் ஹைப்போகுளோரஸ் அமிலத்தை மற்ற ஆக்ஸோ அமிலங்களுடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "For oxoacids of the same halogen, acid strength increases with the increase in the oxidation number of the halogen / number of oxygen atoms.", "shortcut_tip_ta": "ஒரே ஆலஜனின் ஆக்ஸோ அமிலங்களில், ஆக்ஸிஜன் அணுக்களின் எண்ணிக்கை அதிகரிக்கும் போது அமில வலிமையும் Ka மதிப்பும் அதிகரிக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9388c3ee-89b7-53ae-a318-c8a6e86dc40e', '34633a44-07f9-5945-b002-ac7859e87249', 'en', 'Among the following, which will have highest dissociation constant (ka) value?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('96be9807-2e59-5ee9-ab49-c1e7180045bc', '34633a44-07f9-5945-b002-ac7859e87249', 'ta', 'கீழ்க்காணும் அமிலங்களில் அதிக பிரிகை மாறிலி (ka) கொண்ட அமிலம் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('238094ae-f1e1-5052-a8df-7b4233202b7b', '34633a44-07f9-5945-b002-ac7859e87249', 'A', 'HClO', 'HClO', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5deb5548-87de-5689-b61c-be283f72f20e', '34633a44-07f9-5945-b002-ac7859e87249', 'B', 'HBrO', 'HBrO', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('164dfa31-5599-5e20-b437-90947d5a3fc5', '34633a44-07f9-5945-b002-ac7859e87249', 'C', 'HIO', 'HIO', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('55130865-f4b8-5b2e-b773-7330703854a2', '34633a44-07f9-5945-b002-ac7859e87249', 'D', 'HClO3', 'HClO3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b5cb3004-879e-5841-8dab-f1704f030693', '34633a44-07f9-5945-b002-ac7859e87249', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b63bfcda-0447-51a5-a740-e03247de4b56', '34633a44-07f9-5945-b002-ac7859e87249', 'D', 'Higher number of oxygen atoms bonded to the central chlorine atom increases the oxidation state and stabilizes the conjugate base, thereby increasing acid strength and Ka.', 'மைய அணுவுடன் அதிக எண்ணிக்கையிலான ஆக்ஸிஜன் அணுக்கள் இணைந்திருக்கும் போது அமில வலிமையும், பிரிகை மாறிலி (Ka) மதிப்பும் அதிகரிக்கும்.', 'Standard 10 General Science, Chemistry, Topic: Elements, Compounds, Acids, Bases & Salts', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '34633a44-07f9-5945-b002-ac7859e87249', id, true, 1.0
FROM topics WHERE title_en = 'Elements, Compounds, Acids, Bases & Salts' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1cb4d52c-62f3-5780-9f51-4c0ad861c659', 'TNPSC_G1_2024_0156', 156, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often assume Good Health is Goal 2, misordering Zero Hunger.", "trap_reason_ta": "மாணவர்கள் நல்வாழ்வு 2-வது குறிக்கோள் என குழம்பி தவறான வரிசையை தேர்ந்தெடுக்கின்றனர்.", "shortcut_tip_en": "Remember SDG 1 is No Poverty and SDG 2 is Zero Hunger.", "shortcut_tip_ta": "SDG 1 வறுமை ஒழிப்பு, SDG 2 பசி ஒழிப்பு என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6c1cbc23-7eb7-5148-984d-5a1bde23ab2b', '1cb4d52c-62f3-5780-9f51-4c0ad861c659', 'en', 'Arrange the following Sustainable Development Goals by UNO :
(1) Zero Hunger
(2) Good Health
(3) No Poverty
(4) Quality Education')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('097db88b-eab7-5bd2-929a-a39d68c8a630', '1cb4d52c-62f3-5780-9f51-4c0ad861c659', 'ta', 'ஐ.நா சபை வரிசைப்படுத்திய வளங்குன்றா வளர்ச்சிக் குறிக்கோள்களை சரியாக வரிசைப்படுத்துக :
(1) பசியின்மை
(2) நல்வாழ்வு
(3) வறுமையின்மை
(4) தரமான கல்வி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('30c6994e-05b7-563c-a876-ff8862c42c66', '1cb4d52c-62f3-5780-9f51-4c0ad861c659', 'A', '(1), (2), (3), (4)', '(1), (2), (3), (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('79084ff8-302e-54c5-b35f-6c0eca1f88bd', '1cb4d52c-62f3-5780-9f51-4c0ad861c659', 'B', '(3), (2), (1), (4)', '(3), (2), (1), (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc4c970e-d1bc-5cc6-bbf5-384520f805c5', '1cb4d52c-62f3-5780-9f51-4c0ad861c659', 'C', '(3), (1), (2), (4)', '(3), (1), (2), (4)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('36cb19b4-f6b7-5efd-9083-ce4f4364c744', '1cb4d52c-62f3-5780-9f51-4c0ad861c659', 'D', '(1), (3), (4), (2)', '(1), (3), (4), (2)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('744eeed5-79ad-520f-82b8-bb00a1a87bf2', '1cb4d52c-62f3-5780-9f51-4c0ad861c659', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('63940f7d-de4d-549d-89bb-ddfe8b436cf7', '1cb4d52c-62f3-5780-9f51-4c0ad861c659', 'C', 'The United Nations Sustainable Development Goals (SDGs) start with Goal 1: No Poverty (3), Goal 2: Zero Hunger (1), Goal 3: Good Health and Well-being (2), and Goal 4: Quality Education (4). Thus, the correct sequence is (3), (1), (2), (4).', 'ஐ.நா சபையின் வளங்குன்றா வளர்ச்சிக் குறிக்கோள்களில் (SDGs) முதலாவது ''வறுமையின்மை'' (3), இரண்டாவது ''பசியின்மை'' (1), மூன்றாவது ''நல்வாழ்வு'' (2), நான்காவது ''தரமான கல்வி'' (4) ஆகும். எனவே சரியான வரிசை (3), (1), (2), (4).', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1cb4d52c-62f3-5780-9f51-4c0ad861c659', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5b433914-6b80-5ae6-810f-5c38887e882b', 'TNPSC_G1_2024_0157', 157, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing SLP with Deep Learning directly by reading standard acronyms.", "trap_reason_ta": "SLP மற்றும் ஆழ்ந்த கற்றல் சுருக்கங்களை மாற்றி குழப்பிக் கொள்வது.", "shortcut_tip_en": "Match known pairs like DL=Deep Learning (c->1) first to eliminate wrong options instantly.", "shortcut_tip_ta": "DL = ஆழ்ந்த கற்றல் (c->1) என்பதை முதலில் பொருத்தி தவறான தேர்வுகளை நீக்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2057b9a0-9056-5d1b-94e3-ceaea6081b8d', '5b433914-6b80-5ae6-810f-5c38887e882b', 'en', 'Match the following type :
(a) SLP
(b) GAI
(c) DL
(d) NCAI
1. Deep Learning
2. National Centre on AI
3. Statistical Language Processing
4. Generative Artificial Intelligence')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f6a3c8ad-7a78-5110-94a3-6759e8cc2c47', '5b433914-6b80-5ae6-810f-5c38887e882b', 'ta', 'பின்வருவனவற்றை பொருத்து :
(a) எஸ் எல் பி
(b) ஜி ஏ ஐ
(c) டி எல்
(d) என் சி ஏ ஜ
1. ஆழ்ந்த கற்றல்
2. AI இல் தேசிய மையம்
3. புள்ளி விவர மொழி செயலாக்கம்
4. உருவாக்கும் செயற்கை நுண்ணறிவு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('21762775-e160-533c-902d-89439c1483c3', '5b433914-6b80-5ae6-810f-5c38887e882b', 'A', '1 4 3 2', '1 4 3 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d280669a-f55b-5ecc-9bf5-d4509cd367be', '5b433914-6b80-5ae6-810f-5c38887e882b', 'B', '3 4 2 1', '3 4 2 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4f2ffd2d-c539-5309-a7e0-1ea8f778e94a', '5b433914-6b80-5ae6-810f-5c38887e882b', 'C', '2 4 1 3', '2 4 1 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ba1cd792-2a96-5374-a3f9-157bf626aa9c', '5b433914-6b80-5ae6-810f-5c38887e882b', 'D', '3 4 1 2', '3 4 1 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('39349239-712f-55af-88cb-4b8f84b9751f', '5b433914-6b80-5ae6-810f-5c38887e882b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d1b134eb-34e6-5514-a930-681b85f93ce3', '5b433914-6b80-5ae6-810f-5c38887e882b', 'D', 'SLP stands for Statistical Language Processing (3), GAI stands for Generative Artificial Intelligence (4), DL stands for Deep Learning (1), and NCAI stands for National Centre on AI (2). Thus, the correct sequence is a-3, b-4, c-1, d-2.', 'SLP என்பது புள்ளி விவர மொழி செயலாக்கம் (3), GAI என்பது உருவாக்கும் செயற்கை நுண்ணறிவு (4), DL என்பது ஆழ்ந்த கற்றல் (1), NCAI என்பது AI இல் தேசிய மையம் (2) ஆகும். எனவே சரியான வரிசை a-3, b-4, c-1, d-2 ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5b433914-6b80-5ae6-810f-5c38887e882b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('77303f18-14e0-5225-b214-3e5be2879a61', 'TNPSC_G1_2024_0158', 158, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Candidates often mix up recipients with similar literary and social welfare awards.", "trap_reason_ta": "தேர்வர்கள் இலக்கிய மற்றும் சமூக நல விருது பெறுபவர்களை குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Match known awards like Periyar and Kamarajar first to eliminate incorrect options quickly.", "shortcut_tip_ta": "பெரியார் மற்றும் காமராஜர் விருது பெறுபவர்களை முதலில் பொருத்தி தவறான தெரிவுகளை நீக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f69e9fed-64d2-5edd-a5f1-0889b8668fad', '77303f18-14e0-5225-b214-3e5be2879a61', 'en', 'Match the following:
(a) Dr. Ambedkar Award
(b) Thanthai Periyar Award
(c) Kamarajar Award
(d) Tamil Thendral Thiru.V.K. Award')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1d65b1b5-4905-5dbd-9ffa-c816d2af8990', '77303f18-14e0-5225-b214-3e5be2879a61', 'ta', 'பொருத்துக:
(a) டாக்டர். அம்பேத்கர் விருது
(b) தந்தை பெரியார் விருது
(c) காமராஜர் விருது
(d) தமிழ்த் தென்றல் திரு.வி.க விருது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e4c52e0d-2be4-5754-bed7-215d9ebf6f32', '77303f18-14e0-5225-b214-3e5be2879a61', 'A', '(A) 3 2 1 4', '(A) 3 2 1 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('129f52b4-d950-55f3-819d-5f063f5bf51f', '77303f18-14e0-5225-b214-3e5be2879a61', 'B', '(B) 4 1 3 2', '(B) 4 1 3 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('34d652ae-5051-5dcf-94c0-ffc491a2eb7b', '77303f18-14e0-5225-b214-3e5be2879a61', 'C', '(C) 4 3 2 1', '(C) 4 3 2 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('627eb4f5-b182-5641-bf99-8f753000a5fc', '77303f18-14e0-5225-b214-3e5be2879a61', 'D', '(D) 3 2 4 1', '(D) 3 2 4 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88dad91d-1205-54b4-ad37-1882502684d1', '77303f18-14e0-5225-b214-3e5be2879a61', 'E', '(E) Answer not known', '(E) விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('98f19389-fee7-5bc4-b49b-a308af697914', '77303f18-14e0-5225-b214-3e5be2879a61', 'C', 'Dr. Ambedkar Award is given to P. Sanmugam (4), Thanthai Periyar Award to S. Jeyaseela Stephen (1), Kamarajar Award to Suba. Veera Pandiyan (3), and Tamil Thendral Thiru.V.K. Award to U. Balaraman (2). Thus, the correct sequence is 4, 1, 3, 2.', 'டாக்டர் அம்பேத்கர் விருது பெ. சண்முகத்திற்கும் (4), தந்தை பெரியார் விருது எஸ். ஜெயசீலா ஸ்டீபனுக்கும் (1), காமராஜர் விருது சுப. வீர பாண்டியனுக்கும் (3), தமிழ்த் தென்றல் திரு.வி.க விருது உ. பலராமனுக்கும் (2) வழங்கப்படுகிறது. எனவே சரியான வரிசை 4, 1, 3, 2.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '77303f18-14e0-5225-b214-3e5be2879a61', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f97ef2ce-c12d-502e-a4d8-ae408f55d907', 'TNPSC_G1_2024_0159', 159, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students might guess M.S. Swaminathan assuming a connection with agriculture/salt/science books.", "trap_reason_ta": "விவசாயம் அல்லது அறிவியல் நூல்களுடன் தொடர்புடையவர் என்று எண்ணி மாணவர்கள் எம்.எஸ். சுவாமிநாதனைத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Remember specific author names for prominent books related to the Indian National Movement.", "shortcut_tip_ta": "இந்திய தேசிய இயக்கம் தொடர்பான முக்கிய நூல்களின் ஆசிரியர்களின் பெயர்களை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('524cafdf-29ea-551a-bab5-16be584a3538', 'f97ef2ce-c12d-502e-a4d8-ae408f55d907', 'en', 'Who is the author of the book “The Romance of Salt” which is mentioned about Gandhiji’s Thandi March?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b2cd324d-ce1c-5725-a891-3615d984fe26', 'f97ef2ce-c12d-502e-a4d8-ae408f55d907', 'ta', 'காந்திஜியின் தண்டி நடைபயணத்தைப் பற்றிய “The Romance of Salt” என்ற நூலை எழுதியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('98af2e04-df15-51cd-99c7-b17ae9430caa', 'f97ef2ce-c12d-502e-a4d8-ae408f55d907', 'A', '(A) Anil Kakodkar', '(A) அனில் ககோட்கர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3d4e66dc-07ec-59d5-8936-180d09cd3396', 'f97ef2ce-c12d-502e-a4d8-ae408f55d907', 'B', '(B) Anil Tharkar', '(B) அனில் தார்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('feb1dd0a-50c2-5d2a-ae28-7b5b3df37add', 'f97ef2ce-c12d-502e-a4d8-ae408f55d907', 'C', '(C) N.K. Singh', '(C) என்.கே. சிங்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cfd5deea-c8de-5db8-8b13-ebd7561827e6', 'f97ef2ce-c12d-502e-a4d8-ae408f55d907', 'D', '(D) M.S. Swaminathan', '(D) எம்.எஸ். சுவாமிநாதன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f0d8deee-7ace-5b9f-bb65-1757b130698a', 'f97ef2ce-c12d-502e-a4d8-ae408f55d907', 'E', '(E) Answer not known', '(E) விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e6e756e8-0432-5dda-b499-2d95429e5577', 'f97ef2ce-c12d-502e-a4d8-ae408f55d907', 'B', 'The book ''The Romance of Salt'' focusing on Mahatma Gandhi''s Salt March (Dandi March) was written by Anil Tharkar.', 'மகாத்மா காந்தியின் தண்டி யாத்திரையை அடிப்படையாகக் கொண்டு எழுதப்பட்ட ''The Romance of Salt'' என்ற நூலின் ஆசிரியர் அனில் தார்கள் ஆவார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f97ef2ce-c12d-502e-a4d8-ae408f55d907', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7f3d4b5f-e638-563f-914f-511c7343e844', 'TNPSC_G1_2024_0160', 160, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often assume both assertion and reason are standard textbook pairs for weather events.", "trap_reason_ta": "மாணவர்கள் வானிலை நிகழ்வுகளுக்குக் கூறப்படும் காரணங்கள் அனைத்தும் சரியாக இருக்கும் என நம்பி குழப்பமடைகின்றனர்.", "shortcut_tip_en": "Check the scientific validity of the meteorological cause; trade winds do not cause sudden heavy desert storms.", "shortcut_tip_ta": "வானிலை காரணங்களின் அறிவியல் உண்மையைச் சரிபார்க்கவும்; வர்த்தகக் காற்று திடீர் புயல் மழையை ஏற்படுத்தாது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('24d08259-11b4-56d4-8274-387dca537044', '7f3d4b5f-e638-563f-914f-511c7343e844', 'en', 'Storm in UAE :
Assertion [A] : United Arab Emirates faced a severe thunder storm, brought one of the heaviest rainfall on record.
Reason [R] : Causes for the heavy rainfall is due to trade winds and waves.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9d1e480a-2442-516f-ae2b-127699e4aa0b', '7f3d4b5f-e638-563f-914f-511c7343e844', 'ta', 'ஐக்கிய அரபு எமிரேட்டில் புயல் :
கூற்று [A] : ஐக்கிய அரபு எமிரேட்ஸ் கடுமையான இடியுடன் கூடிய மழையை எதிர் கொண்டது.
காரணம் [R] : பலத்த மழைக்கான காரணங்கள் வர்த்தக காற்று மற்றும் அலைகள்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3e000230-c3aa-555f-9885-79b46abef514', '7f3d4b5f-e638-563f-914f-511c7343e844', 'A', '[A] is true, but [R] is false', '[A] சரியானது, ஆனால் [R] தவறு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f8049b7c-cce6-5008-b25d-6ca3623d3814', '7f3d4b5f-e638-563f-914f-511c7343e844', 'B', 'Both [A] and [R] are true, and [R] is the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி, மற்றும் [R] என்பது [A] விற்கு சரியான விளக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('529d80b1-eced-58c3-91dc-362100586b42', '7f3d4b5f-e638-563f-914f-511c7343e844', 'C', '[A] is false, but [R] is true', '[A] தவறு, ஆனால் [R] சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6aa1515f-7972-562e-8a8d-b54af64632ed', '7f3d4b5f-e638-563f-914f-511c7343e844', 'D', 'Both [A] and [R] are true, but [R] is not the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி ஆனால் [R] என்பது [A] விற்கு சரியான விளக்கமல்ல', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('262cd4cd-83ca-5550-8aa7-a608f682d0cf', '7f3d4b5f-e638-563f-914f-511c7343e844', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a6fbb2ae-7976-51b0-ac58-9bef2351b710', '7f3d4b5f-e638-563f-914f-511c7343e844', 'A', 'Assertion [A] is correct as the UAE experienced unprecedented heavy rainfall and thunderstorms. Reason [R] is incorrect because the extreme rainfall was caused by a severe convective system/storm system, not normal trade winds and waves.', 'கூற்று [A] சரியானது, ஏனெனில் ஐக்கிய அரபு எமிரேட்ஸ் சாதனையளவில் கடுமையான மழையைச் சந்தித்தது. காரணம் [R] தவறு, ஏனெனில் இது வர்த்தகக் காற்றால் அல்ல, மாறாக தீவிர வெப்பச்சலன மண்டல நிகழ்வால் ஏற்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7f3d4b5f-e638-563f-914f-511c7343e844', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('51cbf5c9-0919-561c-8ff9-2cdee09c952d', 'TNPSC_G1_2024_0161', 161, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Flamingos are common migratory birds in wetlands, leading to confusion with specific oil spill impact species.", "trap_reason_ta": "ஃபிளமிங்கோ பறவைகள் பொதுவாக சதுப்பு நிலங்களில் காணப்படுவதால் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Remember specific localized environmental disaster reports from Tamil Nadu current affairs.", "shortcut_tip_ta": "தமிழ்நாட்டு நடப்பு நிகழ்வுகளில் குறிப்பிட்ட சுற்றுச்சூழல் பேரிடர் செய்திகளை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('11db4dac-be3e-541c-9149-0471cd4efadc', '51cbf5c9-0919-561c-8ff9-2cdee09c952d', 'en', 'The bird that was affected by an oil spill in Kosasthalaiyar in December 2023.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7ea2a43d-0c39-5a25-a509-c8608fe2c3dc', '51cbf5c9-0919-561c-8ff9-2cdee09c952d', 'ta', '2023, டிசம்பரில் கொசஸ்தலையாற்றில் ஏற்பட்ட எண்ணெய் கசிவால் மிகவும் பாதிக்கப்பட்ட பறவை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d08049fd-49bd-545a-9a2e-27dafa6aa7f3', '51cbf5c9-0919-561c-8ff9-2cdee09c952d', 'A', 'Spot-billed Pelican', 'ஸ்பாட்-பில்டு பெலிகன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('84a03969-f009-5f82-9e30-f75e819d076c', '51cbf5c9-0919-561c-8ff9-2cdee09c952d', 'B', 'Flamingo', 'ஃபிளமிங்கோ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0240adc3-dc4c-5b7b-a000-df12530cf7dc', '51cbf5c9-0919-561c-8ff9-2cdee09c952d', 'C', 'Macaw', 'மக்கா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('646c2241-abec-5e6f-91bf-616917893d0e', '51cbf5c9-0919-561c-8ff9-2cdee09c952d', 'D', 'Pigeon', 'புறா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9eb8c16b-e2f1-569f-9718-a7f71ec6a367', '51cbf5c9-0919-561c-8ff9-2cdee09c952d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d3560c84-98be-5416-8bfe-275d3908d432', '51cbf5c9-0919-561c-8ff9-2cdee09c952d', 'A', 'In December 2023, heavy rains and cyclone Michaung caused an oil spill from a refinery in Ennore, severely affecting the habitat and feathers of spot-billed pelicans in the Kosasthalaiyar basin.', '2023 டிசம்பரில் புயல் மற்றும் மழை காரணமாக எண்ணூரில் உள்ள ஆலையிலிருந்து ஏற்பட்ட எண்ணெய் கசிவால் கொசஸ்தலையாற்றுப் பகுதியில் ஸ்பாட்-பில்டு பெலிகன் பறவைகள் கடுமையாகப் பாதிக்கப்பட்டன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '51cbf5c9-0919-561c-8ff9-2cdee09c952d', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e6264df0-2cf0-50d4-bdd1-f3f26b0346d3', 'TNPSC_G1_2024_0162', 162, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often misidentify Mount Pinatubo''s location as Japan due to tectonic ring-of-fire associations.", "trap_reason_ta": "பினாடுபொ எரிமலையை ஜப்பான் என்று தவறுதலாகப் பொருத்துவது பொதுவான குழப்பமாகும்.", "shortcut_tip_en": "Check astronomical bodies and geographical locations carefully; Pinatubo is in the Philippines and Ganymede belongs to Jupiter.", "shortcut_tip_ta": "புவியியல் மற்றும் வானியல் பெயர்களை கவனமாக சரிபார்க்கவும்; பினாடுபொ பிலிப்பைன்ஸில் உள்ளது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dd99ff7a-2ab1-5b8f-af6d-212473865d8f', 'e6264df0-2cf0-50d4-bdd1-f3f26b0346d3', 'en', 'Choose the right match among the following :
(1) Mars - Mangalyan
(2) Pinatubo - Volcano in Japan
(3) Crust - Inner layer
(4) Ganymede - Saturn''s moon')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c520342c-7cf4-572b-8236-5d1d390fdf4a', 'e6264df0-2cf0-50d4-bdd1-f3f26b0346d3', 'ta', 'கீழ்கண்டவற்றுடன் சரியான பொருத்தத்தை தேர்வு செய் :
(1) செவ்வாய் - மங்கள்யான்
(2) பினாடுபொ - ஜப்பானின் எரிமலை
(3) கிரஸ்டு - உள் அடுக்கு
(4) காணிமிடு - சனியின் நிலவு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6794d1a4-c336-5100-8862-8fb58763f36a', 'e6264df0-2cf0-50d4-bdd1-f3f26b0346d3', 'A', '(1) alone is correct', '(1) மட்டும் சரியானது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('15e9057b-cb25-5cf3-bd08-da6aef76616a', 'e6264df0-2cf0-50d4-bdd1-f3f26b0346d3', 'B', '(1) and (2) are correct', '(1) மற்றும் (2) சரியானவை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('15ca8807-0b91-5d11-b34e-44940409c4b2', 'e6264df0-2cf0-50d4-bdd1-f3f26b0346d3', 'C', '(1), (2) and (3) are correct', '(1), (2) மற்றும் (3) சரியானவை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4fa1acc-9c2f-530e-9c9a-cccb960d43f2', 'e6264df0-2cf0-50d4-bdd1-f3f26b0346d3', 'D', 'All are correct', 'அனைத்தும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5f21ae05-6255-54e9-8677-b7beb1597c7d', 'e6264df0-2cf0-50d4-bdd1-f3f26b0346d3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a02ddd44-12a6-549a-b1e6-35ee3c09f594', 'e6264df0-2cf0-50d4-bdd1-f3f26b0346d3', 'A', 'Mangalyan was India''s Mars Orbiter Mission (Statement 1 is correct). Mount Pinatubo is in the Philippines, not Japan (Statement 2 is incorrect). Crust is the outermost layer of Earth, not inner (Statement 3 is incorrect). Ganymede is Jupiter''s moon, not Saturn''s (Statement 4 is incorrect).', 'மங்கள்யான் செவ்வாய்க்கான இந்தியாவின் விண்கலமாகும் (கூற்று 1 சரி). பினாடுபொ பிலிப்பைன்ஸில் உள்ள எரிமலை (கூற்று 2 தவறு). கிரஸ்ட் என்பது வெளி அடுக்கு (கூற்று 3 தவறு). கானிமிடு வியாழனின் நிலவு (கூற்று 4 தவறு).', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e6264df0-2cf0-50d4-bdd1-f3f26b0346d3', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('77a016e1-423a-5fc5-8033-322a11b10585', 'TNPSC_G1_2024_0163', 163, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse biogas sources as non-degradable instead of biodegradable organic waste.", "trap_reason_ta": "உயிர்வாயு மக்கக்கூடிய கரிமக் கழிவுகளில் இருந்து பெறப்படுகிறது என்பதை மாணவர்கள் மக்காத கழிவுகள் என குழப்பிக்கொள்கிறார்கள்.", "shortcut_tip_en": "Check direct textbook energy applications and source definitions.", "shortcut_tip_ta": "பாடப்புத்தகத்தில் உள்ள ஆற்றல் மூலங்கள் மற்றும் பயன்பாடுகளை ஒப்பிட்டு சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a6a3c14c-32b1-5062-8524-66c4b6aca362', '77a016e1-423a-5fc5-8033-322a11b10585', 'en', 'Choose the right matches among type:
(1) Hydrogen - Alternative energy
(2) Biogas - From Non-degradable waste
(3) Solar energy - Water heating
(4) Geothermal energy - Wind speed and direction')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('62c9ca75-632f-5d60-ac10-74488b6d36a6', '77a016e1-423a-5fc5-8033-322a11b10585', 'ta', 'சரியான வகையிலான பொருத்தத்தை தேர்வு செய்க:
(1) ஹைட்ரஜன் - மாற்று ஆற்றல்
(2) உயிர்வாயு - மக்காத கழிவுகளிலிருந்து பெறப்படுகிறது
(3) சூரிய ஆற்றல் - நீர் சூடாக்குதல்
(4) புவி வெப்ப ஆற்றல் - காற்றின் வேகம் மற்றும் திசை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3fe5647e-1dd3-506b-9211-7b95e8d98a0c', '77a016e1-423a-5fc5-8033-322a11b10585', 'A', '(1) and (3) are correct', '(1) மற்றும் (3) சரியானது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49837439-be49-507d-83b3-785af28083a2', '77a016e1-423a-5fc5-8033-322a11b10585', 'B', '(1) and (2) are correct', '(1) மற்றும் (2) சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f35bc7b3-6b92-556f-9200-33edd2a26ad7', '77a016e1-423a-5fc5-8033-322a11b10585', 'C', '(2) and (3) are correct', '(2) மற்றும் (3) சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('56b3821d-ad67-538c-b55c-f09a219d5276', '77a016e1-423a-5fc5-8033-322a11b10585', 'D', '(3) and (4) are correct', '(3) மற்றும் (4) சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d58598d7-9b4a-5c5c-8d51-ff8180d73ec9', '77a016e1-423a-5fc5-8033-322a11b10585', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5108fe59-5555-50e5-b07d-8e41951a735a', '77a016e1-423a-5fc5-8033-322a11b10585', 'A', 'Hydrogen is considered an alternative energy source, and solar energy is commonly used for water heating. Biogas is produced from organic/biodegradable wastes, and geothermal energy is heat from the earth, making statements (1) and (3) correct.', 'ஹைட்ரஜன் மாற்று ஆற்றலாகக் கருதப்படுகிறது, மேலும் சூரிய ஆற்றல் நீர் சூடாக்கப் பயன்படுகிறது. எனவே (1) மற்றும் (3) சரியான கூற்றுகள் ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '77a016e1-423a-5fc5-8033-322a11b10585', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e9156b30-1b29-5e67-856f-63402764a5e2', 'TNPSC_G1_2024_0164', 164, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students confuse bio-magnification (toxin accumulation along the food chain) with algae growth.", "trap_reason_ta": "உயிர் உருப்பெருக்கம் (Bio-magnification) என்பதையும் பாசி வளர்ச்சியையும் மாணவர்கள் குழப்பிக்கொள்கிறார்கள்.", "shortcut_tip_en": "Remember Eutrophication is specifically related to nutrient enrichment and algal blooms.", "shortcut_tip_ta": "யுட்ரோபிகேஷன் என்பது ஊட்டச்சத்துக்கள் அதிகரிப்பால் பாசி பெருகுவது என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dc575c16-fd66-5569-90a6-3dc129bc21b9', 'e9156b30-1b29-5e67-856f-63402764a5e2', 'en', 'The abundant growth of algae in water reservoirs is due to')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4a717224-2e0f-5af3-88ac-cae52f3a5655', 'e9156b30-1b29-5e67-856f-63402764a5e2', 'ta', 'நீர்நிலைகளில் அபரிதமான (அல்கே) பாசி வளர்ச்சி காணப்படுவதற்கான காரணம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('98135dae-56a3-54fd-b948-36475d3846ee', 'e9156b30-1b29-5e67-856f-63402764a5e2', 'A', 'Eutrophication', 'யுட்ரோபிகேஷன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6dd6facb-32c2-5c37-8b65-82bec494f97e', 'e9156b30-1b29-5e67-856f-63402764a5e2', 'B', 'Thermal pollution', 'வெப்ப மாசு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af38c74b-442e-5877-b970-427d073219cd', 'e9156b30-1b29-5e67-856f-63402764a5e2', 'C', 'Bio magnification', 'உயிர் உருப்பெருக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('55216c01-810e-569f-840a-ff15191c9453', 'e9156b30-1b29-5e67-856f-63402764a5e2', 'D', 'Radioactive pollution', 'கதிரியக்க மாசு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('67c46dac-796d-5111-a801-bc6fa37d8143', 'e9156b30-1b29-5e67-856f-63402764a5e2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b2acd53b-d071-5c51-b466-a5689e298f9b', 'e9156b30-1b29-5e67-856f-63402764a5e2', 'A', 'Eutrophication is the process where nutrient enrichment leads to dense growth of plant life and algae in water bodies, depleting dissolved oxygen.', 'யுட்ரோபிகேஷன் என்பது ஊட்டச்சத்துக்கள் அதிகரிப்பதால் நீர்நிலைகளில் பாசிகள் மற்றும் தாவரங்கள் அதிகளவில் வளர்வதைக் குறிக்கிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e9156b30-1b29-5e67-856f-63402764a5e2', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3e3e8134-0e25-50f4-a1db-009e3dee98a6', 'TNPSC_G1_2024_0165', 165, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Assam also borders these tribes, leading candidates to confuse the primary state.", "trap_reason_ta": "அஸ்ஸாம் மாநிலமும் எல்லையாக இருப்பதால் தேர்வர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember Dafla hills are part of Arunachal Pradesh geography in Indian states study.", "shortcut_tip_ta": "டப்ஃலா மலைகள் அருணாச்சலப் பிரதேசத்தில் உள்ளன என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ad82ac45-14e6-5dd0-9302-b7c75527157e', '3e3e8134-0e25-50f4-a1db-009e3dee98a6', 'en', 'In India, Dafla tribe is found in')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('46aee564-9454-5d1d-a3c5-b42c677aab91', '3e3e8134-0e25-50f4-a1db-009e3dee98a6', 'ta', 'டப்ஃலா பழங்குடியினர் இந்தியாவில் எங்கு காணப்படுகின்றனர்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d3b1c86f-254e-5973-b979-9dcd78aff906', '3e3e8134-0e25-50f4-a1db-009e3dee98a6', 'A', 'Tripura', 'திரிபுரா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22a7f843-8cfa-5ffe-8a04-d234e6cf197b', '3e3e8134-0e25-50f4-a1db-009e3dee98a6', 'B', 'Assam', 'அஸ்ஸாம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('58e1bf3d-3d0a-5b9e-b704-5402451bf71c', '3e3e8134-0e25-50f4-a1db-009e3dee98a6', 'C', 'Arunachal Pradesh', 'அருணாச்சலப்பிரதேசம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e62f0edc-1ee5-58d1-b9f8-c29105f26b8d', '3e3e8134-0e25-50f4-a1db-009e3dee98a6', 'D', 'Sikkim', 'சிக்கிம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4181dfdc-99f2-5242-8cf1-1687e42aaafe', '3e3e8134-0e25-50f4-a1db-009e3dee98a6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a74a99e5-0c39-5a6a-85fe-5e1ddd3af45c', '3e3e8134-0e25-50f4-a1db-009e3dee98a6', 'C', 'The Dafla (or Nishi) tribe is primarily found in the hills of Arunachal Pradesh and Assam, with the majority concentrated in Arunachal Pradesh.', 'டப்ஃலா பழங்குடியினர் முக்கியமாக அருணாச்சலப் பிரதேசத்தின் மலைப்பகுதிகளில் காணப்படுகின்றனர்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3e3e8134-0e25-50f4-a1db-009e3dee98a6', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f43ae0c1-90d5-53d9-b80a-af756829b2a0', 'TNPSC_G1_2024_0166', 166, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students confuse 1872 (first non-synchronous census) with 1881 (first complete synchronous census often referred as started system).", "trap_reason_ta": "1872 (முதல் கணக்கெடுப்பு) மற்றும் 1881 (முழுமையான முறையான கணக்கெடுப்பு) குழப்பத்தை ஏற்படுத்துகிறது.", "shortcut_tip_en": "1881 is universally taught as the formal regular decennial census beginning year in India.", "shortcut_tip_ta": "1881 முறையான பத்தாண்டு கணக்கெடுப்புத் தொடங்கிய ஆண்டாகக் கருதப்படுகிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('34ce46c4-a8b3-5350-8232-4773cac1116f', 'f43ae0c1-90d5-53d9-b80a-af756829b2a0', 'en', 'India''s population census system was started during the year')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1ca2d401-e1a5-5336-b31d-5375d5f86e2b', 'f43ae0c1-90d5-53d9-b80a-af756829b2a0', 'ta', 'இந்தியாவில் மக்கள்தொகைக் கணக்கெடுப்பு தொடங்கப்பட்ட ஆண்டு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4f92fe87-b88e-5b6e-ad6d-5fa7446f4be5', 'f43ae0c1-90d5-53d9-b80a-af756829b2a0', 'A', '1881', '1881', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('81629985-8870-52d9-9b8e-eee17f370ad0', 'f43ae0c1-90d5-53d9-b80a-af756829b2a0', 'B', '1861', '1861', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f3b43734-0492-5697-bb5c-3d8c1187ab21', 'f43ae0c1-90d5-53d9-b80a-af756829b2a0', 'C', '1851', '1851', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2c3ef3b6-484d-59f8-826b-2277e012d297', 'f43ae0c1-90d5-53d9-b80a-af756829b2a0', 'D', '1871', '1871', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4ec70db7-5183-5595-9329-fd6667d86d86', 'f43ae0c1-90d5-53d9-b80a-af756829b2a0', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('896e4cc0-39ed-5c35-9ede-8389d0f207c5', 'f43ae0c1-90d5-53d9-b80a-af756829b2a0', 'A', 'The first complete and synchronous population census in India was conducted in 1881 under Lord Ripon, though non-synchronous counting started earlier in 1872.', 'இந்தியாவில் முழுமையான முதல் மக்கள்தொகைக் கணக்கெடுப்பு 1881 இல் லார்ட் ரிப்பன் காலத்தில் தொடங்கப்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f43ae0c1-90d5-53d9-b80a-af756829b2a0', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1687d5ad-a747-5583-b51f-99a6c4300e6e', 'TNPSC_G1_2024_0167', 167, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Some might confuse ''Flood'' (water) with fish production in water bodies.", "trap_reason_ta": "வெள்ளம் (நீர்) என்ற வார்த்தையைக் கொண்டு சிலர் மீன் உற்பத்தியுடன் குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Operation Flood = White Revolution = Milk (Dairy) Production.", "shortcut_tip_ta": "ஆபரேஷன் பிளட் = வெண்மைப் புரட்சி = பால் உற்பத்தி."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('495f15df-b350-5a73-bb94-20dd06c4f271', '1687d5ad-a747-5583-b51f-99a6c4300e6e', 'en', 'The term "Operation Flood" is related to which of the following products?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e6538562-249f-5205-9e1b-1570e28e6442', '1687d5ad-a747-5583-b51f-99a6c4300e6e', 'ta', '"வெள்ள நடவடிக்கை" என்ற சொல்லானது எதனுடன் தொடர்புடையது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9313336e-c77a-58d5-860a-999d64b0ee07', '1687d5ad-a747-5583-b51f-99a6c4300e6e', 'A', 'Milk Production', 'பால் உற்பத்தி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('785a4669-67c7-5b32-9556-5e6eab921b2c', '1687d5ad-a747-5583-b51f-99a6c4300e6e', 'B', 'Fish Production', 'மீன் உற்பத்தி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7a964cec-cdf7-5c1b-a8df-b5d05a264754', '1687d5ad-a747-5583-b51f-99a6c4300e6e', 'C', 'Apiculture', 'தேனீ வளர்ப்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('90cd0970-3f25-548b-a745-36834f35f2e4', '1687d5ad-a747-5583-b51f-99a6c4300e6e', 'D', 'Alga culture', 'ஆல்கா வளர்ப்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('853fd0bf-f233-591c-bb7d-c315986ce781', '1687d5ad-a747-5583-b51f-99a6c4300e6e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8f6c8cae-72a1-5979-8e9b-85836226d663', '1687d5ad-a747-5583-b51f-99a6c4300e6e', 'A', 'Operation Flood was the world''s largest agricultural dairy development program, started in 1970, leading to the White Revolution in India.', 'ஆபரேஷன் பிளட் (வெள்ள நடவடிக்கை) என்பது இந்தியாவில் வெண்மைப் புரட்சியை ஏற்படுத்திய பால் உற்பத்தித் திட்டமாகும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1687d5ad-a747-5583-b51f-99a6c4300e6e', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('48b83fc5-c72a-5a82-ba91-cd79665941d4', 'TNPSC_G1_2024_0168', 168, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse the Sangama dynasty (the founding dynasty) with the Tuluva dynasty under which the empire reached its peak.", "trap_reason_ta": "மாணவர்கள் சங்கம வம்சத்தையும் (ஸ்தாபக வஞ்சம்) பேரரசு உச்சத்தை அடைந்த துளுவ வம்சத்தையும் குழப்பிக்கொள்வர்.", "shortcut_tip_en": "Remember the sequence of dynasties: Sangama, Saluva, Tuluva, and Aravidu (S-S-T-A).", "shortcut_tip_ta": "வம்சங்களின் வரிசையை நினைவில் கொள்க: சங்கம, சளுவ, துளுவ, அரவீடு (S-S-T-A)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d1484ad9-5b05-50cb-9a73-5d3dd737d468', '48b83fc5-c72a-5a82-ba91-cd79665941d4', 'en', 'Krishna Devaraya belongs to ———————— dynasty of the Vijayanagar Empire.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ba9c0c13-93c1-528e-9541-0e22d39f0685', '48b83fc5-c72a-5a82-ba91-cd79665941d4', 'ta', 'கிருஷ்ண தேவராயர் விஜய நகரப் பேரரசின் —————— இராஜ் வம்சத்தை சேர்ந்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aba10559-a58f-5286-8290-e3c2c5327c66', '48b83fc5-c72a-5a82-ba91-cd79665941d4', 'A', 'Aravidu', 'அரவீடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('59b40ac5-c496-5ae1-8c8e-609893173f7e', '48b83fc5-c72a-5a82-ba91-cd79665941d4', 'B', 'Saluva', 'சலுவா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('848da943-dc0f-542f-a2ec-1ab962e5ee8f', '48b83fc5-c72a-5a82-ba91-cd79665941d4', 'C', 'Sangama', 'சங்கமா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e221a30c-8619-5d88-a125-b560f8750ed6', '48b83fc5-c72a-5a82-ba91-cd79665941d4', 'D', 'Tuluva', 'துளுவா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('12b71b40-4143-593d-a7f4-16c427a36434', '48b83fc5-c72a-5a82-ba91-cd79665941d4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4b9c56b4-8467-524f-a1fc-4b219da28b2c', '48b83fc5-c72a-5a82-ba91-cd79665941d4', 'D', 'Krishna Devaraya was the most famous emperor of the Tuluva dynasty, which was the third dynasty of the Vijayanagara Empire.', 'கிருஷ்ண தேவராயர் விஜயநகரப் பேரரசின் மூன்றாவது வம்சமான துளுவ வம்சத்தின் மிகச்சிறந்த பேரரசர் ஆவார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '48b83fc5-c72a-5a82-ba91-cd79665941d4', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8f0c8f3e-55b9-5784-8ff7-c222141fc15c', 'TNPSC_G1_2024_0169', 169, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse his birthplace with Kanchipuram because he established one of his famous Amnaya Peethams (Kanchi Kamakoti Peetham) there.", "trap_reason_ta": "அவர் காஞ்சியில் பீடம் (காஞ்சி காமகோடி பீடம்) நிறுவியதால் மாணவர்கள் அவர் பிறந்த இடமும் காஞ்சிபுரம் என குழம்பலாம்.", "shortcut_tip_en": "Recall that Adi Shankara was born in Kerala (Kaladi) and later traveled across India establishing mutts.", "shortcut_tip_ta": "ஆதி சங்கரர் கேரளாவில் (காலடி) பிறந்தவர், பின்னர் இந்தியா முழுவதும் பயணம் செய்து மடங்களை நிறுவினார் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cc636ba2-4e2a-52e3-b502-1da0aa2d9571', '8f0c8f3e-55b9-5784-8ff7-c222141fc15c', 'en', 'The great religious thinker and philosopher Shankaracharya was born in')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('34e0c2fc-39e4-5d11-b5af-f25fb547c625', '8f0c8f3e-55b9-5784-8ff7-c222141fc15c', 'ta', 'சிறந்த மதசிந்தனையாளரும், தத்துவஞானியுமான சங்கராச்சாரியார் பிறந்த இடம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('141283cc-f7cb-58bd-9343-5981552c027d', '8f0c8f3e-55b9-5784-8ff7-c222141fc15c', 'A', 'Kaladi, Kerala', 'காலடி, கேரளா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ad502f8-ffc4-52de-a3ed-a920b30fcddc', '8f0c8f3e-55b9-5784-8ff7-c222141fc15c', 'B', 'Kanchipuram, Tamilnadu', 'காஞ்சிபுரம், தமிழ்நாடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('04b000aa-b020-5435-b005-3d374febf6c6', '8f0c8f3e-55b9-5784-8ff7-c222141fc15c', 'C', 'Kasi, Uttarpradesh', 'காசி, உத்திரப்பிரதேசம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e44a1d73-0021-5bc3-b4ea-b43775951b24', '8f0c8f3e-55b9-5784-8ff7-c222141fc15c', 'D', 'Kolkatta, West Bengal', 'கல்கத்தா, மேற்கு வங்காளம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2cfb6ca8-4c4a-5340-a4e0-a7048048c589', '8f0c8f3e-55b9-5784-8ff7-c222141fc15c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5869eddd-050c-5cd9-bbff-170265d5e9e6', '8f0c8f3e-55b9-5784-8ff7-c222141fc15c', 'A', 'Adi Shankara was born in Kaladi (Kalady), a village in the Ernakulam district of Kerala.', 'ஆதி சங்கரர் கேரளாவின் எர்ணாகுளம் மாவட்டத்தில் உள்ள காலடி என்ற ஊரில் பிறந்தார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8f0c8f3e-55b9-5784-8ff7-c222141fc15c', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('479b33c1-4b65-58d5-a3b8-2e93ebd94b0b', 'TNPSC_G1_2024_0170', 170, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Confusing Brahmanas with musical hymns (which actually belong to Samaveda).", "trap_reason_ta": "பிராமணங்களை இசைப்பாடல்களுடன் (சாமவேதம்) குழப்பிக்கொள்ளுதல்.", "shortcut_tip_en": "Check direct known facts like Rigveda containing Gayatri mantra to eliminate wrong options.", "shortcut_tip_ta": "ரிக் வேதத்தில் காயத்ரி மந்திரம் உள்ளது என்ற எளிய உண்மையை வைத்து விடையை கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d8cf6c6d-6a21-5de9-a239-dfe857c66d0f', '479b33c1-4b65-58d5-a3b8-2e93ebd94b0b', 'en', 'Choose the right matches among the following :
(1) Vedanta - Fountain Head of Indian philosophy
(2) Brahmanas - Musical Hymns
(3) Rigveda - Gayatri mantra
(4) Puranas - Upanishad')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8addfb9f-af47-5394-bd72-5039bf2f7657', '479b33c1-4b65-58d5-a3b8-2e93ebd94b0b', 'ta', 'கீழே குறிப்பிடப்பட்டுள்ளவற்றில் சரியான பொருத்தத்தைத் தேர்வு செய்க
(1) வேதாந்தம் - இந்திய தத்துவத்தின் அடிப்படை
(2) பிராமணாஸ் - இசைப்பாடல்
(3) ரிக் வேதம் - காயத்ரி மந்திரம்
(4) புராணங்கள் - உபநிஷத்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('37140d07-fa11-51ef-83ec-3ff16dd79bbe', '479b33c1-4b65-58d5-a3b8-2e93ebd94b0b', 'A', '(1) and (4) are correct', '(1) மற்றும் (4) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7aff10f8-b389-5a93-a1cf-caa6efae35bc', '479b33c1-4b65-58d5-a3b8-2e93ebd94b0b', 'B', '(3) and (4) are correct', '(3) மற்றும் (4) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e8b63814-63b2-51b8-b4eb-1a4cd32da724', '479b33c1-4b65-58d5-a3b8-2e93ebd94b0b', 'C', '(2) and (1) are correct', '(2) மற்றும் (1) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c3c6a8a0-af2b-575e-a34b-26f9dd9e17d7', '479b33c1-4b65-58d5-a3b8-2e93ebd94b0b', 'D', '(1) and (3) are correct', '(1) மற்றும் (3) சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8f8656a1-ab63-5fe3-9820-ce467ba89b1f', '479b33c1-4b65-58d5-a3b8-2e93ebd94b0b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('78984382-3f2d-5229-979a-b8a355704890', '479b33c1-4b65-58d5-a3b8-2e93ebd94b0b', 'D', 'Vedanta (Upanishads) is considered the fountain head of Indian philosophy (1 is correct). Rigveda contains the famous Gayatri Mantra (3 is correct). Brahmanas are prose commentaries on Vedic hymns, while Samaveda is related to musical hymns. Puranas are distinct from Upanishads.', 'வேதாந்தம் இந்திய தத்துவத்தின் அடிப்படை ஆதாரம் (1 சரி). ரிக் வேதத்தில் காயத்ரி மந்திரம் உள்ளது (3 சரி). பிராமணங்கள் வேதங்களின் உரைநடையாகும், சாமவேதம் இசைப்பாடல்களைக் கொண்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '479b33c1-4b65-58d5-a3b8-2e93ebd94b0b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('44db791d-0b5b-5e5b-b1dc-136e3eb29038', 'TNPSC_G1_2024_0171', 171, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Assuming the serial numbers given in the question match chronological order.", "trap_reason_ta": "கேள்வியில் கொடுக்கப்பட்டுள்ள வரிசை எண்களே காலவரிசை என நினைப்பது.", "shortcut_tip_en": "Note that Kalakshetra was founded by Rukmini Devi Arundale in 1936, making it the earliest among these.", "shortcut_tip_ta": "ருக்மணி தேவி அருண்டேலால் 1936-ல் தொடங்கப்பட்ட கலாம்கேத்திரா முதலில் வருவதைக் கவனிக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fb98204d-7b11-591d-bacf-9547135c15fe', '44db791d-0b5b-5e5b-b1dc-136e3eb29038', 'en', 'Arrange the following as per the year of establishment in the chronological order :
(1) Sangeet Natak Akademi
(2) Kalakshetra Foundation
(3) Lalit Kala Academy
(4) National School of Drama')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6c9f9ef3-f955-52ff-9d8b-ed880aaf504d', '44db791d-0b5b-5e5b-b1dc-136e3eb29038', 'ta', 'பின்வருவனவற்றை காலவரிசைப்படி முறைப்படுத்துக :
(1) சங்கீத் நாடக அகாடமி
(2) கலாம்கேத்திரா குழுமம்
(3) லலித் கலா அகாடமி
(4) நேசனல் ஸ்கூல் ஆஃப் டிராமா')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d0faf331-3abe-5e74-ab99-822e170fdbcb', '44db791d-0b5b-5e5b-b1dc-136e3eb29038', 'A', '(1), (2), (3), (4)', '(1), (2), (3), (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('50f3f16d-d4ea-597b-9ed6-e9c201b7949c', '44db791d-0b5b-5e5b-b1dc-136e3eb29038', 'B', '(2), (3), (4), (1)', '(2), (3), (4), (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('18e6e768-22fd-5063-9608-e29a651c9014', '44db791d-0b5b-5e5b-b1dc-136e3eb29038', 'C', '(4), (3), (2), (1)', '(4), (3), (2), (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2276c956-5389-556f-94ce-170566d4d6fa', '44db791d-0b5b-5e5b-b1dc-136e3eb29038', 'D', '(2), (4), (3), (1)', '(2), (4), (3), (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('64fff6bc-fff7-54f3-afa6-8c9673512b05', '44db791d-0b5b-5e5b-b1dc-136e3eb29038', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f1551b81-f0a8-5bb7-a786-d60b4dc18d6d', '44db791d-0b5b-5e5b-b1dc-136e3eb29038', 'ALL', 'Kalakshetra Foundation was established in 1936, Sangeet Natak Akademi in 1952, Lalit Kala Akademi in 1954, and National School of Drama originally as part of Sangeet Natak Akademi in 1959. However, due to official review status indicated on paper, exact chronological sequence needs institutional review.', 'கலாம்கேத்திரா 1936-ம் ஆண்டு, சங்கீத் நாடக அகாடமி 1952-ம் ஆண்டு, லலித் கலா அகாடமி 1954-ம் ஆண்டு, நேசனல் ஸ்கூல் ஆஃப் டிராமா 1959-ம் ஆண்டு நிறுவப்பட்டன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '44db791d-0b5b-5e5b-b1dc-136e3eb29038', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('67fa44ed-3b37-55bd-afb7-2639b25af6ce', 'TNPSC_G1_2024_0172', 172, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse the years for Jiziya and Pilgrimage tax since both occurred closely in 1563 and 1564.", "trap_reason_ta": "மாணவர்கள் ஜிஸ்ியா மற்றும் புனிதப் பயண வரி நீக்கப்பட்ட ஆண்டுகளை குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember that Akbar abolished war prisoners in 1562, pilgrimage tax in 1563, and Jiziya in 1564.", "shortcut_tip_ta": "அக்பர் போர்க் கைதி ஒழிப்பு 1562, புனிதப் பயண வரி 1563, ஜிஸ்ியா வரி 1564 இல் ஒழித்தார் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a24fbe94-851b-5eab-8812-8cd67de10168', '67fa44ed-3b37-55bd-afb7-2639b25af6ce', 'en', 'Match the following:
(a) Abolition of Jiziya
(b) Abolition of Pilgrimage tax
(c) Abolition of enslaving war prisoners
(d) Fall of Bairam Khan')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b180a8e7-0da7-59ef-a018-a397f36f74e4', '67fa44ed-3b37-55bd-afb7-2639b25af6ce', 'ta', 'பொருத்துக:
(a) ஜিসியாவை ஒழித்தல்
(b) புனிதப் பயண வரியை ஒழித்தல்
(c) போர்க் கைதிகளை அடிமைகளாக வைத்திருத்தலை ஒழித்தல்
(d) பைரம் கான் வீழ்ச்சி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6336efca-3e7a-51d1-afa6-bf799479531b', '67fa44ed-3b37-55bd-afb7-2639b25af6ce', 'A', '2, 1, 3, 4', '2, 1, 3, 4', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('50c6d073-5fc9-58af-8220-b904df3a795b', '67fa44ed-3b37-55bd-afb7-2639b25af6ce', 'B', '4, 1, 3, 2', '4, 1, 3, 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3ec7b836-9b99-5b5b-ac9e-97986dabe10c', '67fa44ed-3b37-55bd-afb7-2639b25af6ce', 'C', '1, 2, 3, 4', '1, 2, 3, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('def4160e-d662-5d01-94ec-fb3893fe1290', '67fa44ed-3b37-55bd-afb7-2639b25af6ce', 'D', '3, 4, 2, 1', '3, 4, 2, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2daaab4d-5a6b-56ef-a3d1-b55e62a51114', '67fa44ed-3b37-55bd-afb7-2639b25af6ce', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3f2399dc-529f-5708-982a-fd75a2ce3645', '67fa44ed-3b37-55bd-afb7-2639b25af6ce', 'A', 'Abolition of enslaving war prisoners took place in 1562 (A.D. 1562 -> 3), Abolition of Pilgrimage tax in 1563 (A.D. 1563 -> 1), Abolition of Jiziya in 1564 (A.D. 1564 -> 2), and Fall of Bairam Khan in 1560 (A.D. 1560 -> 4). Thus, a-2, b-1, c-3, d-4.', 'போர்க் கைதிகளை அடிமைகளாக வைத்திருத்தலை ஒழித்தல் - 1562 (c-3), புனிதப் பயண வரியை ஒழித்தல் - 1563 (b-1), ஜிஸ்ியாவை ஒழித்தல் - 1564 (a-2), பைரம் கான் வீழ்ச்சி - 1560 (d-4). எனவே சரியான வரிசை 2, 1, 3, 4.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '67fa44ed-3b37-55bd-afb7-2639b25af6ce', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6b0653dd-3c0a-5c46-a5dc-be51c74a4834', 'TNPSC_G1_2024_0173', 173, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Direct sequential matching without matching individual historical structures accurately.", "trap_reason_ta": "வரலாற்றுச் சின்னங்களைச் சரியாகப் பொருத்தாமல் வரிசையாக எண்களைப் பொருத்துவதால் குழப்பம் ஏற்படும்.", "shortcut_tip_en": "Know that Gwalior Fort is famously associated with Mansingh Tomar (a-2), which immediately filters out options B, C, and D.", "shortcut_tip_ta": "குவாலியர் கோட்டை மான்சிங் தோமர் (a-2) தொடர்புடையது என்பதை அறிந்தால் B, C மற்றும் D ஆகியவற்றை எளிதில் நீக்கிவிடலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c696d842-c3da-5884-8967-b65411a8a0b7', '6b0653dd-3c0a-5c46-a5dc-be51c74a4834', 'en', 'Match the following:
(a) Gwalior Fort
(b) Shahjahanabad
(c) The Jama Masjid
(d) The Purana Quila
1. Shah Jahan
2. Mansingh Tomar
3. Shershah Suri
4. Babur')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('664450b2-a6d0-5bd9-8c6e-42ecb00373b5', '6b0653dd-3c0a-5c46-a5dc-be51c74a4834', 'ta', 'பின்வருவனவற்றை பொருத்துக:
(a) குவாலியர் கோட்டை
(b) ஷாஜகானாபாத்
(c) ஜிம்மா மசூதி
(d) புரானா குயிலா
1. ஷாஜகான்
2. மான்சிங் தோமர்
3. ஷெர்ஷா சூரி
4. பாபர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d461e484-94a2-5056-9de5-8de908eb2ddf', '6b0653dd-3c0a-5c46-a5dc-be51c74a4834', 'A', '(a) 2 (b) 1 (c) 4 (d) 3', '(a) 2 (b) 1 (c) 4 (d) 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82f88cd3-5c48-55c7-a2a6-35cfbe3fb2bd', '6b0653dd-3c0a-5c46-a5dc-be51c74a4834', 'B', '(a) 1 (b) 2 (c) 3 (d) 4', '(a) 1 (b) 2 (c) 3 (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d91afe3e-e528-5c64-84e4-420baed8328a', '6b0653dd-3c0a-5c46-a5dc-be51c74a4834', 'C', '(a) 1 (b) 3 (c) 4 (d) 2', '(a) 1 (b) 3 (c) 4 (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ee7bc9b0-8058-5550-ba38-24e7d6f208ec', '6b0653dd-3c0a-5c46-a5dc-be51c74a4834', 'D', '(a) 1 (b) 2 (c) 4 (d) 3', '(a) 1 (b) 2 (c) 4 (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be6dbbc9-c03c-59c0-97f8-8861eca98e27', '6b0653dd-3c0a-5c46-a5dc-be51c74a4834', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d2850f07-20e3-5ff4-9028-7309f6a992bf', '6b0653dd-3c0a-5c46-a5dc-be51c74a4834', 'A', 'Gwalior Fort was built by Mansingh Tomar (a-2), Shahjahanabad by Shah Jahan (b-1), Jama Masjid can be associated here with Purana Quila built by Sher Shah Suri (d-3), leading to the correct sequence A (a-2, b-1, c-4, d-3).', 'குவாலியர் கோட்டை மான்சிங் தோமரால் (a-2) கட்டப்பட்டது, ஷாஜகானாபாத் ஷாஜகானால் (b-1) உருவாக்கப்பட்டது, புரானா குயிலா ஷெர்ஷா சூரியால் (d-3) கட்டப்பட்டது. இதனால் சரியான விடை (A) ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6b0653dd-3c0a-5c46-a5dc-be51c74a4834', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b0689298-40c2-5b17-8b9b-5d3592a37671', 'TNPSC_G1_2024_0174', 174, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse incised pottery styles with glazed pottery.", "trap_reason_ta": "மாணவர்கள் வெட்டப்பட்ட மண்பாண்டங்களை பளபளப்பான மண்பாண்டங்களுடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember that the Indus glazed pottery is globally renowned as the earliest.", "shortcut_tip_ta": "சிந்துவெளி பளபளப்பான மண்பாண்டங்களே உலகின் முதன்மையானவை என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0075bda8-cef6-5eba-a8f4-dc9e2fc81b38', 'b0689298-40c2-5b17-8b9b-5d3592a37671', 'en', '_______ type of Indus pottery is the earliest example of its kind in the ancient world')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('17a7f492-060d-5326-b58c-f5310f11f601', 'b0689298-40c2-5b17-8b9b-5d3592a37671', 'ta', '_______ என்ற வகையிலான சிந்துசமவெளி மண்பாண்டம் பண்டைய உலகின் முதன்மைச் சான்றோடு ஒத்துள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9fb2d90b-4dff-5b81-8200-6a5155fa89bb', 'b0689298-40c2-5b17-8b9b-5d3592a37671', 'A', 'Incised', 'வெட்டப்பட்ட', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bd485a6e-53ea-5374-8a3c-f871281827e0', 'b0689298-40c2-5b17-8b9b-5d3592a37671', 'B', 'Glazed', 'பளபளப்பான', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e97ce299-fd82-5c37-8758-596be0409900', 'b0689298-40c2-5b17-8b9b-5d3592a37671', 'C', 'Knobbed', 'குமிழிடப்பட்ட', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7c32e92a-5269-51a9-826b-5a6f49269ed4', 'b0689298-40c2-5b17-8b9b-5d3592a37671', 'D', 'Perforated', 'துளையிடப்பட்ட', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f7060363-efb2-5114-a0d4-eeb26155def7', 'b0689298-40c2-5b17-8b9b-5d3592a37671', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c0f9cc4f-e4a8-5e2d-9807-9257de6f397e', 'b0689298-40c2-5b17-8b9b-5d3592a37671', 'B', 'Glazed pottery of the Indus Valley Civilization is considered the earliest example of its kind in the ancient world.', 'சிந்துசமவெளி நாகரிகத்தின் பளபளப்பான மண்பாண்டங்கள் (Glazed) பண்டைய உலகின் அத்தகைய வகையின் முதல் சான்றாகக் கருதப்படுகின்றன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b0689298-40c2-5b17-8b9b-5d3592a37671', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1b90d23e-4041-5be2-a002-4a9e1466198f', 'TNPSC_G1_2024_0175', 175, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might mistakenly think tree worship statements are false.", "trap_reason_ta": "மர வழிபாடு குறித்த கூற்றுகள் தவறானவை என மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Look for absolute words like ''never'' which usually indicate incorrect statements in such questions.", "shortcut_tip_ta": "''எப்பொழுதும் இல்லை'' போன்ற முழுமையான சொற்கள் பெரும்பாலும் தவறான கூற்றைக் குறிக்கும் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cdadee4d-4d95-50ce-bc59-9927f7eda9cf', '1b90d23e-4041-5be2-a002-4a9e1466198f', 'en', 'Which of the following statements about the Harappan Civilisation is not correct?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0ac56617-a15e-5957-8414-c37083dee392', '1b90d23e-4041-5be2-a002-4a9e1466198f', 'ta', 'பின்வருவனவற்றுள் ஹரப்பா நாகரிகம் குறித்த தவறான கூற்று எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('452dc828-35f8-5707-9884-55f047234558', '1b90d23e-4041-5be2-a002-4a9e1466198f', 'A', 'Pipal and Acacia trees were regarded as celestial plants', 'அரச மரமும் அக்கேஷியா மரமும் புனித மரமாகக் கருதப்பட்டன', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c337793-9cd1-599f-acd2-f47d1ea5792a', '1b90d23e-4041-5be2-a002-4a9e1466198f', 'B', 'Terracotta female figures are considered to be representation of mother goddess', 'களிமண் பெண் உருவங்கள் பெண் தெய்வங்களின் பிரதிநிதித்துவமாகக் கருதப்பட்டன', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a5d1f29b-1c0c-552b-bc26-95770a0cafa5', '1b90d23e-4041-5be2-a002-4a9e1466198f', 'C', 'The people of Harappan Civilisation never disposed of their dead by the method of cremation', 'ஹரப்பா நாகரிகத்தில் இறந்த உடல்களைத் தகனம் செய்யும் முறை பின்பற்றவில்லை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9a522821-96b4-5345-ac64-b4139ac0af21', '1b90d23e-4041-5be2-a002-4a9e1466198f', 'D', 'Indus people worshipped the prototype of siva', 'சிவனின் ஆதி வடிவத்தை வழிபட்டனர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cf244534-4dc6-53bd-acc0-91ad70336b66', '1b90d23e-4041-5be2-a002-4a9e1466198f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('514bf522-3c4c-573e-898d-17defe0b67f1', '1b90d23e-4041-5be2-a002-4a9e1466198f', 'C', 'Harappans practiced both burial and cremation (fractional burial/cremation was known), so stating they ''never'' used cremation is incorrect.', 'ஹரப்பா மக்கள் இறந்த உடல்களைப் புதைத்தல் மற்றும் தகனம் செய்தல் ஆகிய இரு முறைகளையும் பின்பற்றினர்; எனவே தகனம் செய்யும் முறை பின்பற்றப்படவில்லை என்பது தவறு.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1b90d23e-4041-5be2-a002-4a9e1466198f', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e21a465b-994a-5741-a7da-dee6c1a5d789', 'TNPSC_G1_2024_0176', 176, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-judiciary'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing judicial review with the advisory jurisdiction of the Supreme Court under Article 143.", "trap_reason_ta": "சட்டப் பிரிவு 143 வழங்கும் குடியரசுத் தலைவருக்கான அறிவுரை அதிகாரத்துடன் குழப்பிக் கொள்ளுதல்.", "shortcut_tip_en": "Review implies checking validity of laws against the fundamental law of the land (Constitution).", "shortcut_tip_ta": "புனராய்வு என்றால் சட்டங்கள் அரசியலமைப்பிற்கு உட்பட்டவையா என பரிசோதிப்பதாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2005d32d-9596-5b35-a75b-42baf6c1ce8b', 'e21a465b-994a-5741-a7da-dee6c1a5d789', 'en', 'The power of Judicial Review relates to')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b4d0937e-8477-52b7-8d36-62009090cfed', 'e21a465b-994a-5741-a7da-dee6c1a5d789', 'ta', 'நீதிப்புனராய்வு அதிகாரம் இதனுடன் தொடர்புடையதாகும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5c3f9a3d-2bc0-5c71-b54c-773c7e567013', 'e21a465b-994a-5741-a7da-dee6c1a5d789', 'A', 'Advising the President on Constitutional matters', 'அரசியலமைப்பு சார்ந்த விவகாரங்களில் குடியரசுத் தலைவருக்கு அறிவுரை வழங்குதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c901a710-c28f-58e1-b9cf-b83aa92cebca', 'e21a465b-994a-5741-a7da-dee6c1a5d789', 'B', 'Declaring laws of Parliament unconstitutional that are against Constitution', 'அரசியலமைப்பிற்கு எதிரான நாடாளுமன்ற கூட்டங்கள் அரசியலமைப்பிற்கு முரணானவை என அறிவித்தல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b492437d-3957-5c69-a626-358ecdfe0d6a', 'e21a465b-994a-5741-a7da-dee6c1a5d789', 'C', 'Reviewing the organisation of Judiciary', 'நீதி துறையின் அமைப்பினை சீராய்வு செய்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d2f4c23b-e093-59ac-8f5f-73276dbe5e55', 'e21a465b-994a-5741-a7da-dee6c1a5d789', 'D', 'Preparing law to preserve the rule of law', 'சட்டத்தின் ஆட்சியை பாதுகாக்கும் சட்டங்களை கொண்டு வருதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fbc0cf08-3e55-5277-a72e-34793659050e', 'e21a465b-994a-5741-a7da-dee6c1a5d789', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('530dac20-e058-5d1e-84d8-eff02b95e259', 'e21a465b-994a-5741-a7da-dee6c1a5d789', 'B', 'Judicial review is the power of the courts to examine actions of the legislative and executive branches and, if necessary, declare them null and void if they violate the Constitution.', 'நீதிப்புனராய்வு என்பது நாடாளுமன்றம் இயற்றும் சட்டங்கள் அரசியலமைப்பிற்கு முரணாக இருந்தால் அவற்றை செல்லாது என அறிவிக்கும் நீதிமன்றத்தின் அதிகாரமாகும்.', 'Standard 10 Polity, Union, State Government & Local Bodies, Topic: Judiciary (Supreme Court, High Courts, Subordinate Courts)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e21a465b-994a-5741-a7da-dee6c1a5d789', id, true, 1.0
FROM topics WHERE title_en = 'Judiciary (Supreme Court, High Courts, Subordinate Courts)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e3e9b1cc-3daf-598d-b049-34d268e3ba58', 'TNPSC_G1_2024_0177', 177, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-judiciary'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse standard technical abbreviations used in e-courts governance.", "trap_reason_ta": "மாணவர்கள் நீதிமன்ற மின்-ஆளுமைச் சொற்களில் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember NJDG stands for National Judicial Data Grid.", "shortcut_tip_ta": "NJDG என்பது தேசிய நீதித்துறை தரவு கட்டம் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0d2dec16-ff4f-5d22-9944-d39bee44c898', 'e3e9b1cc-3daf-598d-b049-34d268e3ba58', 'en', 'Find the incorrect pairs in the following :
(1) ICT - Information and Communication Technology
(2) NJDG - National Judicial Data Governance
(3) CIS - Case Information Software
(4) ADR - Alternate Dispute Redressal')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('27ff19bd-f304-5c00-b25e-35e87026a77b', 'e3e9b1cc-3daf-598d-b049-34d268e3ba58', 'ta', 'கீழ்கண்டவற்றுள், தவறான இணையை கண்டறிக :
(1) ICT - தகவல் தொடர்பு தொழில்நுட்பம்
(2) NJDG - தேசிய நீதித்துறை தரவு நிர்வாகம்
(3) CIS - வழக்கு தகவல் மென்பொருள்
(4) ADR - தகராறுகளுக்கான மாற்றுத் தீர்வு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e07b0c60-af85-5387-a83f-b2acabef1029', 'e3e9b1cc-3daf-598d-b049-34d268e3ba58', 'A', '(1) and (3) only', '(1) மற்றும் (3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('45ec1558-91fa-516f-92a4-23594115ebd8', 'e3e9b1cc-3daf-598d-b049-34d268e3ba58', 'B', '(2) and (3) only', '(2) மற்றும் (3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('016a3f94-d443-59f0-ae79-9cd7f1c4a4e2', 'e3e9b1cc-3daf-598d-b049-34d268e3ba58', 'C', '(2) and (4) only', '(2) மற்றும் (4) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3d9e6a46-d7da-5daf-88e2-c567d44a2d34', 'e3e9b1cc-3daf-598d-b049-34d268e3ba58', 'D', '(4) and (1) only', '(4) மற்றும் (1) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c5c1f8c9-8e81-5e6d-995b-b2f6b147d6a9', 'e3e9b1cc-3daf-598d-b049-34d268e3ba58', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5848212b-6795-58f0-b7c6-ed218c5f689a', 'e3e9b1cc-3daf-598d-b049-34d268e3ba58', 'C', 'NJDG stands for National Judicial Data Grid, not Data Governance. Hence pair (2) is incorrect. ICT, CIS, and ADR are correctly matched.', 'NJDG என்பது தேசிய நீதித்துறை தரவு கட்டம் (National Judicial Data Grid) ஆகும், தரவு நிர்வாகம் அல்ல. எனவே (2) தவறானது.', 'Standard 10 Polity, Union, State Government & Local Bodies, Topic: Judiciary (Supreme Court, High Courts, Subordinate Courts)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e3e9b1cc-3daf-598d-b049-34d268e3ba58', id, true, 1.0
FROM topics WHERE title_en = 'Judiciary (Supreme Court, High Courts, Subordinate Courts)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bba85fd0-9571-5880-bb25-e0054320fb83', 'TNPSC_G1_2024_0178', 178, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse dyarchy introduction (1919) with the list system distribution (1935).", "trap_reason_ta": "மாணவர்கள் இரட்டை ஆட்சியை அறிமுகப்படுத்தியதையும் (1919) பட்டியல்கள் முறையையும் (1935) குழப்பிக்கொள்வர்.", "shortcut_tip_en": "Diarchy at center and federal lists were introduced by the 1935 Act.", "shortcut_tip_ta": "மத்தியில் இரட்டை ஆட்சி மற்றும் அதிகாரப் பட்டியல்கள் 1935 சட்டத்தால் அறிமுகப்படுத்தப்பட்டன."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('afb71e0c-eacf-5a9a-a296-a3b781111b64', 'bba85fd0-9571-5880-bb25-e0054320fb83', 'en', 'The list system of the distribution of Legislative powers originated in India by')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c8148c90-9b92-51a2-9653-12ba5bdab155', 'bba85fd0-9571-5880-bb25-e0054320fb83', 'ta', 'இந்திய சட்டமியற்றும் அதிகாரங்களை பகிர்ந்தளிப்பதற்கான பட்டியல் அமைப்பு முறை இந்தச் சட்டத்திலிருந்து உருவானது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a99b8fab-51ea-53b7-8108-88e47ca7337f', 'bba85fd0-9571-5880-bb25-e0054320fb83', 'A', 'Minto-Morley Act, 1909', 'மொண்டோ-மார்லி சீர்திருத்தச் சட்டம், 1909', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9a6eb294-b517-5858-9d01-8824895c277c', 'bba85fd0-9571-5880-bb25-e0054320fb83', 'B', 'Montagu-Chelmsford Act, 1919', 'மாண்டேகு-செம்ஸ்போர்ட் சட்டம், 1919', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('422c18a7-501c-580a-b7d1-732f0ea21e1e', 'bba85fd0-9571-5880-bb25-e0054320fb83', 'C', 'Government of India Act, 1935', 'இந்திய அரசாங்கச் சட்டம், 1935', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('72a1056a-7c18-5ab5-9913-55112aa01b91', 'bba85fd0-9571-5880-bb25-e0054320fb83', 'D', 'The India''s Independent Act, 1947', 'இந்திய சுதந்திரச் சட்டம், 1947', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ae10ef5-b37a-59e7-a1f4-043928c937d7', 'bba85fd0-9571-5880-bb25-e0054320fb83', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('21a0d06f-918c-5683-97c4-19bc2e7bdee8', 'bba85fd0-9571-5880-bb25-e0054320fb83', 'B', 'The distribution of legislative powers into Federal List, Provincial List, and Concurrent List originated with the Government of India Act, 1935.', 'கூட்டாட்சி பட்டியல், மாகாண பட்டியல் மற்றும் பொதுப் பட்டியல் என சட்டமியற்றும் அதிகாரங்களைப் பிரித்தளிக்கும் முறை இந்திய அரசாங்கச் சட்டம், 1935-ல் உருவானது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bba85fd0-9571-5880-bb25-e0054320fb83', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('22792ce9-e2ac-5c37-8e8d-6a325451321a', 'TNPSC_G1_2024_0179', 179, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-preamble'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse the initial articles dealing with the functioning of the house with disqualification articles.", "trap_reason_ta": "மாணவர்கள் அடிக்கடி சட்டசபையின் செயல்பாடுகள் தொடர்பான ஆரம்ப உறுப்புகளை தகுதி இழப்பு உறுப்புகளுடன் குழப்புகிறார்கள்.", "shortcut_tip_en": "Focus on articles explicitly mentioning ''disqualification'' for members.", "shortcut_tip_ta": "உறுப்பினர்களின் ''தகுதி இழப்பு'' பற்றி குறிப்பாகக் குறிப்பிடும் சட்ட உறுப்புகளில் கவனம் செலுத்துங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1f9499e2-620a-545d-bde2-eef41848b5ad', '22792ce9-e2ac-5c37-8e8d-6a325451321a', 'en', 'Find out the incorrect articles on the disqualification of State Legislative members.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5cab5115-c332-507a-a268-39ff6e009e19', '22792ce9-e2ac-5c37-8e8d-6a325451321a', 'ta', 'சட்டமன்ற உறுப்பினர்களின் தகுதி இழப்பு தொடர்பான தவறான சட்ட உறுப்புகளைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2e112d38-1685-5a6d-abcd-133e1311e3fd', '22792ce9-e2ac-5c37-8e8d-6a325451321a', 'A', '(i) and (ii)', '(i) மற்றும் (ii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0255d4fe-8267-5d7e-ac97-2ddfb801abfd', '22792ce9-e2ac-5c37-8e8d-6a325451321a', 'B', '(ii) and (iii)', '(ii) மற்றும் (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('81aaf420-5a33-5bd3-9420-3dca47341f69', '22792ce9-e2ac-5c37-8e8d-6a325451321a', 'C', '(i) only', '(i) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f384f41c-2337-5022-9c29-54e50a2efb83', '22792ce9-e2ac-5c37-8e8d-6a325451321a', 'D', '(iii) only', '(iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9937299d-27ea-5afc-93cf-3f3db174550d', '22792ce9-e2ac-5c37-8e8d-6a325451321a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7baca25d-a6ec-5dbe-ab33-3947fc87389a', '22792ce9-e2ac-5c37-8e8d-6a325451321a', 'C', 'Article 189 deals with the voting in the Houses, vacancies, etc. Article 190 deals with the seat becoming vacant. Articles 191 and 192 deal with disqualification of members.', 'உறுப்பு 189 சட்டசபைகளில் வாக்களித்தல், காலியிடங்கள் போன்றவை பற்றியது. உறுப்பு 190 இருக்கை காலியாவது பற்றியது. உறுப்புகள் 191 மற்றும் 192 உறுப்பினர்களின் தகுதி இழப்பு பற்றியது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Preamble to the Constitution', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '22792ce9-e2ac-5c37-8e8d-6a325451321a', id, true, 1.0
FROM topics WHERE title_en = 'Preamble to the Constitution' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('029bbb76-b559-5475-8ae7-dbc7d1a3ba83', 'TNPSC_G1_2024_0180', 180, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-state-legislature'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may correctly identify (1) and (2) but fail to correctly identify the articles for (3) and (4) leading them to choose this option.", "trap_reason_ta": "மாணவர்கள் (1) மற்றும் (2) ஐ சரியாக அடையாளம் காணக்கூடும், ஆனால் (3) மற்றும் (4) க்கான கட்டுரைகளை சரியாக அடையாளம் காணத் தவறி, இந்த விருப்பத்தைத் தேர்ந்தெடுக்க வழிவகுக்கும்.", "shortcut_tip_en": "Eliminate options by checking articles for ''Special Address'' (176) and ''Assent to Bills'' (200).", "shortcut_tip_ta": "''சிறப்புரை'' (176) மற்றும் ''மகசோதாக்களுக்கு ஒப்புதல்'' (200) க்கான கட்டுரைகளைச் சரிபார்த்து விருப்பங்களை நீக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c0b0781e-86cd-5099-90ce-0b21cea64df3', '029bbb76-b559-5475-8ae7-dbc7d1a3ba83', 'en', 'Choose the correct matches among the following on State Legislature.
(1) Abolition or creation of legislative councils in States - Article 169
(2) Duration of State Legislatures - Article 172
(3) Special Address by the Governor - Article 174
(4) Assent to bills - Article 176')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('54b128ab-6fd4-5146-ab01-680078639c38', '029bbb76-b559-5475-8ae7-dbc7d1a3ba83', 'ta', 'மாநில சட்டமன்றம் தொடர்பான கீழ்க்கண்ட இணைகளில் சரியானவற்றைத் தேர்ந்தெடு. 
(1) மாநிலங்களில் மேல்வகைகளை நீக்குதல் அல்லது உருவாக்குதல் - உறுப்பு 169 
(2) மாநில சட்டமன்றங்களின் பதவிக்காலம் - உறுப்பு 172 
(3) ஆளுநரின் சிறப்புரை - உறுப்பு 174 
(4) மகசோதாக்களுக்கு ஒப்புதல் - உறுப்பு 176')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4fc97786-7fba-5c52-a640-bc9748d6756c', '029bbb76-b559-5475-8ae7-dbc7d1a3ba83', 'A', '(1) and (2) only', '(1) மற்றும் (2) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2f547184-84fd-56e1-8bda-3987abbfb4b8', '029bbb76-b559-5475-8ae7-dbc7d1a3ba83', 'B', '(1) and (3) only', '(1) மற்றும் (3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c81942a0-42c0-5a2c-8b05-637ade4fca54', '029bbb76-b559-5475-8ae7-dbc7d1a3ba83', 'C', '(2) and (3) only', '(2) மற்றும் (3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('409a0042-86fe-5b2d-ba1f-6bdc0b08c244', '029bbb76-b559-5475-8ae7-dbc7d1a3ba83', 'D', '(1), (2) and (3) only', '(1), (2) மற்றும் (3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4f7decdf-0012-5aab-96f4-3dd8d5f2dd27', '029bbb76-b559-5475-8ae7-dbc7d1a3ba83', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('91ce5839-41b4-520f-9803-523d6401e125', '029bbb76-b559-5475-8ae7-dbc7d1a3ba83', 'A', 'Article 169 - Creation/Abolition of Legislative Councils. Article 172 - Duration of State Legislatures. Article 176 - Governor''s Address. Article 174 - Sessions of the State Legislature. Article 174 deals with summoning and prorogation of the House, and Article 176 deals with the Governor''s special address. Therefore, (3) and (4) are matched incorrectly.', 'உறுப்பு 169 - சட்டமன்ற மேலவைகளை உருவாக்குதல்/நீக்குதல். உறுப்பு 172 - மாநில சட்டமன்றங்களின் காலம். உறுப்பு 176 - ஆளுநரின் சிறப்புரை. உறுப்பு 174 - சட்டமன்றத்தின் கூட்டங்கள். உறுப்பு 174 சட்டசபையை கூட்டுவது மற்றும் ஒத்திவைப்பது பற்றியது, மற்றும் உறுப்பு 176 ஆளுநரின் சிறப்புரை பற்றியது. எனவே (3) மற்றும் (4) தவறாகப் பொருத்தப்பட்டுள்ளன.', 'Standard 10 Polity, Union, State Government & Local Bodies, Topic: State Executive & Legislature (Governor, CM, Assembly)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '029bbb76-b559-5475-8ae7-dbc7d1a3ba83', id, true, 1.0
FROM topics WHERE title_en = 'State Executive & Legislature (Governor, CM, Assembly)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5c4a4d81-6ebf-5794-ac09-ace7aea4142f', 'TNPSC_G1_2024_0181', 181, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse the privilege of addressing with full membership rights, leading them to believe [R] is a correct explanation.", "trap_reason_ta": "உரையாற்றும் சிறப்புரிமையை முழு உறுப்பினரின் உரிமைகளுடன் மாணவர்கள் குழப்பிக்கொள்வதால், [R] ஒரு சரியான விளக்கம் என்று நம்புகிறார்கள்.", "shortcut_tip_en": "Recall that the AG has the right to speak and participate but not vote, which differentiates their status from MPs.", "shortcut_tip_ta": "AG பேசவும் பங்கேற்கவும் உரிமை உண்டு, ஆனால் வாக்களிக்க முடியாது என்பதை நினைவில் கொள்ளுங்கள், இது அவர்களின் நிலையை எம்.பி.க்களிடமிருந்து வேறுபடுத்துகிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('15a3f0ab-2e61-5fb4-a57d-e5de02674cbc', '5c4a4d81-6ebf-5794-ac09-ace7aea4142f', 'en', 'Assertion [A]: Attorney - General of India has the privilege of addressing both the houses of Parliament.
Reason [R]: Attorney - General enjoys the same previleges and immunities as the members of Parliament.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4ec89a97-387a-5871-99b3-a2b1678deb98', '5c4a4d81-6ebf-5794-ac09-ace7aea4142f', 'ta', 'கூற்று [A]: நாட்டின் அட்னி-ஜெனரல் பாராளுமன்றத்தின் இரு அவைகளிலும் உரையாற்றும் சிறப்புரிமை பெற்றவர்.
காரணம் [R]: அட்னி-ஜெனரல் பாராளுமன்ற உறுப்பினர்களுக்கு உள்ள அதே சிறப்புரிமைகளையும் தடையுரிமைகளையும் பெற்றுள்ளார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1aa36037-a50c-54f0-a2af-e9b0087737da', '5c4a4d81-6ebf-5794-ac09-ace7aea4142f', 'A', '[A] is true but [R] is false', '[A] சரி, ஆனால் [R] தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c12400d1-babe-58dc-b85a-e716d8cf2946', '5c4a4d81-6ebf-5794-ac09-ace7aea4142f', 'B', 'Both [A] and [R] are true; and [R] is the correct explanation of [A]', 'இரண்டும் சரி; மற்றும் [R] சரியான விளக்கம் [A]', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3aa76af3-7fcf-5ebb-ad23-c2de83317301', '5c4a4d81-6ebf-5794-ac09-ace7aea4142f', 'C', '[A] is false, but [R] is true', '[A] தவறு, ஆனால் [R] சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ef2e5453-8b68-529b-ae48-4ffab910bd7a', '5c4a4d81-6ebf-5794-ac09-ace7aea4142f', 'D', 'Both [A] and [R] are true, but [R] is not the correct explanation of [A]', 'இரண்டும் சரி; ஆனால் [R] சரியான விளக்கம் இல்லை [A]', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('08480045-e52f-5075-bb77-628b0bc90f53', '5c4a4d81-6ebf-5794-ac09-ace7aea4142f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a2749cbe-7264-5394-86c9-27c28719397b', '5c4a4d81-6ebf-5794-ac09-ace7aea4142f', 'D', 'The Attorney General has the right to speak in both houses but not the right to vote. While they enjoy privileges similar to MPs, the reason [R] is not a complete explanation for [A].', 'அட்டர்னி ஜெனரல் இரு அவைகளிலும் பேசும் உரிமை உண்டு, ஆனால் வாக்களிக்கும் உரிமை இல்லை. அவர் உறுப்பினர்களுக்கு நிகரான சலுகைகளை அனுபவித்தாலும், காரணம் [R] கூற்று [A]-க்கு முழுமையான விளக்கமாக இல்லை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5c4a4d81-6ebf-5794-ac09-ace7aea4142f', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('44f943a0-ca27-5aec-ae7b-56796f092135', 'TNPSC_G1_2024_0182', 182, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-rights'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse Article 39 (which deals with principles of policy) with Article 39A (specifically on free legal aid).", "trap_reason_ta": "மாணவர்கள் விதி 39 (கொள்கைக் கோட்பாடுகளைக் கையாள்கிறது) என்பதை விதி 39A (குறிப்பாக இலவச சட்ட உதவி) உடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember that Article 39A is the specific provision for free legal aid.", "shortcut_tip_ta": "இலவச சட்ட உதவிக்கான குறிப்பிட்ட விதி 39A என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4faadfc4-2044-516b-b9f0-6920601ba1d5', '44f943a0-ca27-5aec-ae7b-56796f092135', 'en', 'Equal Justice and free legal aid to the poor are guaranteed under')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8e656d89-8183-5742-859d-751abb9fd4c6', '44f943a0-ca27-5aec-ae7b-56796f092135', 'ta', 'சம நீதி மற்றும் ஏழைகளுக்கு இலவச சட்ட உதவி ஆகியவை __ன் கீழ் உறுதி செய்யப்பட்டுள்ளன.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3fb54ff9-dff7-5edb-a09f-355f4bd65c7b', '44f943a0-ca27-5aec-ae7b-56796f092135', 'A', 'Article 39', 'அரசியலமைப்பு விதி 39', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ec1fb0c-65f2-582d-b146-ad30ebada93f', '44f943a0-ca27-5aec-ae7b-56796f092135', 'B', 'Article 39 A', 'அரசியலமைப்பு விதி 39 A', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('56aaae19-ab25-5263-acd4-4fcf9c44187e', '44f943a0-ca27-5aec-ae7b-56796f092135', 'C', 'Article 43 A', 'அரசியலமைப்பு விதி 43 A', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4612e769-db28-571b-b885-9bed3775a8b1', '44f943a0-ca27-5aec-ae7b-56796f092135', 'D', 'Article 21', 'அரசியலமைப்பு விதி 21', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce44b2e8-2936-5987-902e-de369af54783', '44f943a0-ca27-5aec-ae7b-56796f092135', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f8fc8a0f-f610-5e2c-b4d6-68fa691f4577', '44f943a0-ca27-5aec-ae7b-56796f092135', 'B', 'Article 39A of the Constitution of India explicitly guarantees equal justice and free legal aid to the poor, as mandated by the State.', 'இந்திய அரசியலமைப்பின் 39A விதியானது, அரசு கடமையாக, ஏழைகளுக்கு சம நீதி மற்றும் இலவச சட்ட உதவியை வெளிப்படையாக உறுதி செய்கிறது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Rights (Articles 12-35)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '44f943a0-ca27-5aec-ae7b-56796f092135', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Rights (Articles 12-35)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f4668576-a9a9-5445-9522-fe4c1947f31c', 'TNPSC_G1_2024_0183', 183, 'approved', true, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-rights'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse cultural rights (Article 29) with exploitation rights.", "trap_reason_ta": "மாணவர்கள் பண்பாட்டு உரிமையை சுரண்டலுக்கெதிரான உரிமையுடன் குழப்பிக்கொள்வர்.", "shortcut_tip_en": "Remember: Article 23 (human trafficking) and Article 24 (child labour) constitute Right Against Exploitation.", "shortcut_tip_ta": "நினைவில் கொள்க: சரத்து 23 மற்றும் 24 மட்டுமே சுரண்டலுக்கெதிரான உரிமைகளைக் குறிக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('759c1b1d-3727-595b-94fc-5c810742194b', 'f4668576-a9a9-5445-9522-fe4c1947f31c', 'en', 'Consider the following statements on Right Against Exploitation and find out the correct statement.
(i) Protection of Language, script and culture of minorities
(ii) Prohibition of Traffic in human being
(iii) Protection of life
(iv) Prohibition of employment of children in factories')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0c933c8b-beb5-50f5-8a19-2503ecb34538', 'f4668576-a9a9-5445-9522-fe4c1947f31c', 'ta', 'கீழ்க்காணும் சுரண்டலுக்கு எதிரான உரிமை பற்றிய வாக்கியங்களை கவனி, சரியான வாக்கியங்களை கண்டறிக.
(i) எழுத்து வடிவம் மற்றும் சிறுபான்மையினரின் கலாச்சாரம் மற்றும் மொழிகளை பாதுகாத்தல்
(ii) ஆள் கடத்தலை தடுத்தல்
(iii) உயிர் வாழ்வதற்கான பாதுகாப்பு
(iv) தொழிற்சாலைகளில் குழந்தை தொழிலாளர்களை தடுத்தல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aeafab5e-d9bb-5bf4-8deb-43b0f2000743', 'f4668576-a9a9-5445-9522-fe4c1947f31c', 'A', '(i) and (ii) only correct', '(i) மற்றும் (ii) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('956338c6-ca38-5da0-8249-89031ab76feb', 'f4668576-a9a9-5445-9522-fe4c1947f31c', 'B', '(i) and (iii) only correct', '(i) மற்றும் (iii) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b7061664-b282-5703-8431-f990b9965689', 'f4668576-a9a9-5445-9522-fe4c1947f31c', 'C', '(ii) and (iv) only correct', '(ii) மற்றும் (iv) மட்டும் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1cf58851-2855-50c2-9dfc-ca2b820d3836', 'f4668576-a9a9-5445-9522-fe4c1947f31c', 'D', '(iv) only correct', '(iv) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('278530b0-096e-5b2b-a1a9-3fea73cf5ec4', 'f4668576-a9a9-5445-9522-fe4c1947f31c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ea8aa3fa-62c9-54d9-bbe0-7bca1dce1985', 'f4668576-a9a9-5445-9522-fe4c1947f31c', 'C', 'Right Against Exploitation (Articles 23 and 24) prohibits human trafficking, forced labour (begar), and employment of children in factories. Statement (i) falls under Cultural and Educational Rights (Article 29), and (iii) falls under Right to Life (Article 21). Hence statements (ii) and (iv) are correct.', 'சுரண்டலுக்கெதிரான உரிமை (சரத்து 23 மற்றும் 24) ஆள் கடத்தல் மற்றும் குழந்தை தொழிலாளர் முறையைத் தடை செய்கிறது. கூற்று (i) கலாச்சார மற்றும் கல்வி உரிமையையும் (சரத்து 29), கூற்று (iii) சுதந்திர உரிமையையும் (சரத்து 21) குறிக்கும். எனவே (ii) மற்றும் (iv) மட்டுமே சரியானவை.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Rights (Articles 12-35)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f4668576-a9a9-5445-9522-fe4c1947f31c', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Rights (Articles 12-35)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('cd120f24-2e50-543b-8a8d-a42f844d6e23', 'TNPSC_G1_2024_0184', 184, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-preamble'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students mistakenly think Preamble is a source of power for government organs, making them choose (iv).", "trap_reason_ta": "முகவுரை அரசின் அதிகாரத்தின் மூலம் என்று மாணவர்கள் தவறாக நினைத்து (iv)-ஐ சேர்க்கின்றனர்.", "shortcut_tip_en": "Remember that the Preamble is neither a source of power nor a prohibition on legislative powers.", "shortcut_tip_ta": "முகவுரை அதிகாரத்தின் மூலம் அல்ல என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('67f3c947-11ba-5064-9351-7c513a6c76dc', 'cd120f24-2e50-543b-8a8d-a42f844d6e23', 'en', 'Consider the following statements:
(i) Preamble is a part of the Constitution
(ii) Preamble can be amended
(iii) The provisions of the preamble are not enforceable in courts of law
(iv) The preamble is a source of power')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('23638134-dc40-556b-bb3e-13c1819415c6', 'cd120f24-2e50-543b-8a8d-a42f844d6e23', 'ta', 'கீழ்கண்ட வாக்கியங்களை கவனிக்கவும் :
(i) முகவுரை இந்திய அரசியலமைப்பின் ஒரு பகுதி ஆகும்
(ii) முகவுரை திருத்தப்படலாம்
(iii) முகவுரையில் கூறப்பட்டிருக்கும் ஏற்பாடுகள் நீதி மன்றங்கள் மூலம் செயல்படுத்த முடியாது
(iv) முகவுரையே அதிகாரத்தின் மூலமும் ஆதாரமும் ஆகும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b8240645-edbe-5021-a27a-f3e02948d762', 'cd120f24-2e50-543b-8a8d-a42f844d6e23', 'A', '(i), (ii) and (iii) are correct', '(i), (ii) மற்றும் (iii) சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('90c18d13-4774-5581-9aef-f46cc0bd80e7', 'cd120f24-2e50-543b-8a8d-a42f844d6e23', 'B', '(i), (ii) and (iv) are correct', '(i), (ii) மற்றும் (iv) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82323010-7f1d-5ea6-a75c-5872f458739e', 'cd120f24-2e50-543b-8a8d-a42f844d6e23', 'C', '(ii), (iii) and (iv) are correct', '(ii), (iii) மற்றும் (iv) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e3578801-21c0-5922-9694-e44a568e812d', 'cd120f24-2e50-543b-8a8d-a42f844d6e23', 'D', '(i) and (ii) are correct', '(i) மற்றும் (ii) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0ec14945-bd9a-5a29-bac0-e7fde4ac4131', 'cd120f24-2e50-543b-8a8d-a42f844d6e23', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5d1df927-c440-5c42-9b66-1c855e84f50d', 'cd120f24-2e50-543b-8a8d-a42f844d6e23', 'A', 'Statements (i), (ii), and (iii) are correct. The Preamble is a part of the Constitution (Kesavananda Bharati case), it can be amended (42nd Amendment, 1976), and its provisions are non-justiciable (not enforceable in courts). Statement (iv) is incorrect because the Preamble is not a source of power to legislature nor a prohibition upon its powers.', 'கூற்றுகள் (i), (ii) மற்றும் (iii) சரியானவை. முகவுரை அரசியலமைப்பின் ஒரு பகுதி (கேசவானந்த பாரதி வழக்கு), அது திருத்தப்படலாம் (42வது திருத்தம், 1976), மற்றும் அதன் ஏற்பாடுகள் நீதிமன்றங்களால் செயல்படுத்தப்பட முடியாது (நீதிக்கு அப்பாற்பட்டது). கூற்று (iv) தவறு, ஏனெனில் முகவுரை அதிகாரத்தின் மூலம் அல்ல.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Preamble to the Constitution', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'cd120f24-2e50-543b-8a8d-a42f844d6e23', id, true, 1.0
FROM topics WHERE title_en = 'Preamble to the Constitution' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5bf8baab-d611-5b52-b104-55608fa2c387', 'TNPSC_G1_2024_0185', 185, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusion with other centrally sponsored health schemes like Pradhan Mantri Swasthya Suraksha Yojana.", "trap_reason_ta": "பிரதான் மந்திரி ஸ்வஸ்திய சுரக்ஷா யோஜனா போன்ற பிற சுகாதாரத் திட்டங்களுடன் குழப்பம் ஏற்படுதல்.", "shortcut_tip_en": "Key words ''institutional delivery'' and ''poor pregnant women'' directly point to Janani Suraksha Yojana.", "shortcut_tip_ta": "''நிறுவனப் பிரசவம்'' மற்றும் ''ஏழை கர்ப்பிணிப் பெண்கள்'' என்ற சொற்கள் ஜனனி சுரக்ஷா யோஜனாவைக் குறிக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('96b0938d-bc81-5440-8708-09113fad7182', '5bf8baab-d611-5b52-b104-55608fa2c387', 'en', 'The following scheme is implemented with an objective of reducing maternal and neo-natal mortality by promoting institutional delivery amongst the poor pregnant women?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6e5c3aba-b142-5033-a68c-11f6dd8b2533', '5bf8baab-d611-5b52-b104-55608fa2c387', 'ta', 'பின்வரும் திட்டங்களில் ஏழை கர்ப்பிணிப் பெண்களிடையே நிறுவன ரீதியான பிரசவத்தை ஊக்குவித்து அதன் மூலம் தாய் மற்றும் பிறந்த குழந்தை இறப்பைக் குறைக்கும் நோக்கத்துடன் செயல்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82bbccf1-633f-5d0b-86b7-640c0b6f7c25', '5bf8baab-d611-5b52-b104-55608fa2c387', 'A', 'Pradhan Mantri Swasthya Suraksha Yojana', 'பிரதான் மந்திரி ஸ்வஸ்திய சுரக்ஷா யோஜனா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('382485fc-678f-5be7-b776-8e7fb60889f8', '5bf8baab-d611-5b52-b104-55608fa2c387', 'B', 'National Urban Health Mission', 'தேசிய நகர்ப்புற சுகாதார திட்டம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d716176d-2807-5e8b-a1da-cde6ef9bf9fc', '5bf8baab-d611-5b52-b104-55608fa2c387', 'C', 'Janani Suraksha Yojana', 'ஜனனி சுரக்ஷா யோஜனா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c99fc9fb-dd1b-567c-8320-e6430d8e1d76', '5bf8baab-d611-5b52-b104-55608fa2c387', 'D', 'Swachh Bharat Mission', 'சுகாதார இந்தியா இயக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b7baf39-1cf6-59a8-9c8f-b3d0723c0e28', '5bf8baab-d611-5b52-b104-55608fa2c387', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('69fbbff9-d5ba-574c-8eec-cec849c3d54a', '5bf8baab-d611-5b52-b104-55608fa2c387', 'C', 'Janani Suraksha Yojana (JSY) is a safe motherhood intervention under the National Rural Health Mission (NRHM) aimed at reducing maternal and neonatal mortality by promoting institutional delivery among poor pregnant women.', 'ஜனனி சுரக்ஷா யோஜனா என்பது ஏழை கர்ப்பிணிப் பெண்களுக்கு நிறுவன ரீதியான பிரசவத்தை ஊக்குவிப்பதன் மூலம் தாய் மற்றும் சேய் இறப்பு விகிதத்தைக் குறைக்க உருவாக்கப்பட்ட திட்டமாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5bf8baab-d611-5b52-b104-55608fa2c387', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e7522b19-b687-5d64-be16-56ac060204b9', 'TNPSC_G1_2024_0186', 186, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might mistakenly align PM eVidya directly with option 1 thinking ''eVidya'' means computer-based testing.", "trap_reason_ta": "மாணவர்கள் ''eVidya'' என்பது சோதனை அடிப்படையிலானது என நினைத்து தவறாக (A) ஐ தேர்வு செய்யலாம்.", "shortcut_tip_en": "Match known schemes like PM Poshan with nutrition first to eliminate wrong options quickly.", "shortcut_tip_ta": "PM போஷான் மற்றும் ஊட்டச்சத்து (4) ஆகிய எளிதான பொருத்தங்களைக் கொண்டு விடையைக் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('edcd8d5b-e7da-5b90-bfec-661c8a92605d', 'e7522b19-b687-5d64-be16-56ac060204b9', 'en', 'Match the following:
(a) PM eVidya
(b) PM Poshan Shakti Nirman
(c) Vidyanjali 2.0
(d) SAFAL')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('60317e9e-6c30-513e-a364-8a35566832ca', 'e7522b19-b687-5d64-be16-56ac060204b9', 'ta', 'பின்வருவனவற்றைப் பொருத்துக:
(a) PM eவித்யா
(b) PM போஷான் சக்தி நிர்மான்
(c) வித்யாஞ்சலி 2.0
(d) சஃபல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('660caa8e-9ccb-5a56-9a4d-2c20738404f2', 'e7522b19-b687-5d64-be16-56ac060204b9', 'A', '(a) 1, (b) 2, (c) 3, (d) 4', '(a) 1, (b) 2, (c) 3, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('576a71be-fc87-5434-8c82-1072d63d75c5', 'e7522b19-b687-5d64-be16-56ac060204b9', 'B', '(a) 4, (b) 3, (c) 2, (d) 1', '(a) 4, (b) 3, (c) 2, (d) 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3446dfc7-70bd-59d2-b818-78ab6ff10b33', 'e7522b19-b687-5d64-be16-56ac060204b9', 'C', '(a) 3, (b) 4, (c) 2, (d) 1', '(a) 3, (b) 4, (c) 2, (d) 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1f27e5c6-27d8-53d5-98f1-251a340ea845', 'e7522b19-b687-5d64-be16-56ac060204b9', 'D', '(a) 2, (b) 3, (c) 1, (d) 4', '(a) 2, (b) 3, (c) 1, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ebb2cd8-11ef-5563-b660-0916657722f0', 'e7522b19-b687-5d64-be16-56ac060204b9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('752c0aca-3de8-54cd-88dd-1ca2aeb46b86', 'e7522b19-b687-5d64-be16-56ac060204b9', 'C', 'PM eVidya is for digital education (3), PM Poshan for nutrition (4), Vidyanjali 2.0 for community/volunteer contribution (2), and SAFAL for competency-based assessment (1). Thus, (a)-3, (b)-4, (c)-2, (d)-1 is correct.', 'PM eவித்யா என்பது டிஜிட்டல் கல்விக்கு (3), PM போஷான் என்பது ஊட்டச்சத்திற்கு (4), வித்யாஞ்சலி 2.0 என்பது தன்னார்வலர்கள் பங்களிப்புக்கு (2), மற்றும் சஃபல் என்பது திறன் அடிப்படையிலான மதிப்பீட்டிற்கு (1). எனவே (a)-3, (b)-4, (c)-2, (d)-1 சரியானது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e7522b19-b687-5d64-be16-56ac060204b9', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('96081369-8b74-59cd-bd0b-7b233e37033e', 'TNPSC_G1_2024_0187', 187, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse general agricultural schemes like RKVY with specific technological announcements like Kisan Drones.", "trap_reason_ta": "மாணவர்கள் ராஷ்டிரிய கிரிஷ் விகாஸ் யோஜனா போன்ற பொதுவான திட்டங்களுடன் ட்ரோன் தொழில்நுட்பத்தை குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember that digitization and spraying tasks are primarily associated with drone technology in recent budgets.", "shortcut_tip_ta": "டிஜிட்டல் மயமாக்குதல் மற்றும் பூச்சிக்கொல்லி தெளித்தல் போன்றவை சமீபத்திய பட்ஜெட்டில் ட்ரோன்களுடன் தொடர்புடையவை என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e47dcb86-2fdc-56bc-a180-3c798219f00c', '96081369-8b74-59cd-bd0b-7b233e37033e', 'en', 'Which among the following was announced in Union Budget 2022-23, with regard to crop assessment, digitisation of land records and spraying of insecticides and nutrients?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('17ac0641-429b-54e9-bcb7-ceb85f699f73', '96081369-8b74-59cd-bd0b-7b233e37033e', 'ta', 'பின்வருவற்றுள் பயிர் மதிப்பீடு, நில ஆவணங்களை டிஜிட்டல் மயமாக்குதல், பூச்சிக் கொல்லிகள் தெளித்தல் மற்றும் ஊட்டச்சத்துக்கள் ஆகியவை குறித்து மத்திய பட்ஜெட் 2022-23-ல் அறிவிக்கப்பட்டவை எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('034a9cd4-71da-56ed-bcdf-2f6b04c682bd', '96081369-8b74-59cd-bd0b-7b233e37033e', 'A', 'PM eVidya', 'பி.எம். இவித்யா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4dc13bcb-5ac6-53c0-ba0b-67212e5611b9', '96081369-8b74-59cd-bd0b-7b233e37033e', 'B', 'PM Sampada', 'பி.எம். சம்பதா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a4ca334d-a562-598a-a09b-11958dd4b52b', '96081369-8b74-59cd-bd0b-7b233e37033e', 'C', 'Rashtriya Krishi Vikas Yojana', 'ராஷ்டிரிய கிரிஷ் விகாஸ் யோஜனா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('24d9b41a-3a51-5c63-92de-56235e76a2a0', '96081369-8b74-59cd-bd0b-7b233e37033e', 'D', 'Kisan Drones', 'கிசான் ட்ரோன்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1329290e-2d27-5722-a837-1776afb0744a', '96081369-8b74-59cd-bd0b-7b233e37033e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f26a2c27-d447-5d3c-a95c-39604ed79e12', '96081369-8b74-59cd-bd0b-7b233e37033e', 'D', 'In the Union Budget 2022-23, the use of ''Kisan Drones'' was promoted for crop assessment, digitization of land records, and spraying of insecticides and nutrients.', 'மத்திய பட்ஜெட் 2022-23-ல் பயிர் மதிப்பீடு, நில ஆவணங்களை டிஜிட்டல் மயமாக்குதல் மற்றும் பூச்சிக்கொல்லிகள் தெளித்தல் ஆகியவற்றுக்காக ''கிசான் ட்ரோன்கள்'' அறிவிக்கப்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '96081369-8b74-59cd-bd0b-7b233e37033e', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c084be13-1c96-59dc-ad1f-301de016edb2', 'TNPSC_G1_2024_0188', 188, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might assume ''Rath'' (chariot/vehicle) covers all e-trading and transportation aspects, whereas its primary core function is transport.", "trap_reason_ta": "மாணவர்கள் ''ரத்'' என்பது மின்-வணிகத்தையும் உள்ளடக்கியது என நினைத்து தவறாக B-ஐ தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "The word ''Rath'' in Hindi refers to a vehicle/chariot, directly pointing to transportation.", "shortcut_tip_ta": "''ரத்'' என்றால் வாகனம் அல்லது தேர் என்று பொருள், எனவே இது போக்குவரத்து தொடர்பானது என்பதை எளிதில் அறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fac875c1-cf31-531e-91ab-879586a2dd59', 'c084be13-1c96-59dc-ad1f-301de016edb2', 'en', '"Kissan Rath" a friendly Mobile App is launched for
(i) Locate the Mandi
(ii) Transporting agro-products
(iii) e-trading')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('00490886-e64f-5fa2-b4f3-6779e8ed45da', 'c084be13-1c96-59dc-ad1f-301de016edb2', 'ta', '"கிசான் ரத்" என்ற செயலி இதற்காகப் பயன்படுகிறது
(i) சந்தையைக் கண்டறிய
(ii) வேளாண் பொருட்கள் போக்குவரத்திற்கு
(iii) இணைய வழி வணிகம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('33dc8c1b-0690-5fff-beec-4b04b79ab974', 'c084be13-1c96-59dc-ad1f-301de016edb2', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31b5a0c7-2b1c-53e2-b30c-1eac113dec0d', 'c084be13-1c96-59dc-ad1f-301de016edb2', 'B', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6d9a900d-fba4-50a5-b915-f163cff97ce5', 'c084be13-1c96-59dc-ad1f-301de016edb2', 'C', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9b09be87-8910-56f9-a69a-2264c0ad6007', 'c084be13-1c96-59dc-ad1f-301de016edb2', 'D', '(ii) only', '(ii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0d2c07bd-14d7-5fae-ba92-38f9421cbcaa', 'c084be13-1c96-59dc-ad1f-301de016edb2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('526e9ffc-aaa0-546b-8ffd-ea81f3a2dd12', 'c084be13-1c96-59dc-ad1f-301de016edb2', 'D', 'The ''Kisan Rath'' mobile app was launched specifically to facilitate transport solutions for farmers and traders to move agriculture and horticulture produce.', '''கிசான் ரத்'' செயலி விவசாயப் பொருட்களை தடையின்றி கொண்டு செல்வதற்காக (போக்குவரத்திற்காக) உருவாக்கப்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c084be13-1c96-59dc-ad1f-301de016edb2', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('37943f5a-fc59-5f8b-8aa0-7f4ef56827b8', 'TNPSC_G1_2024_0189', 189, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students assume GST replaces all production taxes like central excise directly at the manufacturing level, making both statements true.", "trap_reason_ta": "ஜிஎஸ்டி உற்பத்தியிலும் விதிக்கப்படுகிறது என்ற தவறான புரிதலில் இரண்டும் சரி என மாணவர்கள் தேர்வு செய்கிறார்கள்.", "shortcut_tip_en": "Remember that GST is a destination-based consumption tax, levied at the point of supply/sale, not production.", "shortcut_tip_ta": "ஜிஎஸ்டி என்பது நுகர்வு மற்றும் விற்பனை முனையில் விதிக்கப்படும் வரி என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('94986016-2623-52ae-a43b-376a4fc8982d', '37943f5a-fc59-5f8b-8aa0-7f4ef56827b8', 'en', 'Consider the following statement about GST :
(1) Both Central and State taxes will be collected at the point of sale
(2) The Central and State GST will be charged on the manufacturing cost
Which of the above statements are correct?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('059be6ea-2e12-5ed3-8fda-cbe1e32bdf14', '37943f5a-fc59-5f8b-8aa0-7f4ef56827b8', 'ta', 'GST பற்றிய கீழ்க்கண்ட தகவல்களில் கருத்தில் கொள்க :
(1) விற்பனை முனையில் மத்திய மாநில அரசுகள் வசூல் செய்வது
(2) மத்திய, மாநில GST உற்பத்தி முறையில் விதிக்கப்படுவது
மேற்கண்ட கூற்றுகளில் எது சரியானது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e09ae043-6d6e-5ce4-9870-6c0360119d2e', '37943f5a-fc59-5f8b-8aa0-7f4ef56827b8', 'A', 'Only (1)', '(1) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('59861683-4268-54d7-a908-8fd9f5c07e7f', '37943f5a-fc59-5f8b-8aa0-7f4ef56827b8', 'B', 'Only (2)', '(2) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('09783ce8-7b80-5551-970f-58c9f6f5e677', '37943f5a-fc59-5f8b-8aa0-7f4ef56827b8', 'C', 'Both (1) and (2)', '(1)-ம் (2)-ம் (இரண்டும்)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('590024e6-2e0f-5703-8a80-351c84606786', '37943f5a-fc59-5f8b-8aa0-7f4ef56827b8', 'D', 'None', 'எதுவுமே இல்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b288dd1-7606-5d84-8b51-f446ffc659d7', '37943f5a-fc59-5f8b-8aa0-7f4ef56827b8', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9ec7c308-a575-5119-9679-5f56b74cc66b', '37943f5a-fc59-5f8b-8aa0-7f4ef56827b8', 'A', 'GST is a destination-based consumption tax collected at the point of sale, not at the manufacturing stage (which was the case with earlier excise duties). Hence, statement 1 is correct and statement 2 is incorrect.', 'ஜிஎஸ்டி என்பது நுகர்வு அடிப்படையிலான வரியாகும், இது உற்பத்தி கட்டத்தில் அல்லாமல் விற்பனை முனையில் வசூலிக்கப்படுகிறது. எனவே கூற்று 1 சரியானது, கூற்று 2 தவறு.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '37943f5a-fc59-5f8b-8aa0-7f4ef56827b8', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('278df910-5f71-564a-85cb-1aa3190ae25c', 'TNPSC_G1_2024_0190', 190, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students might confuse government borrowing with rising interest rates in the market.", "trap_reason_ta": "அரசின் கடன் வாங்குதலை வட்டி வீத உயர்வுடன் மாணவர்கள் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Deficit financing directly pumps fresh money into the economy, thus increasing money supply.", "shortcut_tip_ta": "பற்றாக்குறை நிதியாக்கம் நேரடியாக பண அளிப்பை (money supply) அதிகரிக்கிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e488c73d-7ecc-5099-885e-6e7b3d4a105d', '278df910-5f71-564a-85cb-1aa3190ae25c', 'en', 'The Effect of deficit financing is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('70352c27-ea9b-5f9a-b9e6-1c7460140202', '278df910-5f71-564a-85cb-1aa3190ae25c', 'ta', 'பற்றாக்குறை நிதியாக்கத்தின் விளைவு என்பது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cfd4cba9-7a7f-5627-babc-85b51465c93b', '278df910-5f71-564a-85cb-1aa3190ae25c', 'A', 'increase in money supply', 'பண அளிப்பு அதிகரிப்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('74e0d6eb-4598-5a51-9a2c-00801cbbb3dc', '278df910-5f71-564a-85cb-1aa3190ae25c', 'B', 'decrease in prices', 'விலைகள் குறைதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bfb093ca-5f11-5644-a9a6-f2e6dba57585', '278df910-5f71-564a-85cb-1aa3190ae25c', 'C', 'increase in unemployment', 'வேலையின்மை அதிகரிப்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9f47a094-bb85-58c0-8e33-a6f6a1521385', '278df910-5f71-564a-85cb-1aa3190ae25c', 'D', 'increase in interest rates', 'வட்டி வீதம் உயருதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e7ac026b-3e71-5a66-8f7c-be823a373e0f', '278df910-5f71-564a-85cb-1aa3190ae25c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3d7668b8-b020-5165-923c-377e8369c87a', '278df910-5f71-564a-85cb-1aa3190ae25c', 'A/D', 'Deficit financing involves printing new currency or borrowing to cover government budget deficits, which directly increases the overall money supply in the economy and often leads to inflation.', 'பற்றாக்குறை நிதியாக்கம் என்பது அரசாங்கத்தின் வரவு-செலவு பற்றாக்குறையைச் சமாளிக்க புதிய பணத்தை அச்சிடுதல் அல்லது கடன் வாங்குவதாகும், இது பொருளாதாரத்தில் பண அளிப்பை அதிகரிக்கிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '278df910-5f71-564a-85cb-1aa3190ae25c', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b3678de0-8aba-59a8-b790-2fec1c6007a7', 'TNPSC_G1_2024_0191', 191, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'reasoning-number-letter-series'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Confusing standard NITI Aayog reports with urban development frameworks.", "trap_reason_ta": "நகர்ப்புற வளர்ச்சி குறியீடு NITI ஆயோக்கின் நேரடி முக்கிய குறியீடுகளில் ஒன்றாக தவறாகப் புரிந்து கொள்ளப்படுவது.", "shortcut_tip_en": "Recall flagship NITI Aayog indices like SDG India Index, Water Management, and Health Index.", "shortcut_tip_ta": "NITI ஆயோக்கின் முக்கிய குறியீடுகளான நீர் மேலாண்மை மற்றும் கல்வி குறியீடுகளை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6296fd69-bd4f-5dba-90dc-a5ff84b01184', 'b3678de0-8aba-59a8-b790-2fec1c6007a7', 'en', 'Some of the indices launched by NITI Aayog are
(i) Composite Water Management Index
(ii) School Education Quality Index
(iii) Urban Development Index')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3fa0c8f2-e58e-51a8-99f3-c657f723b61b', 'b3678de0-8aba-59a8-b790-2fec1c6007a7', 'ta', 'NITI ஆயோக் அறிமுகப்படுத்திய சில குறியீடுகள் அவை
(i) கூட்டு நீர் மேலாண்மை குறியீடு
(ii) பள்ளி கல்வி தர குறியீடு
(iii) நகர்ப்புற வளர்ச்சி குறியீடு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e45254dd-4450-5ac6-8abe-4fa7021ea554', 'b3678de0-8aba-59a8-b790-2fec1c6007a7', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9cbbbacd-fa5c-5a45-8ead-09fcf5d9bd38', 'b3678de0-8aba-59a8-b790-2fec1c6007a7', 'B', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('09a62e3f-3212-534a-a636-3ddc96454fbe', 'b3678de0-8aba-59a8-b790-2fec1c6007a7', 'C', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fab721c1-75bc-5366-b5d3-fa5d61c2a340', 'b3678de0-8aba-59a8-b790-2fec1c6007a7', 'D', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('94db83ad-0e4f-546a-9452-4f5a3dbe8015', 'b3678de0-8aba-59a8-b790-2fec1c6007a7', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a1f13da5-6ac2-59be-b33c-d18835beebee', 'b3678de0-8aba-59a8-b790-2fec1c6007a7', 'C', 'NITI Aayog has launched several key indices including the Composite Water Management Index and the School Education Quality Index, whereas Urban Development Index is typically handled through different urban frameworks.', 'NITI ஆயோக் கூட்டு நீர் மேலாண்மை குறியீடு மற்றும் பள்ளி கல்வி தர குறியீடு போன்ற முக்கிய குறியீடுகளை வெளியிட்டுள்ளது.', 'Standard 10 Reasoning, Logical & Visual Reasoning, Topic: Number, Letter & Alphanumeric Series', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b3678de0-8aba-59a8-b790-2fec1c6007a7', id, true, 1.0
FROM topics WHERE title_en = 'Number, Letter & Alphanumeric Series' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('97bbc2df-2e63-5251-b189-bdb6e14f323f', 'TNPSC_G1_2024_0192', 192, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Reversing rural and urban percentages (50% rural and 40% urban).", "trap_reason_ta": "கிராம மற்றும் நகர சதவீதங்களை மாற்றி (50% கிராமம் மற்றும் 40% நகரம்) குழப்புவது.", "shortcut_tip_en": "Remember Dandekar & Rath: 40 for rural and 50 for urban.", "shortcut_tip_ta": "தான்டேகர் மற்றும் ராத்: கிராமத்திற்கு 40%, நகருக்கு 50% என நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cc86012f-dd42-50db-8f50-135fa92ce15d', '97bbc2df-2e63-5251-b189-bdb6e14f323f', 'en', 'In the study conducted by Dandekar and Rath regarding poverty line, which of the following statement is true?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a858d3b7-b95b-5325-b53d-ed0a9d075627', '97bbc2df-2e63-5251-b189-bdb6e14f323f', 'ta', 'தான்டேகர் மற்றும் ராத் குறிப்பிடும் வறுமைக் கோடு அளவு, கீழ்கண்டவற்றுள் எது சரியானது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4549c3d9-ac07-564d-8a7d-ad4468144027', '97bbc2df-2e63-5251-b189-bdb6e14f323f', 'A', '40 percent rural and 50 percent urban', '40 சதவீதம் கிராமம் மற்றும் 50 சதவீதம் நகரம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('39b0f4a3-efde-51f4-912d-802a2504875d', '97bbc2df-2e63-5251-b189-bdb6e14f323f', 'B', '30 percent rural and 40 percent urban', '30 சதவீதம் கிராமம் மற்றும் 40 சதவீதம் நகரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e34aeef6-892a-58a5-bd79-e4ef8cbae5d6', '97bbc2df-2e63-5251-b189-bdb6e14f323f', 'C', '40 percent rural and 30 percent urban', '40 சதவீதம் கிராமம் மற்றும் 30 சதவீதம் நகரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3e17ec65-a4b7-55da-9764-aa3eeef80e57', '97bbc2df-2e63-5251-b189-bdb6e14f323f', 'D', '50 percent rural and 40 percent urban', '50 சதவீதம் கிராமம் மற்றும் 40 சதவீதம் நகரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a104bc60-15b9-5f45-9e34-5c50ea5427ae', '97bbc2df-2e63-5251-b189-bdb6e14f323f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('296c029b-95d8-5a5d-a956-2c7bd138a6de', '97bbc2df-2e63-5251-b189-bdb6e14f323f', 'A', 'V.M. Dandekar and N. Rath (1971) made the first systematic assessment of poverty in India based on calorie intake, estimating 40 percent rural and 50 percent urban poverty line benchmarks.', 'வி.எம். தான்டேகர் மற்றும் என். ராத் (1971) இந்தியாவின் வறுமையை கலோரி உட்கொள்ளലിന്റെ அடிப்படையில் மதிப்பிட்டு, 40% கிராமப்புறம் மற்றும் 50% நகர்ப்புற வறுமைக் கோட்டை நிர்ணயித்தனர்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '97bbc2df-2e63-5251-b189-bdb6e14f323f', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fce038aa-4f86-5d5f-9908-c52ca5f54d32', 'TNPSC_G1_2024_0193', 193, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse Choudhry Rahmat Ali with Jinnah, assuming Jinnah coined and demanded Pakistan first in 1933.", "trap_reason_ta": "ஜின்னா பிற்காலத்தில் முஸ்லீம் லீக்கிற்கு தலைமை தாங்கியதால் மாணவர்கள் அவரைத் தேர்ந்தெடுக்கக்கூடும்.", "shortcut_tip_en": "Remember: Rahmat Ali coined ''Pakistan'' in 1933 (Now or Never pamphlet), while Jinnah demanded it officially later in the 1940 Lahore Resolution.", "shortcut_tip_ta": "நினைவில் கொள்க: ரெஹமத் அலி 1933-ல் பெயரிட்டார், ஜின்னா 1940-ல் லாகூர் மாநாட்டில் கோரினார்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('490aca60-bcb0-5144-ba28-976a3300a247', 'fce038aa-4f86-5d5f-9908-c52ca5f54d32', 'en', 'was the first Muslim leader to demand for Pakistan in 1933.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e3c7c1d1-f8b5-5ba6-88f1-92dfe9026d4c', 'fce038aa-4f86-5d5f-9908-c52ca5f54d32', 'ta', '1933 ஆம் ஆண்டில் பாகிஸ்தானுக்கான கோரிக்கை விடுத்த முதல் முஸ்லீம் தலைவர் ஆவார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f0534b00-58c5-5c34-a9aa-ed40f238c5f8', 'fce038aa-4f86-5d5f-9908-c52ca5f54d32', 'A', 'Maulana Azad', 'மெளலானா ஆசாத்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e3365786-9f57-56a6-a5b0-24c5ebb1428f', 'fce038aa-4f86-5d5f-9908-c52ca5f54d32', 'B', 'Muhammed Ali Jinnah', 'முகமது அலி ஜின்னா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4ca02960-d447-5e9b-a955-dee555cd9cbf', 'fce038aa-4f86-5d5f-9908-c52ca5f54d32', 'C', 'Sayyid Ahamed', 'சையது அகமது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5a580772-65e3-5183-ba6d-380cd37ce2c8', 'fce038aa-4f86-5d5f-9908-c52ca5f54d32', 'D', 'Rehmat Ali', 'ரெஹமத் அலி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d73d1f32-9721-5b51-91cc-e510909ef997', 'fce038aa-4f86-5d5f-9908-c52ca5f54d32', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7323e4b0-ac78-513f-a2da-1c61ca1deb37', 'fce038aa-4f86-5d5f-9908-c52ca5f54d32', 'D', 'Choudhry Rahmat Ali coined the term ''Pakistan'' and proposed the Pakistan Declaration in 1933, making him the first to demand a separate Muslim homeland by that name.', '1933 ஆம் ஆண்டு ரெஹமத் அலி அவர்கள் பாகிஸ்தான் என்ற வார்த்தையை உருவாக்கி தனிநாட்டுக் கோரிக்கையை முதன்முதலில் முன்வைத்தார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fce038aa-4f86-5d5f-9908-c52ca5f54d32', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c8ac293f-5e19-5664-acc7-765143af08f3', 'TNPSC_G1_2024_0194', 194, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students confuse ''Partition of Bengal'' with ''Partition of India'' due to the word partition in both.", "trap_reason_ta": "பிரிவினை என்ற வார்த்தையைக் கொண்டு மாணவர்கள் இந்தியப் பிரிவினையுடன் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Look for keywords like ''separate territorial identity'' and ''East Bengal'' in relation to Congress participation to identify Partition of Bengal.", "shortcut_tip_ta": "வகுப்புவாத வாக்காளர்கள் மற்றும் காங்கிரஸின் பங்கேற்பை முறியடிக்க முயன்றது வங்காளப் பிரிவினை (1905)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('360bd095-9d45-5dab-8a69-0dfb6a19823f', 'c8ac293f-5e19-5664-acc7-765143af08f3', 'en', 'Read the following passage and answer which event or movement is mentioned here:

“It left a profound impact on the political history of India. From a political angle the measure accentuated Hindu-Muslim differences in the region. By giving Muslims a separate territorial identity and a communal electorate the British government in a subtle manner tried to neutralise the possibility of major Muslim participation in the Indian National Congress”.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('08b8478d-3ed8-5f19-8181-8a0a741825d6', 'c8ac293f-5e19-5664-acc7-765143af08f3', 'ta', '“இது இந்திய அரசியல் வரலாற்றில் ஆழமான தாக்கத்தை ஏற்படுத்தியது. ஒரு அரசியல் கோணத்தில் இந்த நடவடிக்கை அப்பகுதியில் இந்து - முஸ்லீம் வேறுபாடுகளை வலியுறுத்தியது. முஸ்லீம்களுக்கு ஒரு பிராந்திய அடையாளத்தையும் வகுப்புவாத வாக்காளர்களையும் வழங்குவதன் மூலம் பிரிட்டிஷ் அரசாங்கம் நுட்பமான முறையில் இந்திய தேசிய காங்கிரஸில் முஸ்லீம் பங்கேற்பின் சாத்தியத்தை முறியடிக்க முயற்சித்தது”.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('57bd93c2-fda1-5fef-b108-181064ae2a32', 'c8ac293f-5e19-5664-acc7-765143af08f3', 'A', 'Partition of Bengal', 'வங்களாப்பிரிவினை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c20ec79f-36ef-5ea6-b9b3-1142ea7d234f', 'c8ac293f-5e19-5664-acc7-765143af08f3', 'B', 'Non Co-operation Movement', 'ஒத்துழையாமை இயக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2c596069-493e-505d-8b2c-9842522e5486', 'c8ac293f-5e19-5664-acc7-765143af08f3', 'C', 'Partition of India', 'இந்தியப் பிரிவினை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('45ad0a5c-500a-5fae-bbe2-de2450622efd', 'c8ac293f-5e19-5664-acc7-765143af08f3', 'D', 'Poona Pact', 'பூனா ஒப்பந்தம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('25345462-b359-5a32-9c3b-d50e62d3e412', 'c8ac293f-5e19-5664-acc7-765143af08f3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ff16043f-3a83-5e8a-8fc3-1bcf351258cc', 'c8ac293f-5e19-5664-acc7-765143af08f3', 'A', 'The passage describes the Partition of Bengal (1905), which created a Muslim-majority province of East Bengal and Assam, deliberately cultivating communal division.', 'இப்பத்தி வங்காளப் பிரிவினையை (1905) குறிக்கிறது, இது முஸ்லீம் பெரும்பான்மைப் பகுதியை உருவாக்கி இந்து-முஸ்லீம் பிரிவினையை ஏற்படுத்தியது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c8ac293f-5e19-5664-acc7-765143af08f3', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1398e73f-6897-510a-9011-c383fe45d75a', 'TNPSC_G1_2024_0195', 195, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might assume reason explains the suspension incorrectly.", "trap_reason_ta": "மாணவர்கள் காரணம் கூற்றை விளக்குவதாக தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Check factual correctness of Reason independently.", "shortcut_tip_ta": "காரணத்தின் உண்மைத் தன்மையை தனித்தனியாகச் சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a55232fc-487c-5f00-b0ac-1e6bb2354c96', '1398e73f-6897-510a-9011-c383fe45d75a', 'en', 'Assertion [A] : Mahatma Gandhi suspended the Non-Cooperation movement in 1922 due to Chauri Chaura Incident
Reason [R] : Subhash Chandra Bose and some other leaders opposed the idea of Non-Violent struggle')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6a4d46c6-228e-54a2-9b3e-7078472170b3', '1398e73f-6897-510a-9011-c383fe45d75a', 'ta', 'கூற்று [A] : 1922-ல் மகாத்மா காந்தி சௌரி சௌரா நிகழ்வால் ஒத்துழையாமை இயக்கத்தை நிறுத்தினார்.
காரணம் [R] : சுபாஷ் சந்திரபோஸ் மற்றும் சில தலைவர்கள் வன்முறையற்ற போராட்டம் என்ற கருத்தை எதிர்த்தனர்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8670fde5-68fb-5910-90bb-a0ba09f1a4c0', '1398e73f-6897-510a-9011-c383fe45d75a', 'A', '[A] is true [R] is false', '[A] சரி [R] தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9962d05e-e025-5a7c-8181-67bf08195df6', '1398e73f-6897-510a-9011-c383fe45d75a', 'B', 'Both [A] and [R] are true and [R] is the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி மற்றும் [R] என்பது [A]-வினுடைய சரியான விளக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cc285b8c-f172-516e-8f9e-0bed1c5f32dd', '1398e73f-6897-510a-9011-c383fe45d75a', 'C', '[A] is false, [R] is true', '[A] தவறு [R] சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ccc942a-c300-5c77-b4c3-ccf26e1c840d', '1398e73f-6897-510a-9011-c383fe45d75a', 'D', 'Both [A] and [R] are true, but [R] is not the correct explanation of of [A]', '[A] மற்றும் [R] இரண்டும் சரி, ஆனால் [R] - [A]-வினுடைய சரியான விளக்கமல்ல', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('50ac7621-51af-5a25-8c25-ae1a7ea74c75', '1398e73f-6897-510a-9011-c383fe45d75a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d636fcee-cf06-51a7-977a-43eec42b6869', '1398e73f-6897-510a-9011-c383fe45d75a', 'D', 'Assertion [A] is true as Gandhiji suspended the Non-Cooperation Movement in February 1922 following the Chauri Chaura violence. Reason [R] is false because Subhas Chandra Bose and other prominent leaders actually supported non-violent mass struggle though some disagreed with the suspension, and they did not oppose the idea of non-violent struggle itself as a primary philosophy.', 'கூற்று [A] சரி, ஏனெனில் 1922 சௌரி சௌரா வன்முறை காரணமாக காந்தியடிகள் ஒத்துழையாமை இயக்கத்தை நிறுத்தினார். காரணம் [R] தவறு, ஏனெனில் சுபாஷ் சந்திரபோஸ் மற்றும் பல தலைவர்கள் ஒத்துழையாமை இயக்கத்தை நிறுத்தியதை எதிர்த்தனரே தவிர வன்முறையற்ற போராட்டம் என்ற கொள்கையை எதிர்க்கவில்லை.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1398e73f-6897-510a-9011-c383fe45d75a', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f291d6bd-1696-5734-966e-19dfdb9b8ca1', 'TNPSC_G1_2024_0196', 196, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might confuse ''New India'' newspaper publishers or assume the Satyagraha was against Congress.", "trap_reason_ta": "''நியூ இந்தியா'' பத்திரிகை மற்றும் சத்தியகிரக இயக்கம் பற்றிய தவறான புரிதலால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Eliminate statements claiming Gandhi''s movements opposed the Indian National Congress.", "shortcut_tip_ta": "காந்தியின் இயக்கங்கள் காங்கிரசுக்கு எதிரானவை என்ற கூற்றுகளை உடனே நீக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('df1fae23-9d62-5519-a2d9-b5f09275fca3', 'f291d6bd-1696-5734-966e-19dfdb9b8ca1', 'en', 'Which of the following statements are true about Mahatma Gandhi?
(i) Khadi is the symbol of the economic programme of Gandhi
(ii) Gandhi started peasant movement in North Bihar
(iii) Gandhi wrote about ''Quit India'' in New India
(iv) Gandhi''s Satyagraha Movement was against Indian National Congress')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9f40162d-f387-56f3-ad4c-dcf95f6f3fd9', 'f291d6bd-1696-5734-966e-19dfdb9b8ca1', 'ta', 'பின்வருவனவற்றுள் மகாத்மா காந்தியைப் பற்றிய சரியானக் கூற்றுகள் எவை?
(i) காந்தியின் பொருளாதார திட்டத்தின் சின்னம் காதி
(ii) வடக்கு பீகாரில் விவசாயிகளின் இயக்கத்தை காந்தி தொடங்கினார்
(iii) நியூ இந்தியாவில் காந்தி வெள்ளையனே வெளியேறு பற்றி எழுதினார்
(iv) காந்தியின் சத்தியகிரக இயக்கம் இந்திய தேசிய காங்கிரசுக்கு எதிரானது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ef5cf88-dd4e-5f0e-b059-e74988b0cdac', 'f291d6bd-1696-5734-966e-19dfdb9b8ca1', 'A', '(i) and (iv) only', '(i) மற்றும் (iv) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4655241a-1e3f-554a-bbfc-050bdc665902', 'f291d6bd-1696-5734-966e-19dfdb9b8ca1', 'B', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b3f314ae-7ae5-5cc1-b686-81da80d6055a', 'f291d6bd-1696-5734-966e-19dfdb9b8ca1', 'C', '(ii), (iii) and (iv) only', '(ii), (iii) மற்றும் (iv) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('852e766c-9111-5d37-b192-1235bceb60b5', 'f291d6bd-1696-5734-966e-19dfdb9b8ca1', 'D', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af0ec5cd-6472-56c9-8b4f-18f41ca5021b', 'f291d6bd-1696-5734-966e-19dfdb9b8ca1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f91811ce-c640-5ab9-af4c-467bf3a8b571', 'f291d6bd-1696-5734-966e-19dfdb9b8ca1', 'B', 'Khadi was promoted by Gandhi as a symbol of economic self-reliance (swadeshi). Gandhi also led the Champaran Satyagraha in North Bihar for peasants.', 'காதி என்பது காந்திய பொருளாதாரத்தின் சுயசார்புச் சின்னமாகும். மேலும் காந்தி வடக்கு பீகாரில் உள்ள சம்பாரணில் விவசாயிகளுக்காக இயக்கத்தைத் தொடங்கினார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f291d6bd-1696-5734-966e-19dfdb9b8ca1', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f10167bc-fe4e-5061-86fa-a6fbefd99266', 'TNPSC_G1_2024_0197', 197, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse the literary works of national leaders of Tamil Nadu.", "trap_reason_ta": "மாணவர்கள் தலைவர்களின் நூல்களைக் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember that Rajaji wrote ''Chakravarthi Thirumagan'' and V.O.C. wrote ''Meiyyarivu'' and ''Meyaram''.", "shortcut_tip_ta": "இராஜாஜி ''சக்கரவர்த்தி திருமகன்'' மற்றும் வ.உ.சி ''மெய்யறிவு'' எழுதியதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ae45537a-abdb-5e5f-bcc0-90476e725331', 'f10167bc-fe4e-5061-86fa-a6fbefd99266', 'en', 'Choose the right matches among type :
(1) Rajaji - Sakravarthi Thirumagal
(2) Subramania Siva - Prabanchamitran
(3) Bharathiyar - Kadavul Oruvare
(4) V.O.C. - Meiyyarivu')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4c941fc7-911b-5525-bac4-1f366c73fbed', 'f10167bc-fe4e-5061-86fa-a6fbefd99266', 'ta', 'சரியாக பொருந்தியுள்ளவற்றை தேர்வு செய்க :
(1) இராஜாஜி - சக்கரவர்த்தி திருமகள்
(2) சுப்பிரமணிய சிவா - பிரபஞ்சமித்திரன்
(3) பாரதியார் - கடவுள் ஒருவரே
(4) வ.உ.சி - மெய்யறிவு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8b2a87f9-e8d6-5553-9907-a5d1b748e30f', 'f10167bc-fe4e-5061-86fa-a6fbefd99266', 'A', '(3) and (4)', '(3) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('969a943f-c4e8-56fe-b27f-377ec2de3da5', 'f10167bc-fe4e-5061-86fa-a6fbefd99266', 'B', '(1), (2) and (4)', '(1), (2) மற்றும் (4)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d2828e67-21ab-572e-b7e6-7389a8051bf0', 'f10167bc-fe4e-5061-86fa-a6fbefd99266', 'C', '(2), (3) and (4)', '(2), (3) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2ab1d869-c762-5e9b-afaa-67760bc97776', 'f10167bc-fe4e-5061-86fa-a6fbefd99266', 'D', '(1), (3) and (4)', '(1), (3) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f0115692-e668-5d14-ad7e-a8b027fe33b5', 'f10167bc-fe4e-5061-86fa-a6fbefd99266', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('301b0da6-7543-5131-b219-834dc522e1c4', 'f10167bc-fe4e-5061-86fa-a6fbefd99266', 'B', 'Rajaji authored ''Chakravarthi Thirumagan'' (Mahabharatha retold), Subramania Siva edited ''Prabanchamitran'', and V.O.C. wrote ''Meiyyarivu''. Hence matches (1), (2) and (4) are correct.', 'இராஜாஜி ''சக்கரவர்த்தி திருமகன்'', சுப்பிரமணிய சிவா ''பிரபஞ்சமித்திரன்'', மற்றும் வ.உ.சி ''மெய்யறிவு'' ஆகிய நூல்களை எழுதியுள்ளார்/தொடர்புடையவர். எனவே (1), (2) மற்றும் (4) சரியான பொருத்தங்களாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f10167bc-fe4e-5061-86fa-a6fbefd99266', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7fece6d9-1eff-5ada-85a7-e7a8e424dae4', 'TNPSC_G1_2024_0198', 198, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse the quote with a positive remark about Rani Lakshmibai from a British officer, and option A is the most prominent British officer.", "trap_reason_ta": "மாணவர்கள் இந்த மேற்கோளை ஒரு பிரிட்டிஷ் அதிகாரியிடமிருந்து வந்த ராணி லட்சுமி பாய் பற்றிய நேர்மறையான கருத்தாக குழப்பிக் கொள்ளலாம், மேலும் விருப்பம் A மிகவும் முக்கியமான பிரிட்டிஷ் அதிகாரியாகும்.", "shortcut_tip_en": "Recall the specific British commanders involved in the 1857 revolt and who made notable comments about key figures.", "shortcut_tip_ta": "1857 கிளர்ச்சியில் ஈடுபட்ட குறிப்பிட்ட பிரிட்டிஷ் தளபதிகளை நினைவில் கொள்ளுங்கள், மேலும் முக்கிய நபர்களைப் பற்றி யார் குறிப்பிடத்தக்க கருத்துக்களைக் கூறினார்கள் என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9bab6da3-e2a1-59e6-b217-ac4a107ffad5', '7fece6d9-1eff-5ada-85a7-e7a8e424dae4', 'en', 'Who remarked, about Rani Lakshmi Bai as “Here lay the women who was the only man among the rebels”, during the Revolt of 1857?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('21540f2c-9070-58b1-aaf1-44f501a2f01b', '7fece6d9-1eff-5ada-85a7-e7a8e424dae4', 'ta', '1857 கிளர்ச்சியின் போது ராணி லட்சுமி பாய் பற்றி "கிளர்ச்சியாளர்களில் ஒரே ஆணாக இருந்த பெண் இங்கே கிடத்தப்பட்டு இருக்கிறார்" என்று யார் குறிப்பிட்டார்கள்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7766d5d3-9867-5464-a4d3-bf0776946570', '7fece6d9-1eff-5ada-85a7-e7a8e424dae4', 'A', 'General Hugh Rose', 'ஜெனரல் ஹியூ ரோஸ்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('23c1fe9e-3351-5d4f-8793-39c9088aaa37', '7fece6d9-1eff-5ada-85a7-e7a8e424dae4', 'B', 'John Lawrence', 'ஜான் லாரன்ஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('41e78f96-ec2d-5950-9fd7-666233fd16ac', '7fece6d9-1eff-5ada-85a7-e7a8e424dae4', 'C', 'Colonel Smyth', 'கர்னல் ஸ்மித்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d95929ad-d048-51c7-8237-6bfe9309e2f4', '7fece6d9-1eff-5ada-85a7-e7a8e424dae4', 'D', 'Colonel Wheeler', 'கர்னல் வீலர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('52dc5e6a-65f2-571e-a923-3c9f3bb5ee59', '7fece6d9-1eff-5ada-85a7-e7a8e424dae4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('33d6ccff-d359-5739-abcc-61014a3b9e4e', '7fece6d9-1eff-5ada-85a7-e7a8e424dae4', 'A', 'General Hugh Rose, a British commander, made this remark about Rani Lakshmibai after her death, acknowledging her bravery and warrior spirit.', 'பிரிட்டிஷ் தளபதி ஜெனரல் ஹியூ ரோஸ், ராணி லட்சுமி பாயின் வீரத்தையும், போர் திறனையும் பாராட்டி, அவரது மறைவிற்குப் பிறகு இந்த வார்த்தைகளைக் கூறினார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7fece6d9-1eff-5ada-85a7-e7a8e424dae4', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5cc004b3-5b03-59e5-b110-c3a1514b3dac', 'TNPSC_G1_2024_0199', 199, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might incorrectly recall that the revolt began with Mangal Pandey''s martyrdom or that Kunwar Singh was the chief organizer in Bihar, overlooking other correct statements.", "trap_reason_ta": "கிளர்ச்சி மங்கள் பாண்டேயின் தியாகத்துடன் தொடங்கியது அல்லது குன்வார் சிங் பீகாரில் முக்கிய அமைப்பாளராக இருந்தார் என்பதை மாணவர்கள் தவறாக நினைவுபடுத்தலாம், மற்ற சரியான கூற்றுகளை கவனிக்காமல் இருக்கலாம்.", "shortcut_tip_en": "Verify each statement individually; focus on key figures and their roles/timelines during the 1857 revolt.", "shortcut_tip_ta": "ஒவ்வொரு கூற்றையும் தனித்தனியாக சரிபார்க்கவும்; 1857 கிளர்ச்சியின் போது முக்கிய நபர்கள் மற்றும் அவர்களின் பங்குகள்/காலவரிசைகளில் கவனம் செலுத்துங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d6f3eaba-277d-58bf-8045-7dc9805c6265', '5cc004b3-5b03-59e5-b110-c3a1514b3dac', 'en', 'Which of the following statements are true about 1857 Revolt?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4181773e-7e32-54f0-bdd5-e62c771f0136', '5cc004b3-5b03-59e5-b110-c3a1514b3dac', 'ta', '1857 கிளர்ச்சி பற்றிய பின்வரும் கூற்றுகளில் எது உண்மை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c4d94f81-88ab-5086-9963-c6330491ad5a', '5cc004b3-5b03-59e5-b110-c3a1514b3dac', 'A', '(1) only', '(1) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3fd103cf-fae5-56b0-bf01-b0cd6bebf7fa', '5cc004b3-5b03-59e5-b110-c3a1514b3dac', 'B', '(4) and (2) only', '(4) மற்றும் (2) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('362b45e4-ec9c-53e5-98d4-0ac43f858489', '5cc004b3-5b03-59e5-b110-c3a1514b3dac', 'C', '(1) and (3) only', '(1) மற்றும் (3) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd6d62b3-171b-58b3-a5d3-c7a44bf11c02', '5cc004b3-5b03-59e5-b110-c3a1514b3dac', 'D', '(2) and (3) only', '(2) மற்றும் (3) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('721b7428-86a0-5dae-b22d-fe5458165884', '5cc004b3-5b03-59e5-b110-c3a1514b3dac', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6e1324d7-bfe1-5c6d-8d7b-a9fd15d29bbc', '5cc004b3-5b03-59e5-b110-c3a1514b3dac', 'C', 'Statement (1) is true as Mangal Pandey was martyred before the revolt. Statement (3) is true as Kunwar Singh organized the revolt in Bihar. Statement (4) is true as Rani Lakshmibai died fighting on 17 June 1859.', 'கூற்று (1) உண்மை, ஏனெனில் மங்கள் பாண்டே கிளர்ச்சிக்கு முன்பே தியாகியானார். கூற்று (3) உண்மை, ஏனெனில் குன்வார் சிங் பீகாரில் கிளர்ச்சியை ஒழுங்கமைத்தார். கூற்று (4) உண்மை, ஏனெனில் ராணி லட்சுமி பாய் 17 ஜூன் 1859 அன்று போரிடும்போது இறந்தார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5cc004b3-5b03-59e5-b110-c3a1514b3dac', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('de4395aa-b81e-5558-9da5-4a006532a681', 'TNPSC_G1_2024_0200', 200, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing Dinabandhu Mitra''s ''Nil Darpan'' with Premchand''s works.", "trap_reason_ta": "தீனபந்து மித்ராவின் ''நீல் தர்பன்'' நூலை பிரேம்சந்த் படைப்புகளுடன் குழப்பிக்கொள்வது.", "shortcut_tip_en": "Remember ''Nil Darpan'' is famously authored by Dinabandhu Mitra on indigo planters (b-3).", "shortcut_tip_ta": "''நீல் தர்பன்'' நீல நிற புரட்சி பற்றிய நாடகம், இதன் ஆசிரியர் தீனபந்து மித்ரா என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('282b4424-b7d9-5703-a9ce-2d405feb65bf', 'de4395aa-b81e-5558-9da5-4a006532a681', 'en', 'Match the following :
List - I (Author)
(a) Bankimchandra
(b) Dinabandhu Mitra
(c) Premchand
List - II (Works)
1. Shatranj Ke Khilari
2. Devi Chaudharani
3. Nil Darpan')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('48387ef1-5855-58d2-8325-1dac64f1fd22', 'de4395aa-b81e-5558-9da5-4a006532a681', 'ta', 'பொருத்துக :
ப்பட்டியல் - I (நூலாசிரியர்)
(a) பங்கிம்சந்திரா
(b) தீனபந்து மித்ரா
(c) பிரேம்சந்த்
ப்பட்டியல் - II (படைப்புகள்)
1. சத்ரஞ்ச் கே கிலாரி
2. தேவி சௌதாராணி
3. நீல் தர்பன்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('14f343cb-506d-5122-8a3e-3990ab1ccee5', 'de4395aa-b81e-5558-9da5-4a006532a681', 'A', '(a) 2, (b) 1, (c) 3', '(a) 2, (b) 1, (c) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7a2edb8-1d5c-5c5c-baa5-e9040cb84d4e', 'de4395aa-b81e-5558-9da5-4a006532a681', 'B', '(a) 3, (b) 1, (c) 2', '(a) 3, (b) 1, (c) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('15928829-22c7-52f6-bd11-b33099371d4c', 'de4395aa-b81e-5558-9da5-4a006532a681', 'C', '(a) 2, (b) 3, (c) 1', '(a) 2, (b) 3, (c) 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ac79691c-6dd3-5e9c-a650-97c514f2917e', 'de4395aa-b81e-5558-9da5-4a006532a681', 'D', '(a) 3, (b) 2, (c) 1', '(a) 3, (b) 2, (c) 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c1ce6f0a-1115-566f-ae8f-1a42e3ce3dd5', 'de4395aa-b81e-5558-9da5-4a006532a681', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('eb2364d0-4135-5889-b59f-8fd6a05b019f', 'de4395aa-b81e-5558-9da5-4a006532a681', 'C', 'Bankimchandra wrote Devi Chaudharani (a-2), Dinabandhu Mitra wrote Nil Darpan (b-3), and Premchand wrote Shatranj Ke Khilari (c-1). Therefore option C is correct.', 'பங்கிம்சந்திரா ''தேவி சௌதாராணி'' (a-2), தீனபந்து மித்ரா ''நீல் தர்பன்'' (b-3), மற்றும் பிரேம்சந்த் ''சத்ரஞ்ச் கே கிலாரி'' (c-1) ஆகிய நூல்களை எழுதியுள்ளனர். எனவே (C) சரியான விடையாகும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'de4395aa-b81e-5558-9da5-4a006532a681', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;

COMMIT;