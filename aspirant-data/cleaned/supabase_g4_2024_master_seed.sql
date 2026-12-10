-- ===================================================================
-- Aspirant Question Bank Batch: 200 Questions
-- ===================================================================
BEGIN;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b130d2be-2ab3-514a-b27a-5cda9fb5f103', 'TNPSC_G4_2024_0001', 1, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('836104e3-141b-58ad-b8bf-ba4e514c75f6', 'b130d2be-2ab3-514a-b27a-5cda9fb5f103', 'en', 'The finite verb form of the root word ''var''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4c3e6202-7eea-55ee-8258-efcaf5a7144d', 'b130d2be-2ab3-514a-b27a-5cda9fb5f103', 'ta', '''வர'' என்ற வேர்ச்சொல்லின் வினைமுற்று')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('010a3751-3f83-5efd-a73b-5c386c9aa625', 'b130d2be-2ab3-514a-b27a-5cda9fb5f103', 'A', 'வந்தான்', 'வந்தான்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3db2b4af-a13e-53ab-91e4-69266aa77033', 'b130d2be-2ab3-514a-b27a-5cda9fb5f103', 'B', 'வந்த', 'வந்த', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f66b3780-e7cc-56d1-8452-693ec6ae1b28', 'b130d2be-2ab3-514a-b27a-5cda9fb5f103', 'C', 'வந்து', 'வந்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0a292ffc-47b6-58ef-b257-8536dcb8f8ad', 'b130d2be-2ab3-514a-b27a-5cda9fb5f103', 'D', 'வந்தவர்', 'வந்தவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('48779415-8352-522b-9220-009427d608cf', 'b130d2be-2ab3-514a-b27a-5cda9fb5f103', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1fececcf-646a-5393-815f-b396fc295ece', 'b130d2be-2ab3-514a-b27a-5cda9fb5f103', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b130d2be-2ab3-514a-b27a-5cda9fb5f103', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5b79a1b7-49bc-52f4-9310-50d15b1e321b', 'TNPSC_G4_2024_0002', 2, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('66f13101-ef8a-5254-a863-7e6bf1d1f53a', '5b79a1b7-49bc-52f4-9310-50d15b1e321b', 'en', 'Identify the type of sentence: ''Raman came''.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6761ee5f-c827-5702-8586-159753ce6297', '5b79a1b7-49bc-52f4-9310-50d15b1e321b', 'ta', 'ராமன் வந்தான் - எவ்வகைத் தொடர் என அறிந்து எழுது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9071d935-126b-505c-a70b-7c8864ad7067', '5b79a1b7-49bc-52f4-9310-50d15b1e321b', 'A', 'வினைமுற்றுத் தொடர்', 'வினைமுற்றுத் தொடர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bad76e9f-dd46-5db2-bba8-fd32813ed9e9', '5b79a1b7-49bc-52f4-9310-50d15b1e321b', 'B', 'எழுவாய் தொடர்', 'எழுவாய் தொடர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d18ca67-99a7-5807-9393-78e3afd36971', '5b79a1b7-49bc-52f4-9310-50d15b1e321b', 'C', 'பெயர்ச்சொல் தொடர்', 'பெயர்ச்சொல் தொடர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('74ee9d94-96ed-5d20-9d22-552209aa638a', '5b79a1b7-49bc-52f4-9310-50d15b1e321b', 'D', 'வினையெச்சத் தொடர்', 'வினையெச்சத் தொடர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('832bc6de-dc88-5fda-b9c2-c48d4c6e3e40', '5b79a1b7-49bc-52f4-9310-50d15b1e321b', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a5e01a11-2c26-559f-b521-69784e53f9bd', '5b79a1b7-49bc-52f4-9310-50d15b1e321b', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5b79a1b7-49bc-52f4-9310-50d15b1e321b', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('85b34104-7a99-5d96-b56d-35a3b6b82f03', 'TNPSC_G4_2024_0003', 3, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('244df2d5-79cf-5473-b63d-4cbf402c2f56', '85b34104-7a99-5d96-b56d-35a3b6b82f03', 'en', 'When the first letter of the first, third, and fourth feet in a line are in harmony, and the second letter rhymes, it is called a _______ rhyme.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0e57510a-50cc-5794-a035-ec174ea1b11e', '85b34104-7a99-5d96-b56d-35a3b6b82f03', 'ta', 'ஓர் அடியுள் முதல், மூன்று, நாலாம் சீர்களில் முதலெழுத்து அளவொத்து நிற்க, இரண்டாம் எழுத்து ஒன்றிவரத் தொடுப்பது _______ எதுகை ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe00b3ed-0828-5b55-a85f-9a6a1557cfd6', '85b34104-7a99-5d96-b56d-35a3b6b82f03', 'A', 'கூழை எதுகை', 'கூழை எதுகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5a6dd9e8-8b2d-5a06-a9b1-84eec2814219', '85b34104-7a99-5d96-b56d-35a3b6b82f03', 'B', 'கீழ்க்கதுவாய் எதுகை', 'கீழ்க்கதுவாய் எதுகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f102c999-5b93-5cdc-b998-6fba8453ea76', '85b34104-7a99-5d96-b56d-35a3b6b82f03', 'C', 'ஒருஉ எதுகை', 'ஒருஉ எதுகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('35db3c12-e6ac-58d9-960d-8ee2b9a75267', '85b34104-7a99-5d96-b56d-35a3b6b82f03', 'D', 'மேற்கதுவாய் எதுகை', 'மேற்கதுவாய் எதுகை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0bd83118-a497-5f3a-8621-f8b4ccf312a2', '85b34104-7a99-5d96-b56d-35a3b6b82f03', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7f3a3e04-ad79-5543-a1cc-c75fa8e46ea9', '85b34104-7a99-5d96-b56d-35a3b6b82f03', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '85b34104-7a99-5d96-b56d-35a3b6b82f03', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a5f521c5-2188-558a-b42e-f950fb24fe27', 'TNPSC_G4_2024_0004', 4, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('31bf93e5-2c63-59e9-ba55-fda13da7101b', 'a5f521c5-2188-558a-b42e-f950fb24fe27', 'en', 'The meaning of this word is ''wet world''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a167fa8d-416b-5713-8500-0160e9d08506', 'a5f521c5-2188-558a-b42e-f950fb24fe27', 'ta', 'இச்சொல்லின் பொருள் நனைந்தலை உலகம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('59756b7c-bac2-5e8b-a0eb-ef455c3c4b88', 'a5f521c5-2188-558a-b42e-f950fb24fe27', 'A', 'Vast world', 'அகன்ற உலகம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7e9c68da-bf9f-5634-86a7-d0412d56d07d', 'a5f521c5-2188-558a-b42e-f950fb24fe27', 'B', 'Water-surrounded world', 'நீர் சூழ் உலகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('131ba33a-90e1-5e7d-b2cd-1a3540e70763', 'a5f521c5-2188-558a-b42e-f950fb24fe27', 'C', 'Mountain-surrounded world', 'மலை சூழ் உலகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('115060cb-f010-5ccf-b4eb-c29ef35e5dc2', 'a5f521c5-2188-558a-b42e-f950fb24fe27', 'D', 'Rain-giving world', 'மழை தரும் உலகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('91494c1b-e06f-5dda-947c-91d6a8541be8', 'a5f521c5-2188-558a-b42e-f950fb24fe27', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c0275d09-eff2-5af2-84f0-6cb0513e7cd3', 'a5f521c5-2188-558a-b42e-f950fb24fe27', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a5f521c5-2188-558a-b42e-f950fb24fe27', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ab1aed5b-f354-5d2d-b062-af28b0b957e6', 'TNPSC_G4_2024_0005', 5, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('19f2efc9-b6e2-5c03-8ca6-0fd00e070a71', 'ab1aed5b-f354-5d2d-b062-af28b0b957e6', 'en', 'Complete the proverb. Leaves protect the tree.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1a5009f7-815f-538b-ab5b-bb68a39a1e74', 'ab1aed5b-f354-5d2d-b062-af28b0b957e6', 'ta', 'பழுமொழியினை நிறைய செய்க.
மரத்தை இலை காக்கும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0305bf7e-5944-50e0-959b-2c17e34f16e0', 'ab1aed5b-f354-5d2d-b062-af28b0b957e6', 'A', 'Rain protects honor', 'மானத்தை மழை காக்கும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc41f681-7155-55a7-b46b-ba1b06a5a1c9', 'ab1aed5b-f354-5d2d-b062-af28b0b957e6', 'B', 'Goodness protects the crop', 'பயிரை குணம் காக்கும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d353766e-36ac-586e-835c-d9c3864ebada', 'ab1aed5b-f354-5d2d-b062-af28b0b957e6', 'C', 'Money protects honor', 'மானத்தைப் பணம் காக்கும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dcb2b9d7-2148-56a7-926c-0d570eb26177', 'ab1aed5b-f354-5d2d-b062-af28b0b957e6', 'D', 'Words protect life', 'உயிரைச் சொல் காக்கும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('25de81a3-770a-5c12-877d-c7c329cd701d', 'ab1aed5b-f354-5d2d-b062-af28b0b957e6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c8926f01-b7b7-52ef-8300-2be110bbe9d8', 'ab1aed5b-f354-5d2d-b062-af28b0b957e6', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ab1aed5b-f354-5d2d-b062-af28b0b957e6', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2d94dec9-549a-5082-b7c0-8d7fa2b2ab15', 'TNPSC_G4_2024_0006', 6, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('08771ca6-46d1-599c-9768-6838850c3e0f', '2d94dec9-549a-5082-b7c0-8d7fa2b2ab15', 'en', 'Identify the alliterative word. Nandavanam opened its eyes, took Tamil flowers, with song and music, have you come to be praised by the world!')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9ee2388c-2cc9-5ca9-9eed-1c2009843447', '2d94dec9-549a-5082-b7c0-8d7fa2b2ab15', 'ta', 'மோனைச் சொல்லைக் கண்டறி.
நந்தவனம் கண் திறந்தது
நற்றமிழ்ப் பூ எடுத்தது
பண்ணோடு பாடிசைத்துப்
பார் போற்ற வந்தாயோ!')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4c54268d-7f11-5f88-aec2-91b5148b51ad', '2d94dec9-549a-5082-b7c0-8d7fa2b2ab15', 'A', 'Eye - with song', 'கண் - பண்ணோடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce4f80db-d401-564e-8b59-770ec4708176', '2d94dec9-549a-5082-b7c0-8d7fa2b2ab15', 'B', 'Garden - good Tamil', 'நந்தவனம் - நற்றமிழ்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('93f8ab82-eb07-5ad3-ade0-c149fe396688', '2d94dec9-549a-5082-b7c0-8d7fa2b2ab15', 'C', 'With song - have you come', 'பண்ணோடு - வந்தாயோ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e423cc3e-fbb4-545f-b9f9-38011dd04c2a', '2d94dec9-549a-5082-b7c0-8d7fa2b2ab15', 'D', 'Opened - good Tamil', 'திறந்தது - நற்றமிழ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e0f7b723-7cea-57b0-bb0d-f1a90a085471', '2d94dec9-549a-5082-b7c0-8d7fa2b2ab15', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8c0c6eec-e128-5b93-aa52-8558038132f2', '2d94dec9-549a-5082-b7c0-8d7fa2b2ab15', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2d94dec9-549a-5082-b7c0-8d7fa2b2ab15', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bd2904c0-3106-507b-971c-01de8915aad0', 'TNPSC_G4_2024_0007', 7, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d6a8734c-8fe6-5b19-92e6-b31f32a4fe7f', 'bd2904c0-3106-507b-971c-01de8915aad0', 'en', 'Choose the appropriate meaning. ''Like a man who poured out a sack of paddy''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4b0a8d50-8f2f-5bc7-98aa-7fcca11693a6', 'bd2904c0-3106-507b-971c-01de8915aad0', 'ta', 'பொருத்தமான பொருளைத் தேர்வு செய்க.
''நெல்விோக்காய் மூட்டையைக் கொட்டினார் போல''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('948ced20-f823-590b-9a43-376b3b4635cf', 'bd2904c0-3106-507b-971c-01de8915aad0', 'A', 'Useless action', 'பயனற்ற செயல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d4a527a-6e33-5ce2-a8de-6a6664764508', 'bd2904c0-3106-507b-971c-01de8915aad0', 'B', 'Accidental event', 'தற்செயல் நிகழ்வு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4fc6ed30-b5e2-573f-b88f-cd86094a5239', 'bd2904c0-3106-507b-971c-01de8915aad0', 'C', 'Abundantly without hindrance', 'தடையின்றி மிகுதியாக', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('08d825cb-d8fd-5a37-80d2-eb75be696dde', 'bd2904c0-3106-507b-971c-01de8915aad0', 'D', 'Disunity', 'ஒற்றுமையின்மை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0bee9888-24cb-5c64-823c-f5f60bde98a9', 'bd2904c0-3106-507b-971c-01de8915aad0', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e38ae3c1-06b4-56b1-a7a8-5614efa13424', 'bd2904c0-3106-507b-971c-01de8915aad0', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bd2904c0-3106-507b-971c-01de8915aad0', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b225cc05-e72e-5ba9-a8a3-ad599d2b47d6', 'TNPSC_G4_2024_0008', 8, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bb2ea2a6-1172-59b3-95b4-20d18564a421', 'b225cc05-e72e-5ba9-a8a3-ad599d2b47d6', 'en', 'Meenakshi Sundaranar is a specialist in singing hymns about temples.
(A) What are temple hymns?
(B) How many types of temple hymns are there?
(C) How did Meenakshi Sundaranar sing temple hymns?
(D) Who is a specialist in singing temple hymns?
(E) Don''t know the answer')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('90956c9b-77ac-540d-a2ec-cb09c8a91349', 'b225cc05-e72e-5ba9-a8a3-ad599d2b47d6', 'ta', 'மீனாட்சி சுந்தரனார் தல புராணங்களைப் பாடுவதில் சிறந்தவர்.
(A) தல புராணங்கள் என்றால் என்ன?
(B) தல புராணங்கள் எத்தனை வகைப்படும்?
(C) மீனாட்சி சுந்தரனார் தல புராணங்களை எப்படிப் பாடினார்?
(D) தல புராணங்களைப் பாடுவதில் சிறந்தவர் யார்?
(E) விடை தெரியவில்லை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('33cc7aaf-4211-50f1-b4b4-75cde75cd4c4', 'b225cc05-e72e-5ba9-a8a3-ad599d2b47d6', 'A', 'What are temple hymns?', 'தல புராணங்கள் என்றால் என்ன?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c077dcc7-cdc8-54a2-82c7-041fe493baf8', 'b225cc05-e72e-5ba9-a8a3-ad599d2b47d6', 'B', 'How many types of temple hymns are there?', 'தல புராணங்கள் எத்தனை வகைப்படும்?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('20a1e012-8cb4-52b9-a86a-a1e5adb284d5', 'b225cc05-e72e-5ba9-a8a3-ad599d2b47d6', 'C', 'How did Meenakshi Sundaranar sing temple hymns?', 'மீனாட்சி சுந்தரனார் தல புராணங்களை எப்படிப் பாடினார்?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9bc0cb0c-d92b-5e2b-ac6b-62450aa83ec0', 'b225cc05-e72e-5ba9-a8a3-ad599d2b47d6', 'D', 'Who is a specialist in singing temple hymns?', 'தல புராணங்களைப் பாடுவதில் சிறந்தவர் யார்?', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bb1a0d26-3f4a-584d-9688-c79ba560decd', 'b225cc05-e72e-5ba9-a8a3-ad599d2b47d6', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2e95d4dd-6549-5846-9922-f5b86cd092f5', 'b225cc05-e72e-5ba9-a8a3-ad599d2b47d6', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b225cc05-e72e-5ba9-a8a3-ad599d2b47d6', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e30fe143-512f-5fe5-9d9c-650147bcdc17', 'TNPSC_G4_2024_0009', 9, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7d0a8f49-6ca3-5470-bafd-9b7e9f7859b9', 'e30fe143-512f-5fe5-9d9c-650147bcdc17', 'en', 'Senthamizh - Give the grammatical note.
(A) Rule for singular gender verb
(B) Second case compound
(C) Quality compound
(D) Verb compound
(E) Don''t know the answer')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('326e9188-00d6-5639-86d8-b4bd52768843', 'e30fe143-512f-5fe5-9d9c-650147bcdc17', 'ta', 'செந்தமிழ் - இலக்கணக் குறிப்பு தருக.
(A) ஒன்றன் பால் வினைமுற்று விதி
(B) இரண்டாடம் வேற்றுமைத் தொகை
(C) பண்புத் தொகை
(D) வினையத் தொகை
(E) விடை தெரியவில்லை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6f2eebaa-7035-5437-910e-fcac7db04e38', 'e30fe143-512f-5fe5-9d9c-650147bcdc17', 'A', 'Rule for singular gender verb', 'ஒன்றன் பால் வினைமுற்று விதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('69e6224b-5a69-58cb-b7a8-6890f9fc55c3', 'e30fe143-512f-5fe5-9d9c-650147bcdc17', 'B', 'Second case compound', 'இரண்டாடம் வேற்றுமைத் தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e27324ec-666c-5865-9260-bc4930d131b6', 'e30fe143-512f-5fe5-9d9c-650147bcdc17', 'C', 'Quality compound', 'பண்புத் தொகை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('94436eb7-5d25-5b65-9ca0-3ea171d2eb4d', 'e30fe143-512f-5fe5-9d9c-650147bcdc17', 'D', 'Verb compound', 'வினையத் தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a952ab0a-2f17-5e6f-ad7b-395901e08690', 'e30fe143-512f-5fe5-9d9c-650147bcdc17', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5cf57a8b-bae4-5cbd-9cc3-28ce67c5aded', 'e30fe143-512f-5fe5-9d9c-650147bcdc17', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e30fe143-512f-5fe5-9d9c-650147bcdc17', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c696c4af-a55f-5262-bc69-6b891c0daeb3', 'TNPSC_G4_2024_0010', 10, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d4002638-4cf6-5675-a1b3-bc7d26805109', 'c696c4af-a55f-5262-bc69-6b891c0daeb3', 'en', '''Kavya Darshanam'' is a Tamil translation of the Sanskrit work.
(A) Maravalaiyarai
(B) Thandiyalangaram
(C) Divakara Nikandu
(D) Pingala Nikandu
(E) Don''t know the answer')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('caa12051-226d-5b7b-b674-7e151ad8e5b8', 'c696c4af-a55f-5262-bc69-6b891c0daeb3', 'ta', '''காவ்ய தரிசனம்'' எனும் வடமொழி நூலின் தமிழ் நூலாக அமைந்தது.
(A) மாறவளையாரை
(B) தண்டியலங்காரம்
(C) திவாகர நிகண்டு
(D) பிங்கல நிகண்டு
(E) விடை தெரியவில்லை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b82b6a9c-41e3-5978-b5d9-133a971b5037', 'c696c4af-a55f-5262-bc69-6b891c0daeb3', 'A', 'Maravalaiyarai', 'மாறவளையாரை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a341b5b7-6fc5-5bcc-b242-406665a5be5d', 'c696c4af-a55f-5262-bc69-6b891c0daeb3', 'B', 'Thandiyalangaram', 'தண்டிலங்காரம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19f23e3e-c7ba-564f-8f0b-5a7ffba26743', 'c696c4af-a55f-5262-bc69-6b891c0daeb3', 'C', 'Divakara Nikandu', 'திவாகர நிகண்டு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a5a4def2-42c4-57f6-9f7f-5db4ebf6d90f', 'c696c4af-a55f-5262-bc69-6b891c0daeb3', 'D', 'Pingala Nikandu', 'பிங்கல நிகண்டு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f76c354b-8ceb-5c91-9ab4-3eebfbe0df53', 'c696c4af-a55f-5262-bc69-6b891c0daeb3', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2c480d5d-e8fc-5ffb-bf38-502ab6379a18', 'c696c4af-a55f-5262-bc69-6b891c0daeb3', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c696c4af-a55f-5262-bc69-6b891c0daeb3', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b1427341-514a-586c-879a-16bb54e9a60a', 'TNPSC_G4_2024_0011', 11, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0d0e7497-61e4-53ae-8a70-acddb9487bc8', 'b1427341-514a-586c-879a-16bb54e9a60a', 'en', 'Arrange the words to form a sentence.
(A) Kings join and flow the beginning
(B) Enemies kings join and flow
(C) Enemies join kings flow
(D) Kings join the beginning flow
(E) Don''t know the answer')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('05cc6df3-dce1-5795-bd79-fb13c7e9fba2', 'b1427341-514a-586c-879a-16bb54e9a60a', 'ta', 'சொற்களை ஒழுங்குப்படுத்தி சொற்றொடர் ஆக்குக.
(A) வேந்தர்சேர்ந்து ஒழுகுவார் இதல்
(B) இகல்வேந்தர் சேர்ந்து ஒழுகு வார்
(C) இகல்சேர்ந்து வேந்தர் ஒழுகு
(D) வேந்தர்சேர்ந்து இதல் ஒழுகு
(E) விடை தெரியவில்லை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('72af72a0-ec0c-5520-ab70-e53019e84ca4', 'b1427341-514a-586c-879a-16bb54e9a60a', 'A', 'Kings join and flow the beginning', 'வேந்தர்சேர்ந்து ஒழுகுவார் இதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('181fe78a-292d-5395-8df4-dc4b63a7b4fe', 'b1427341-514a-586c-879a-16bb54e9a60a', 'B', 'Enemies kings join and flow', 'இகல்வேந்தர் சேர்ந்து ஒழுகு வார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('507701c2-ff99-5c10-8842-94c9d471e672', 'b1427341-514a-586c-879a-16bb54e9a60a', 'C', 'Enemies join kings flow', 'இகல்சேர்ந்து வேந்தர் ஒழுகு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('65cc5010-abbf-55f4-990a-08a83d9c2303', 'b1427341-514a-586c-879a-16bb54e9a60a', 'D', 'Kings join the beginning flow', 'வேந்தர்சேர்ந்து இதல் ஒழுகு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a8818bde-21a9-5251-a924-db69b47cb9d2', 'b1427341-514a-586c-879a-16bb54e9a60a', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b1e69fc5-f934-5d66-b8ea-e1fba3cf57a7', 'b1427341-514a-586c-879a-16bb54e9a60a', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b1427341-514a-586c-879a-16bb54e9a60a', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0a4e9972-dbc1-5c5c-a7b9-08d257880e29', 'TNPSC_G4_2024_0012', 12, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f95b9543-5b0e-5784-8bad-db87d1294a1f', '0a4e9972-dbc1-5c5c-a7b9-08d257880e29', 'en', 'Remove the traditional errors and write.
They thatched the house nearby.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9ae619a3-dbb1-57fd-90fa-35cd7d5f1309', '0a4e9972-dbc1-5c5c-a7b9-08d257880e29', 'ta', 'மரபுப் பிழைகளை நீக்கி எழுதுக.
இல்லத்தின் அருகே புதிதாகக் கூரை போட்டனர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('23833ea3-8a02-5fc1-9260-9585ca8e3d46', '0a4e9972-dbc1-5c5c-a7b9-08d257880e29', 'A', 'thatched', 'கூரை வேய்ந்தனர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b78a57d-b73e-5e53-8d5b-5fbb3f7b0949', '0a4e9972-dbc1-5c5c-a7b9-08d257880e29', 'B', 'dismantled the roof', 'கூரை முடைந்தனர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2ee91bf-6bba-5bac-8830-fbfc50d038db', '0a4e9972-dbc1-5c5c-a7b9-08d257880e29', 'C', 'made the roof', 'கூரை செய்தனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('251cbcaf-ef78-5fa5-91c7-d5e38b963b29', '0a4e9972-dbc1-5c5c-a7b9-08d257880e29', 'D', 'wove the roof', 'கூரை வனைந்தனர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a7b93810-b0a5-5a10-9fb9-1b23bb29a2ef', '0a4e9972-dbc1-5c5c-a7b9-08d257880e29', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('bc505589-3895-511e-b3d5-fafde2208a1c', '0a4e9972-dbc1-5c5c-a7b9-08d257880e29', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0a4e9972-dbc1-5c5c-a7b9-08d257880e29', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('42b4316e-2f2d-54da-9ae0-c5ff6ed3dcfe', 'TNPSC_G4_2024_0013', 13, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e9db831a-cf07-52d8-8d04-6a8543322a78', '42b4316e-2f2d-54da-9ae0-c5ff6ed3dcfe', 'en', 'Find the unsuitable word.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('18993c41-90c0-5731-ac6e-286892a5ce9f', '42b4316e-2f2d-54da-9ae0-c5ff6ed3dcfe', 'ta', 'பொருந்தாத சொல்லைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4b054fd2-6023-527f-aec3-f1a20e4931cd', '42b4316e-2f2d-54da-9ae0-c5ff6ed3dcfe', 'A', 'Seppal osai', 'செப்பல் ஓசை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3374f6b2-b3a2-56e6-a111-3c9dd3a6662b', '42b4316e-2f2d-54da-9ae0-c5ff6ed3dcfe', 'B', 'Thullal osai', 'துள்ளல் ஓசை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6125f581-cd0b-5d70-97c8-02b6ff01feac', '42b4316e-2f2d-54da-9ae0-c5ff6ed3dcfe', 'C', 'Agal osai', 'அகவல் ஓசை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aa0b5c88-eeff-579b-978f-e356ee7e31e7', '42b4316e-2f2d-54da-9ae0-c5ff6ed3dcfe', 'D', 'Yengalisai osai', 'ஏங்கலிசை ஓசை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3ae364cf-1861-54c6-b2d4-feecdac4bfee', '42b4316e-2f2d-54da-9ae0-c5ff6ed3dcfe', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8679f57d-57a9-52a7-8230-b901d701ec91', '42b4316e-2f2d-54da-9ae0-c5ff6ed3dcfe', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '42b4316e-2f2d-54da-9ae0-c5ff6ed3dcfe', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('aa543618-9046-588f-b634-b266250a10c2', 'TNPSC_G4_2024_0014', 14, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1bcb1841-9184-5c53-a286-abbc28903d06', 'aa543618-9046-588f-b634-b266250a10c2', 'en', 'Knowing the opposite word:
Inspiration')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a62b1e32-3728-5040-9310-8fddad8fbe30', 'aa543618-9046-588f-b634-b266250a10c2', 'ta', 'எதிர்ச்சொல் அறிதல் :
ஊக்கம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('27e9b3e7-d33c-5200-9151-9d592ac599fc', 'aa543618-9046-588f-b634-b266250a10c2', 'A', 'Interest', 'ஆர்வம', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('09669537-1a72-5de0-bc32-57351f78b082', 'aa543618-9046-588f-b634-b266250a10c2', 'B', 'Enthusiasm', 'உற்சாகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a04c2f9f-c7d5-58ef-b808-e70ffcc1baee', 'aa543618-9046-588f-b634-b266250a10c2', 'C', 'Tiredness', 'சோர்வு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fa87f54a-6580-5ef1-b61c-45cfc586d570', 'aa543618-9046-588f-b634-b266250a10c2', 'D', 'Clarity', 'தெளிவு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0455efb9-e42b-5c36-997e-0fce28375952', 'aa543618-9046-588f-b634-b266250a10c2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('46b6c34a-a89f-5a59-822e-6752a7d67de5', 'aa543618-9046-588f-b634-b266250a10c2', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'aa543618-9046-588f-b634-b266250a10c2', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3fbe8b50-d6bd-5577-914c-fbf28f246e8a', 'TNPSC_G4_2024_0015', 15, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0d37c4c3-40a7-5179-ae67-8caf1d3beb89', '3fbe8b50-d6bd-5577-914c-fbf28f246e8a', 'en', 'Separate and write:
Separate and write the word ''Neermozhi''.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3390c973-4de2-52c7-bb9b-0235b41d9648', '3fbe8b50-d6bd-5577-914c-fbf28f246e8a', 'ta', 'பிரித்து எழுதுக :
''நீர்மழை'' என்பதைப் பிரித்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0b751136-e7b3-5068-b784-0159cfad3c8e', '3fbe8b50-d6bd-5577-914c-fbf28f246e8a', 'A', 'Neer + Mazhai', 'நீர் + மழை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('114b349f-cac5-568b-8286-aa554283e329', '3fbe8b50-d6bd-5577-914c-fbf28f246e8a', 'B', 'Neel + Mazhai', 'நீள் + மழை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f29ff795-591d-5e2e-804b-620797534770', '3fbe8b50-d6bd-5577-914c-fbf28f246e8a', 'C', 'Neer + Uzhaippu', 'நீர் + உழைப்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('37d345f5-6b22-50da-b1c0-d20678b1e724', '3fbe8b50-d6bd-5577-914c-fbf28f246e8a', 'D', 'Neer + Uzhaippu', 'நீர் + உழைப்பு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cfcbc0d3-44e4-59c0-ab73-f8813dd5c54a', '3fbe8b50-d6bd-5577-914c-fbf28f246e8a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f2bbcc85-e42a-502e-860f-ec925ce04346', '3fbe8b50-d6bd-5577-914c-fbf28f246e8a', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3fbe8b50-d6bd-5577-914c-fbf28f246e8a', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4921b96b-cc04-58c6-8233-6577c97f0f53', 'TNPSC_G4_2024_0016', 16, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0e6ff07f-b058-5c96-9556-96063422d665', '4921b96b-cc04-58c6-8233-6577c97f0f53', 'en', 'Birds in the first line, in the second line, in the third line, in the fourth line -
Which type of alliteration is used in the given text?

(A) Initial alliteration
(C) Rhyming alliteration
(E) Not sure
(B) Second letter alliteration
(D) Fifth letter alliteration')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b71f66c4-5180-5266-a670-374ba4ee55f9', '4921b96b-cc04-58c6-8233-6577c97f0f53', 'ta', 'பறவைகள் கோடியில் எக்குறிகளை அன்று ஈயில் நடமாடக் கோடியில் நும்பிற்கு அங்கு ஆக்காநடமாடக் கோடியில் நும்பிற்கு அன்று ஈயில்
- ஒப்படைவில் பயின்று வந்துள்ள மோனை

(A) இ D னை மோனை
(C) பொnப்பு மோனை
(E) டை தெளியவில்லை
(B) 2 மோனை
(D) 5 மோனை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4a0ad784-4d46-5665-ace4-003cd6b52a1b', '4921b96b-cc04-58c6-8233-6577c97f0f53', 'A', 'Initial alliteration', 'இ D னை மோனை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6fd83b35-24d8-531d-afd1-64f97e241a85', '4921b96b-cc04-58c6-8233-6577c97f0f53', 'B', 'Second letter alliteration', '2 மோனை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e401de93-dde0-574a-9d99-a4ba6b62ff15', '4921b96b-cc04-58c6-8233-6577c97f0f53', 'C', 'Rhyming alliteration', 'பொnப்பு மோனை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f39ab673-34b5-55ea-90d2-09595f65714d', '4921b96b-cc04-58c6-8233-6577c97f0f53', 'D', 'Fifth letter alliteration', '5 மோனை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5216b35d-b5ed-5529-a0ab-ed8549163cfb', '4921b96b-cc04-58c6-8233-6577c97f0f53', 'E', 'Not sure', 'டை தெளியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a648a7ea-755c-5852-92f0-73a3509414cc', '4921b96b-cc04-58c6-8233-6577c97f0f53', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4921b96b-cc04-58c6-8233-6577c97f0f53', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9514c8ed-e108-568e-b146-611f6eb7a110', 'TNPSC_G4_2024_0017', 17, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('64fcd614-0185-5b51-8506-4b18dcc68560', '9514c8ed-e108-568e-b146-611f6eb7a110', 'en', 'Identify the type of sentence.

(A) Declarative sentence
(C) Interrogative sentence
(E) Not sure
(B) Imperative sentence
(D) Causative sentence')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('66138caf-1018-558a-9203-268b7f5bcfc7', '9514c8ed-e108-568e-b146-611f6eb7a110', 'ta', 'எவ்வகை வாக்கியம் என அறிக.

பக்கணைப் பற்க்கா

(A) செய்தி வாக்கியம்
(C) வினா வாக்கியம்
(E) டை தெளியவில்லை
(B) கட்டளை வாக்கியம்
(D) பிறவினை வாக்கியம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6dca0ad0-c5b6-526b-bb30-9d5f0bbcebca', '9514c8ed-e108-568e-b146-611f6eb7a110', 'A', 'Declarative sentence', 'செய்தி வாக்கியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af2ea891-e642-5c78-91ac-2fa158cb05e9', '9514c8ed-e108-568e-b146-611f6eb7a110', 'B', 'Imperative sentence', 'கட்டளை வாக்கியம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8de38e1b-1262-5e6f-bc94-30bb42403b81', '9514c8ed-e108-568e-b146-611f6eb7a110', 'C', 'Interrogative sentence', 'வினா வாக்கியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('87d36bee-4db2-534b-93e8-33b5f916461b', '9514c8ed-e108-568e-b146-611f6eb7a110', 'D', 'Causative sentence', 'பிறவினை வாக்கியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c477740b-8c35-5a73-b975-498356925f3c', '9514c8ed-e108-568e-b146-611f6eb7a110', 'E', 'Not sure', 'டை தெளியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1cdd7aad-6430-5d2d-9db9-5e792310d2be', '9514c8ed-e108-568e-b146-611f6eb7a110', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9514c8ed-e108-568e-b146-611f6eb7a110', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b338414c-f121-5df8-9669-1752b7454390', 'TNPSC_G4_2024_0018', 18, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('efcde185-2b66-5c43-a333-60d46a6cb12b', 'b338414c-f121-5df8-9669-1752b7454390', 'en', 'Identify the grammatical description of ''இமிழ்நிலை''.

(A) Adjectival compound
(C) Adverbial participle noun
(E) Not sure
(B) Verbal compound
(D) Finite verb')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('afeff767-a414-5c0d-9ddb-97a67bc0422e', 'b338414c-f121-5df8-9669-1752b7454390', 'ta', 'இமிழ்நிலை - இலக்கணக் குறிப்பு அறிக.

(A) பண்புத் தொகை
(C) வினையாலணயும் பெயர்
(E) டை தெளியவில்லை
(B) வினைத் தொகை
(D) வினையமுற்று')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ad793e2d-9961-5a82-9fd2-bf69f8c6a85c', 'b338414c-f121-5df8-9669-1752b7454390', 'A', 'Adjectival compound', 'பண்புத் தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d657a52-fd83-5892-a792-7dda6df4d42f', 'b338414c-f121-5df8-9669-1752b7454390', 'B', 'Verbal compound', 'வினைத் தொகை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7575daab-a0c9-5a08-81bf-850cb1d42def', 'b338414c-f121-5df8-9669-1752b7454390', 'C', 'Adverbial participle noun', 'வினையாலணயும் பெயர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('16165140-a80d-5ef6-bdf2-21b3cf796f11', 'b338414c-f121-5df8-9669-1752b7454390', 'D', 'Finite verb', 'வினையமுற்று', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44342726-11da-5963-a5ab-1d202331099a', 'b338414c-f121-5df8-9669-1752b7454390', 'E', 'Not sure', 'டை தெளியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a9373b85-814a-551a-99ed-5138d749e39b', 'b338414c-f121-5df8-9669-1752b7454390', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b338414c-f121-5df8-9669-1752b7454390', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5f66e346-f851-554e-8636-73b3ad65ac05', 'TNPSC_G4_2024_0019', 19, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2fbeedd2-a74f-502f-99b8-7f31c83a190c', '5f66e346-f851-554e-8636-73b3ad65ac05', 'en', '''மழ்ல்கை குபுள்எள்'' is a type of:

(A) Metonymy (Substance noun)
(C) Metonymy (Object noun)
(E) Not sure
(B) Metonymy (Action noun)
(D) Metonymy (Time noun)')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('005c3ece-34de-5069-802f-9908f40d5274', '5f66e346-f851-554e-8636-73b3ad65ac05', 'ta', 'மழ்ல்கை குபுள்எள் என்பது

(A) பண்பாகு பெயர்
(C) பொருளாகு பெயர்
(E) டை தெளியவில்லை
(B) தொழிற்பெயரகு பெயர்
(D) காலவாகு பெயர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c4985b42-491a-511c-8371-511412285830', '5f66e346-f851-554e-8636-73b3ad65ac05', 'A', 'Metonymy (Substance noun)', 'பண்பாகு பெயர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1b9cf84-a7be-5788-8d08-b70a8b7746e1', '5f66e346-f851-554e-8636-73b3ad65ac05', 'B', 'Metonymy (Action noun)', 'தொழிற்பெயரகு பெயர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4031b7c9-16cd-5219-88b0-0a8e23a28738', '5f66e346-f851-554e-8636-73b3ad65ac05', 'C', 'Metonymy (Object noun)', 'பொருளாகு பெயர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2e500316-0892-53e4-8d36-fb2b916e5202', '5f66e346-f851-554e-8636-73b3ad65ac05', 'D', 'Metonymy (Time noun)', 'காலவாகு பெயர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('460d17cc-79f5-54b4-ae1f-dc1d1c7bc2e9', '5f66e346-f851-554e-8636-73b3ad65ac05', 'E', 'Not sure', 'டை தெளியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a287167b-e456-54ae-b183-b3bf3ce17ac2', '5f66e346-f851-554e-8636-73b3ad65ac05', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5f66e346-f851-554e-8636-73b3ad65ac05', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('43d93097-89b8-5f96-a80c-c89ce80c2af7', 'TNPSC_G4_2024_0020', 20, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c3a320cd-1094-5e69-9ab8-b60eef4312de', '43d93097-89b8-5f96-a80c-c89ce80c2af7', 'en', 'Who are the ones who are compared to a useless dream?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2722db5c-3a2c-5cb8-aff3-408c5a9c240f', '43d93097-89b8-5f96-a80c-c89ce80c2af7', 'ta', 'பயனிலலாத கனாநிகலத்திற்கு ஒப்பனவர்கள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b737abec-9172-5fb4-a328-1f85bbb0a1fc', '43d93097-89b8-5f96-a80c-c89ce80c2af7', 'A', 'The weak', 'வலிமையற்றவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca679473-589d-5db3-bdaf-5807e98efadf', '43d93097-89b8-5f96-a80c-c89ce80c2af7', 'B', 'The uneducated', 'கல்லாதவர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('531c610f-cd26-5559-97c3-cf5254ee462d', '43d93097-89b8-5f96-a80c-c89ce80c2af7', 'C', 'The undisciplined', 'ஒழுக்கமற்றவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bb96a7e1-7195-5ccc-9df4-9afcdae57675', '43d93097-89b8-5f96-a80c-c89ce80c2af7', 'D', 'The loveless', 'அன்பில்லாதவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c5e944ad-c67b-5aba-acad-8732f948b9b2', '43d93097-89b8-5f96-a80c-c89ce80c2af7', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c03a95ab-4a24-5a1b-b3fa-b9df6d400f8b', '43d93097-89b8-5f96-a80c-c89ce80c2af7', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '43d93097-89b8-5f96-a80c-c89ce80c2af7', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c0144cef-3550-51a8-9eb3-f59ad0df1a7f', 'TNPSC_G4_2024_0021', 21, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f46cb544-1442-5e88-8f8e-082b6b04b4bb', 'c0144cef-3550-51a8-9eb3-f59ad0df1a7f', 'en', 'Who acts according to the principles of Thirukkural?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a50db101-040d-5082-a724-d95dc1596b6b', 'c0144cef-3550-51a8-9eb3-f59ad0df1a7f', 'ta', 'திருக்குறளின் வழியில் துப்படுபவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('02cab1a8-5dd6-5439-8fcb-35626dbc7b34', 'c0144cef-3550-51a8-9eb3-f59ad0df1a7f', 'A', 'One who is burnt', 'தீக்காயும் பட்டவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2680712a-99aa-51e5-8e96-4613267615af', 'c0144cef-3550-51a8-9eb3-f59ad0df1a7f', 'B', 'One who is burnt by fire', 'தீயினால் சுட்டவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('21cd8550-d0f4-5ecc-bcc0-c6f0c6ec1053', 'c0144cef-3550-51a8-9eb3-f59ad0df1a7f', 'C', 'One who does not protect wealth', 'பொருளைக் காக்காதவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('26dc39f9-5d8a-5e21-aa5a-a64e4a097b58', 'c0144cef-3550-51a8-9eb3-f59ad0df1a7f', 'D', 'One who does not guard their tongue', 'நாவைக் காக்காதவர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('59a6d654-53c1-52ff-9d52-32164b9f3501', 'c0144cef-3550-51a8-9eb3-f59ad0df1a7f', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7994e989-89c1-54f0-acde-22ea90704d6d', 'c0144cef-3550-51a8-9eb3-f59ad0df1a7f', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c0144cef-3550-51a8-9eb3-f59ad0df1a7f', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2b5ddc03-e539-58f4-b6e6-8a921b0b1545', 'TNPSC_G4_2024_0022', 22, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e09bf3e9-9822-5e50-b897-e92260deca7d', '2b5ddc03-e539-58f4-b6e6-8a921b0b1545', 'en', 'The action of one who is not poisoned and the middle ground')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bd61b3f7-d5f1-5f46-b444-6f1aff45ce06', '2b5ddc03-e539-58f4-b6e6-8a921b0b1545', 'ta', 'நச்சுப் படாதவன் செயல்டும் நடுவனூறு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9cccc9e7-56da-51bc-a01e-d118093f8352', '2b5ddc03-e539-58f4-b6e6-8a921b0b1545', 'A', 'Simile', 'உவமையணி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('53a76ba9-84ea-5d9c-bf14-fac8f803722f', '2b5ddc03-e539-58f4-b6e6-8a921b0b1545', 'B', 'Metaphor', 'பிறிதுமொழிதல் அணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2f423ce8-58f1-5480-a87a-128f415d72e4', '2b5ddc03-e539-58f4-b6e6-8a921b0b1545', 'C', 'Contrast', 'வேற்றுமையணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a402094-7e58-54d6-9a61-2a3cea1408f7', '2b5ddc03-e539-58f4-b6e6-8a921b0b1545', 'D', 'Naturalness', 'தன்மையணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('08483d5a-206f-502d-897c-4134e8e17513', '2b5ddc03-e539-58f4-b6e6-8a921b0b1545', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a94a21ad-8736-5a88-9a2c-9d7de799a62c', '2b5ddc03-e539-58f4-b6e6-8a921b0b1545', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2b5ddc03-e539-58f4-b6e6-8a921b0b1545', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f591bd89-e91c-59cb-814e-31ef649b6992', 'TNPSC_G4_2024_0023', 23, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ffb44846-8bea-508e-8bff-1197cd18baee', 'f591bd89-e91c-59cb-814e-31ef649b6992', 'en', 'Which of the following is a book authored by Onranayar?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('171d6eb1-a0a8-5329-bc17-102a72e47efe', 'f591bd89-e91c-59cb-814e-31ef649b6992', 'ta', 'கீழ்க்கண்டவற்றில் ஒன்றனையாளர் இயற்றிய நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('46b87ec4-aebf-529f-b7f5-f4ef0ca98d57', 'f591bd89-e91c-59cb-814e-31ef649b6992', 'A', 'Vetri Velkai', 'வெற்றி வேற்கை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b346356-a271-5fc3-b028-e05608610a7b', 'f591bd89-e91c-59cb-814e-31ef649b6992', 'B', 'Arungala Seppu', 'அருங்கலச் செப்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a8274fe-8bb4-54fd-91e1-0b5fb918d43a', 'f591bd89-e91c-59cb-814e-31ef649b6992', 'C', 'Nanneri', 'நன்னெறி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cfa2698c-9430-5199-8d10-f37d77db42b2', 'f591bd89-e91c-59cb-814e-31ef649b6992', 'D', 'Gnanakkural', 'ஞானக்குறள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4343d1b0-6e56-5601-a0f8-cfdf796ce650', 'f591bd89-e91c-59cb-814e-31ef649b6992', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('eb8ffecd-7f8a-5acb-911d-76e39601b1a5', 'f591bd89-e91c-59cb-814e-31ef649b6992', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f591bd89-e91c-59cb-814e-31ef649b6992', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c74cfd6e-a213-5b11-bc98-7fe8b442e2a0', 'TNPSC_G4_2024_0024', 24, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('976ce99c-fc0f-5de6-9a54-5c5522de3832', 'c74cfd6e-a213-5b11-bc98-7fe8b442e2a0', 'en', 'Analyze the grammatical form of ''தரைமொழி''.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('69b7b360-f03a-5fd1-a3ab-b072d4634014', 'c74cfd6e-a213-5b11-bc98-7fe8b442e2a0', 'ta', 'தரைமொழி - இலக்கணக் குறிப்பு வரைக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3689316d-9202-5a96-a6cf-c01ad3094d32', 'c74cfd6e-a213-5b11-bc98-7fe8b442e2a0', 'A', 'Sixth case (possessive) compound', 'ஆறாம் வேற்றுமை தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('75d48bed-0bd3-5b52-98ed-02f27c7434e4', 'c74cfd6e-a213-5b11-bc98-7fe8b442e2a0', 'B', 'Second case (accusative) compound', 'இரண்டாம் வேற்றுமை தொகை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e2ee0a0a-56fa-5be0-aac5-432f42d1c7bf', 'c74cfd6e-a213-5b11-bc98-7fe8b442e2a0', 'C', 'Simile compound', 'உவமைத் தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97821c6c-5585-556f-bb12-833720e3a240', 'c74cfd6e-a213-5b11-bc98-7fe8b442e2a0', 'D', 'Adjective compound', 'பண்புத் தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('660e695f-25f2-52bc-902b-4c0a54e76cb1', 'c74cfd6e-a213-5b11-bc98-7fe8b442e2a0', 'E', 'None of the above', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('246c185f-a18e-5078-a419-4888f5a0b2bd', 'c74cfd6e-a213-5b11-bc98-7fe8b442e2a0', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c74cfd6e-a213-5b11-bc98-7fe8b442e2a0', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1feda35a-18a1-5d47-a2c1-812d9ef5826a', 'TNPSC_G4_2024_0025', 25, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1ef5731e-99aa-5cb2-9b3c-baa28dac5d9d', '1feda35a-18a1-5d47-a2c1-812d9ef5826a', 'en', 'Who translated some of the songs of Purananuru into English?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('aaaa0635-f574-5ee2-96ec-33143eb97ccb', '1feda35a-18a1-5d47-a2c1-812d9ef5826a', 'ta', 'புறநானூற்றின் சில பாடல்களை ஆங்கிலத்தில் மொழிபெயர்த்தவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0b1ae553-daa2-5c1b-862b-802df6990647', '1feda35a-18a1-5d47-a2c1-812d9ef5826a', 'A', 'Mr. Caldwell', 'திரு. கால்டுவெல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cb1d5ecc-e559-53de-b561-31a8a6a8c3b8', '1feda35a-18a1-5d47-a2c1-812d9ef5826a', 'B', 'Mr. G.U. Pope', 'திரு. ஜி.யு. போப்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c250702f-c839-55b6-b21b-3eb000e598c2', '1feda35a-18a1-5d47-a2c1-812d9ef5826a', 'C', 'Mr. Veeramamunivar', 'திரு. வீரமாமுனிவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f8a977a3-4f09-5b2e-905e-dd87c75d730c', '1feda35a-18a1-5d47-a2c1-812d9ef5826a', 'D', 'Mr. Ziegenbalg', 'திரு. சீகன்ஃபால்ங்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('421bc1d0-6386-514e-9d29-acd6c2601a1d', '1feda35a-18a1-5d47-a2c1-812d9ef5826a', 'E', 'None of the above', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3c6ff8e4-5205-5f36-88e2-6e036f8a9814', '1feda35a-18a1-5d47-a2c1-812d9ef5826a', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1feda35a-18a1-5d47-a2c1-812d9ef5826a', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d02bd662-ab4f-5ee3-94e3-b63ba7b854b2', 'TNPSC_G4_2024_0026', 26, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('581e253f-0658-5a48-892a-7cbc92cc3d25', 'd02bd662-ab4f-5ee3-94e3-b63ba7b854b2', 'en', '''Valavano Vaa Vaa Varuthiri'' - the poem containing this line is from which book?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4fe29df0-aab5-5e8c-9b9b-a3ef47c37223', 'd02bd662-ab4f-5ee3-94e3-b63ba7b854b2', 'ta', '“வலவனொ வாவா வாருதிரி” – எனும் பாடல் வரி இடம் பெற்ற நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1f25fd2a-9f84-5a76-97aa-488d86ea689f', 'd02bd662-ab4f-5ee3-94e3-b63ba7b854b2', 'A', 'Agananuru', 'அகநானூறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b80194e1-83fb-531d-8972-ff2bdb79e400', 'd02bd662-ab4f-5ee3-94e3-b63ba7b854b2', 'B', 'Purananuru', 'புறநானூறு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('77024ef3-87e7-5270-b61a-952cdb306e2b', 'd02bd662-ab4f-5ee3-94e3-b63ba7b854b2', 'C', 'Aingurunuru', 'ஐங்குறுநூறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d6f1bd5-9132-5f51-afc2-ae5a84b3dc58', 'd02bd662-ab4f-5ee3-94e3-b63ba7b854b2', 'D', 'Kurinjithogai', 'குறிஞ்சித்தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('91b4eef1-29b2-55c5-9f19-ce803c2b0082', 'd02bd662-ab4f-5ee3-94e3-b63ba7b854b2', 'E', 'None of the above', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('307f36b1-554f-57a8-87b5-cd41acb339fa', 'd02bd662-ab4f-5ee3-94e3-b63ba7b854b2', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd02bd662-ab4f-5ee3-94e3-b63ba7b854b2', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('57662a67-5100-51c2-80b5-f08e8d4f3e05', 'TNPSC_G4_2024_0027', 27, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cde9fe72-18fc-51b9-a26b-961f2e45e26d', '57662a67-5100-51c2-80b5-f08e8d4f3e05', 'en', 'Who translated Purananuru under the title "The Four Hundred Songs of War and Wisdom: An Anthology of poems from Classical Tamil"?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b0b798a1-db7b-59b6-829a-7e06d72cbd04', '57662a67-5100-51c2-80b5-f08e8d4f3e05', 'ta', 'புறநானூறு - இந்நூலை The Four Hundred Songs of War and Wisdom : An Anthology of poems from Classical Tamil, the Purananuru என்னும் தலைப்பில் மொழிபெயர்த்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('01fd7b47-cc0a-5be0-8e69-bfebf6b07ba7', '57662a67-5100-51c2-80b5-f08e8d4f3e05', 'A', 'Dr. Caldwell', 'டாக்டர். கால்டுவெல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6503c9d8-b432-59ef-b58e-e0615012d8b8', '57662a67-5100-51c2-80b5-f08e8d4f3e05', 'B', 'G.U. Pope', 'ஜி.யு. போப்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c700af5d-edb0-547d-94d8-30ee029d1265', '57662a67-5100-51c2-80b5-f08e8d4f3e05', 'C', 'Percival Bathurst', 'பெர்சிவல் பாத்திடியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('96f2db36-c885-5c12-84a6-e5c652bd0b6b', '57662a67-5100-51c2-80b5-f08e8d4f3e05', 'D', 'George L. Hart', 'ஜார்ஜ் எல். ஹார்ட்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2288d4e7-37af-5574-a3f2-3c205f503ed3', '57662a67-5100-51c2-80b5-f08e8d4f3e05', 'E', 'None of the above', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('48a6d380-9e72-55ff-8163-d92d97dd7a7b', '57662a67-5100-51c2-80b5-f08e8d4f3e05', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '57662a67-5100-51c2-80b5-f08e8d4f3e05', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a9d26fb2-7954-507c-a8d5-2a48e0497338', 'TNPSC_G4_2024_0028', 28, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('103e5d37-8169-517f-ad9f-7cf480049011', 'a9d26fb2-7954-507c-a8d5-2a48e0497338', 'en', 'The ancestors who knew the description of Christ')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('509600fe-1434-5afa-ac2f-037dfaceeaad', 'a9d26fb2-7954-507c-a8d5-2a48e0497338', 'ta', 'கிறிஸ்துவின் வருணனை அறிர்ந்த முன்னோர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('914072f6-61fe-5367-ac69-effe4a9a9c34', 'a9d26fb2-7954-507c-a8d5-2a48e0497338', 'A', 'Arulappayan', 'அருளப்பயன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('750cdba9-0543-5306-804a-6afdb93b929d', 'a9d26fb2-7954-507c-a8d5-2a48e0497338', 'B', 'Yovan', 'யோவான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('853d63f9-5af1-5531-8ec4-e05037b8e641', 'a9d26fb2-7954-507c-a8d5-2a48e0497338', 'C', 'Santhanaathi', 'சந்தானாதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97264408-d882-5981-b23b-434b337c100a', 'a9d26fb2-7954-507c-a8d5-2a48e0497338', 'D', 'Sanniyari', 'சன்னியாரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('077fa06b-8692-59da-a492-310151af2a16', 'a9d26fb2-7954-507c-a8d5-2a48e0497338', 'E', 'Yedai thelivathillai', 'எடை தெளிவதில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('dbfb505b-55cb-5842-ab69-c603b507bd20', 'a9d26fb2-7954-507c-a8d5-2a48e0497338', 'A/B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a9d26fb2-7954-507c-a8d5-2a48e0497338', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('38e5d3bd-fc0d-59d5-aa64-b038d6f4fc05', 'TNPSC_G4_2024_0029', 29, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('95314852-9858-5193-9f7b-893b9854d2d6', '38e5d3bd-fc0d-59d5-aa64-b038d6f4fc05', 'en', 'Who is the protagonist of Thembavani?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7575422c-b007-5ca5-ad78-bde983429119', '38e5d3bd-fc0d-59d5-aa64-b038d6f4fc05', 'ta', 'தேம்பாவணியின் பாதிடைத் தலைவன் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('afb4ff57-dca2-55fd-a7a8-fd7f8bf4f94e', '38e5d3bd-fc0d-59d5-aa64-b038d6f4fc05', 'A', 'Yesu', 'இயேசு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e09f081-7474-5e53-b45a-927b4c13a8cb', '38e5d3bd-fc0d-59d5-aa64-b038d6f4fc05', 'B', 'Mariyall', 'மரியாள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('36d4436b-bc95-5f0f-8cb0-95a10229f303', '38e5d3bd-fc0d-59d5-aa64-b038d6f4fc05', 'C', 'Yuthin', 'யூதின்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ab949194-2822-59aa-9536-a7ac6ab4c775', '38e5d3bd-fc0d-59d5-aa64-b038d6f4fc05', 'D', 'Valan', 'வளன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a8c356a9-1490-5af8-8290-be00d906c25a', '38e5d3bd-fc0d-59d5-aa64-b038d6f4fc05', 'E', 'Yedai thelivathillai', 'எடை தெளிவதில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d246ec0e-38c0-53d0-9843-e92f31e0e4f3', '38e5d3bd-fc0d-59d5-aa64-b038d6f4fc05', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '38e5d3bd-fc0d-59d5-aa64-b038d6f4fc05', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('97afd201-e1fa-524b-af4d-42f943c9b94c', 'TNPSC_G4_2024_0030', 30, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e929081b-2f51-5544-bf55-b6c309d82221', '97afd201-e1fa-524b-af4d-42f943c9b94c', 'en', 'The songs of Mutthollayiram excel by the country')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('770eb904-8fa1-5b6b-87e3-45b256e8b08c', '97afd201-e1fa-524b-af4d-42f943c9b94c', 'ta', 'முத்தொள்ளாயிரப் பாடல்கள் சிறப்படைய நட்டு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4482eac-a367-5462-af4d-009fa8ff2e37', '97afd201-e1fa-524b-af4d-42f943c9b94c', 'A', 'Thondai Nadu', 'தொண்டை நாடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('39a4ef81-c157-5b9f-b5db-02004f03a204', '97afd201-e1fa-524b-af4d-42f943c9b94c', 'B', 'Chera Nadu', 'சேர நாடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6b41edab-7054-5278-a4d9-62a9bc90fb59', '97afd201-e1fa-524b-af4d-42f943c9b94c', 'C', 'Pandi Nadu', 'பாண்டி நாடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dc5a7efc-1608-5efe-b2bf-ae7ab4f1a1e4', '97afd201-e1fa-524b-af4d-42f943c9b94c', 'D', 'Chozha Nadu', 'சோழ நாடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6122f87a-941b-57a1-b80e-0eeb0fd6e20e', '97afd201-e1fa-524b-af4d-42f943c9b94c', 'E', 'Yedai thelivathillai', 'எடை தெளிவதில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d1b5eb6c-8509-5688-8c5a-73c8ecbb2e15', '97afd201-e1fa-524b-af4d-42f943c9b94c', 'B/C/D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '97afd201-e1fa-524b-af4d-42f943c9b94c', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('082a023b-013e-548d-8902-92f26409c6fd', 'TNPSC_G4_2024_0031', 31, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bd5c2746-6188-594c-a3db-3d2fdf573611', '082a023b-013e-548d-8902-92f26409c6fd', 'en', '"Those who understand the intellect through the language of the street,
Without seeking, when it appears to be the reason,
And understand the senses" - This verse from Tolkappiyam refers to the literature of')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a7739857-440e-5a59-aa9f-fa2a8ee19777', '082a023b-013e-548d-8902-92f26409c6fd', 'ta', '“சேரிமொழியாற் செயலிதிற் கிளைந்து
தேர்தல் வேண்டாது குறித்தது தோன்றிற்
புலனொ மன மொழிப் புலனுணர்ந் தோரே” -
தொல்காப்பியரின் இவ்விடிகள் குறிப்பிடும் இலக்கியம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2f482ef5-6386-5105-b872-1716a3b563ff', '082a023b-013e-548d-8902-92f26409c6fd', 'A', 'Thathu', 'தாது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a0457a8f-c08b-5f18-bbcf-2a523c07ca51', '082a023b-013e-548d-8902-92f26409c6fd', 'B', 'Kuravanchi', 'குறவஞ்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f8e5ceaf-6ddc-5391-b721-738d52c8cff7', '082a023b-013e-548d-8902-92f26409c6fd', 'C', 'Kalambagam', 'கலம்பகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be71f3ce-cbbe-551d-97af-05bc5beb7f78', '082a023b-013e-548d-8902-92f26409c6fd', 'D', 'Pallal', 'பளளscroll', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('052e9c0a-7677-5e3f-ac55-933b67b48a21', '082a023b-013e-548d-8902-92f26409c6fd', 'E', 'Yedai thelivathillai', 'எடை தெளிவதில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a0874060-1f0c-50bf-bc0c-5a73cdec1a4a', '082a023b-013e-548d-8902-92f26409c6fd', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '082a023b-013e-548d-8902-92f26409c6fd', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7a91db52-51ab-5252-8fb3-0565a9956998', 'TNPSC_G4_2024_0032', 32, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b04efc1d-1548-58a7-afe3-0b11c9b7113c', '7a91db52-51ab-5252-8fb3-0565a9956998', 'en', 'The literature called ''Santhu Ilakkiyam'' (or) ''Vayil Ilakkiyam'' is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('57f4501f-6544-5362-9c8f-70cf08bc06f7', '7a91db52-51ab-5252-8fb3-0565a9956998', 'ta', 'சந்து இலக்கியம் (அ) வாயில் இலக்கியம் என்று அழைக்கப்படுவது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bdd1d67f-e3ab-5a54-8e0f-c051e391125f', '7a91db52-51ab-5252-8fb3-0565a9956998', 'A', 'Pallal', 'பளளscroll', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a87617b-7397-5ccc-bfa4-ad79e7043b0f', '7a91db52-51ab-5252-8fb3-0565a9956998', 'B', 'Thathu', 'தாது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3d5315ce-fc4d-5d61-a372-c9bc90d7ae0f', '7a91db52-51ab-5252-8fb3-0565a9956998', 'C', 'Kuravanchi', 'குறவஞ்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('84393e14-6a1a-5113-9b77-ac8647ebd7be', '7a91db52-51ab-5252-8fb3-0565a9956998', 'D', 'Kalambagam', 'கலம்பகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('913efaeb-d05d-51e2-8904-3ac014cdd4b6', '7a91db52-51ab-5252-8fb3-0565a9956998', 'E', 'Yedai thelivathillai', 'எடை தெளிவதில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a90bdf6c-1e86-5a01-9c2e-95e0e0e16669', '7a91db52-51ab-5252-8fb3-0565a9956998', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7a91db52-51ab-5252-8fb3-0565a9956998', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2a914f10-f4f5-55b1-87e9-4aa712e7db08', 'TNPSC_G4_2024_0033', 33, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('48606d15-75ee-58a7-8eaf-e759bb66f2a0', '2a914f10-f4f5-55b1-87e9-4aa712e7db08', 'en', 'How is ''reason'' referred to in Sangam literature?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b6aa00f3-9334-53c8-81d7-4b2e48f50dd0', '2a914f10-f4f5-55b1-87e9-4aa712e7db08', 'ta', 'சங்க இலக்கியங்களில் ''காரணம்'' எவ்வாறு அழைக்கப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6c5f28c4-069e-5939-bad4-ba05b925fa45', '2a914f10-f4f5-55b1-87e9-4aa712e7db08', 'A', 'Kudakkuththu', 'குடக்குத்து', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9fba6e21-ea2d-54c9-be97-106aeb0e8668', '2a914f10-f4f5-55b1-87e9-4aa712e7db08', 'B', 'Therukkuththu', 'தெருக்கூத்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5e30a735-5ac2-5bd5-9a61-ac1baf3a7702', '2a914f10-f4f5-55b1-87e9-4aa712e7db08', 'C', 'Sakkikkaragam', 'சக்கிக்கரகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22c933b2-0515-5e72-b757-4751d86dbc7c', '2a914f10-f4f5-55b1-87e9-4aa712e7db08', 'D', 'Udukkai aattam', 'உடுக்கை ஆட்டம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('176b90d7-92a5-5935-80b2-f003199f24a6', '2a914f10-f4f5-55b1-87e9-4aa712e7db08', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ecab0002-a0a1-5831-92f7-4cf3b5bba5f9', '2a914f10-f4f5-55b1-87e9-4aa712e7db08', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2a914f10-f4f5-55b1-87e9-4aa712e7db08', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('20e03895-823c-5a8e-895f-c71514f107ac', 'TNPSC_G4_2024_0034', 34, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3373e635-4ead-539b-8873-9fe91230f5ec', '20e03895-823c-5a8e-895f-c71514f107ac', 'en', 'Who said, "The one who attained Yoga Samadhi is a Siddhar"?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5aae4293-5c01-54aa-bf00-0bedf83e61d0', '20e03895-823c-5a8e-895f-c71514f107ac', 'ta', '"யோக சமாதி உகந்தவர் சித்தரே" என்றவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('996572de-8443-5baa-839e-15fd40362237', '20e03895-823c-5a8e-895f-c71514f107ac', 'A', 'Agathiyar', 'அகத்தியர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c9e927c5-253b-500d-8bdb-fa9800c1baf0', '20e03895-823c-5a8e-895f-c71514f107ac', 'B', 'Thirumoolar', 'திருமூலர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b7ea5fd-6962-5b7b-8fde-e2719133f660', '20e03895-823c-5a8e-895f-c71514f107ac', 'C', 'Karruvelich Siddhar', 'கருவெளிச் சித்தர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1feaec9-3163-5c31-9fc7-30fed469aa1a', '20e03895-823c-5a8e-895f-c71514f107ac', 'D', 'Bharathiyar', 'பாரதியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0de65eea-fc27-599a-bf23-34d6fbb3102f', '20e03895-823c-5a8e-895f-c71514f107ac', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('67258fc1-be2b-58db-81ea-a0834b899269', '20e03895-823c-5a8e-895f-c71514f107ac', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '20e03895-823c-5a8e-895f-c71514f107ac', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('10ef945e-ad02-5b85-a9cf-29487457893e', 'TNPSC_G4_2024_0035', 35, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3e94796a-f2d6-59e6-ae52-6fe8acd1aa18', '10ef945e-ad02-5b85-a9cf-29487457893e', 'en', 'Who worships the open space as God?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6c6c28eb-d6e8-5dee-875e-17c338d73239', '10ef945e-ad02-5b85-a9cf-29487457893e', 'ta', 'வெட்ட வெளியைக் கடவுளாக வழிடுபவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('42f3024e-9cfa-5773-a1a5-9941e70b9244', '10ef945e-ad02-5b85-a9cf-29487457893e', 'A', 'Pambattich Siddhar', 'பாம்பாட்டிச் சித்தர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2a890dc-af6a-5231-a48c-3e099df2eb3d', '10ef945e-ad02-5b85-a9cf-29487457893e', 'B', 'Kudambach Siddhar', 'குதம்பைச் சித்தர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0890dce0-381d-5c10-86c6-15f47b7b48ee', '10ef945e-ad02-5b85-a9cf-29487457893e', 'C', 'Azhuganich Siddhar', 'அழுகணிச் சித்தர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d9167766-7f63-556c-ae00-394d078d2330', '10ef945e-ad02-5b85-a9cf-29487457893e', 'D', 'Karruvelich Siddhar', 'கருவெளிச் சித்தர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('57cc08e7-df5b-5a93-8cef-f6253a8a20ac', '10ef945e-ad02-5b85-a9cf-29487457893e', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0a216bd8-ce84-59f3-82ec-1fd5cf94939c', '10ef945e-ad02-5b85-a9cf-29487457893e', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '10ef945e-ad02-5b85-a9cf-29487457893e', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3f6b9b58-58cf-5378-9c9f-30477aa18072', 'TNPSC_G4_2024_0036', 36, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1a930ad4-3a98-5dfb-a86c-ed3fe344df45', '3f6b9b58-58cf-5378-9c9f-30477aa18072', 'en', 'Who is called ''Pulamai Perunkadal''?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4e4a393a-f768-59e0-8e4f-0bb8ff7c8e23', '3f6b9b58-58cf-5378-9c9f-30477aa18072', 'ta', '''புலமைப் பெருங்கடல்'' என அழைக்கப் பெற்றவர்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5adfee85-b8b6-5a99-89b3-8d8de17384b7', '3f6b9b58-58cf-5378-9c9f-30477aa18072', 'A', 'U. Ve. Swaminatha Iyer', 'உ.வே. சாமிநாதர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a10779e1-a7e4-5e18-b98e-879cf97be29d', '3f6b9b58-58cf-5378-9c9f-30477aa18072', 'B', 'Mu. Varadarajanar', 'மு. வரதராசனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b6556938-098d-52ec-adad-a1fab46aa0ad', '3f6b9b58-58cf-5378-9c9f-30477aa18072', 'C', 'V. Suba. Manickanar', 'வ.சுப. மாணிக்கனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3fc1b5da-0cd9-5e37-891a-9cba06286294', '3f6b9b58-58cf-5378-9c9f-30477aa18072', 'D', 'T.P. Meenakshisundaranar', 'தெ.பொ. மீனாட்சி சுந்தரனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b3865c58-40cb-5dbd-87b7-eb390e54e448', '3f6b9b58-58cf-5378-9c9f-30477aa18072', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f4368134-1c47-588c-abf3-6bd7a06b1d1c', '3f6b9b58-58cf-5378-9c9f-30477aa18072', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3f6b9b58-58cf-5378-9c9f-30477aa18072', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b9fc4d1b-f741-5bd2-a60a-f6e214e44f0e', 'TNPSC_G4_2024_0037', 37, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8d12b349-a1dc-51c1-9c61-49b1bd117d75', 'b9fc4d1b-f741-5bd2-a60a-f6e214e44f0e', 'en', 'Who translated Gandhiji''s stage speeches whenever he visited Tamil Nadu?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ff632e52-4fb0-5c0d-8586-5c41b97eaf20', 'b9fc4d1b-f741-5bd2-a60a-f6e214e44f0e', 'ta', 'காந்தியடிகள் தமிழகம் வந்தபோதெல்லாம் அவரது மேடைப் பேச்சினை மொழிபெயர்த்தவர்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fb688390-d196-5203-a271-36a0d2e925a1', 'b9fc4d1b-f741-5bd2-a60a-f6e214e44f0e', 'A', 'Mu. Varadarajanar', 'மு. வரதராசனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2c786aca-cf6e-553f-a26a-9ebac7a5812a', 'b9fc4d1b-f741-5bd2-a60a-f6e214e44f0e', 'B', 'M.P. Sivagnanam', 'ம.பொ. சிவஞானம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('183c11f4-6f9d-5737-bc50-11e3eaeea362', 'b9fc4d1b-f741-5bd2-a60a-f6e214e44f0e', 'C', 'Thiru. Vi. Kalyanasundaranar', 'திரு.வி. கலியாணசுந்தரனார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b8f45caa-684c-5de7-8799-0ffec78df850', 'b9fc4d1b-f741-5bd2-a60a-f6e214e44f0e', 'D', 'C.N. Annadurai', 'சி.என். அண்ணாதுரை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3aeedee6-3c82-5d33-bc5b-4fe321567a51', 'b9fc4d1b-f741-5bd2-a60a-f6e214e44f0e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('50242845-de6f-5392-8bc5-f47762ac39cd', 'b9fc4d1b-f741-5bd2-a60a-f6e214e44f0e', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b9fc4d1b-f741-5bd2-a60a-f6e214e44f0e', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('39291fb2-0902-560a-9ec4-1fb72c33fcbc', 'TNPSC_G4_2024_0038', 38, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('33e1728c-ac90-5e58-878f-af73bd6aab4a', '39291fb2-0902-560a-9ec4-1fb72c33fcbc', 'en', 'Who stated that ''Tamil is not the daughter of Sanskrit; it belongs to an independent language family; it is a language capable of independent existence without Sanskrit mixture''?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3d60468b-9a71-5261-91e5-d4e8809425b8', '39291fb2-0902-560a-9ec4-1fb72c33fcbc', 'ta', 'தமிழ் வடமொழியின் மகளன்று; அது தனிக் குடும்பத்திற்கு உரிய மொழி; சமஸ்கிருதக் கலப்பின்றி அது தனித்தியங்கும் ஆற்றல் பெற்ற மொழி - எனக் கூறியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a447a25d-7082-5d3a-8c52-f0a3c0198a96', '39291fb2-0902-560a-9ec4-1fb72c33fcbc', 'A', 'Agathialingam', 'அகத்தியலிங்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('374de3bd-ba7f-58fe-a7f5-3ece73c7d496', '39291fb2-0902-560a-9ec4-1fb72c33fcbc', 'B', 'Hocken', 'ஹோக்கன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('765aff87-768f-5e61-9b45-0c31d71b7922', '39291fb2-0902-560a-9ec4-1fb72c33fcbc', 'C', 'Caldwell', 'கால்டுவெல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8051697c-fa10-5418-94e6-1bb6be7505f8', '39291fb2-0902-560a-9ec4-1fb72c33fcbc', 'D', 'Francis Ellis', 'பிரான்சிஸ் எல்லிஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9010bdc3-7cb9-5c6e-9a2a-e20f180316c5', '39291fb2-0902-560a-9ec4-1fb72c33fcbc', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d460ac0f-40bb-57e4-9e67-16198531e6b7', '39291fb2-0902-560a-9ec4-1fb72c33fcbc', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '39291fb2-0902-560a-9ec4-1fb72c33fcbc', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c8f4b6c3-a9a3-5ec1-be81-0a5e67947e50', 'TNPSC_G4_2024_0039', 39, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('18274462-4667-5c4d-bbc2-19da7c7b990a', 'c8f4b6c3-a9a3-5ec1-be81-0a5e67947e50', 'en', 'In which year was the ''Dadasaheb Phalke'' Award first instituted?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('79f63528-b6e2-5e89-8e2e-fffb5de17f9d', 'c8f4b6c3-a9a3-5ec1-be81-0a5e67947e50', 'ta', '"தாதாசாகேப் பால்கே" விருது முதன்முதலில் தொடங்கப்பட்ட ஆண்டு எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('886f4bac-8721-551e-bace-9a6c0bbf2eea', 'c8f4b6c3-a9a3-5ec1-be81-0a5e67947e50', 'A', '1965', '1965', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5efb82fa-879a-55b4-906a-1fda36703e7e', 'c8f4b6c3-a9a3-5ec1-be81-0a5e67947e50', 'B', '1969', '1969', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('12261320-6ec0-533f-b265-9b170108c968', 'c8f4b6c3-a9a3-5ec1-be81-0a5e67947e50', 'C', '1990', '1990', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b9cfe6a8-d23b-5fd3-a32d-8beed4b37dac', 'c8f4b6c3-a9a3-5ec1-be81-0a5e67947e50', 'D', '1996', '1996', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('575aa8d2-367a-5c15-b290-d65dba4ab16f', 'c8f4b6c3-a9a3-5ec1-be81-0a5e67947e50', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('06342119-5bd1-5a32-ba1a-0c84bfb9b40a', 'c8f4b6c3-a9a3-5ec1-be81-0a5e67947e50', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c8f4b6c3-a9a3-5ec1-be81-0a5e67947e50', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d1ecd0ad-3429-5d81-9e55-fb6c82b196ae', 'TNPSC_G4_2024_0040', 40, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d522dfd1-220a-52fb-8df3-5c42ec76d6be', 'd1ecd0ad-3429-5d81-9e55-fb6c82b196ae', 'en', 'Who stated "Reviving the art of drama is my goal"?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d624c52c-ed99-52e5-92b9-9f321cd48a72', 'd1ecd0ad-3429-5d81-9e55-fb6c82b196ae', 'ta', '"நாடகக்கலையை மீட்டெடுப்பதே தமது குறிக்கோள்" என்றவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e256a663-9ae6-5e71-a2ea-71af67108d9d', 'd1ecd0ad-3429-5d81-9e55-fb6c82b196ae', 'A', 'Sankaradas Swamigal', 'சங்கரதாசு சுவாமிகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('32060a5b-6ba8-515a-801f-4be1e7938e3a', 'd1ecd0ad-3429-5d81-9e55-fb6c82b196ae', 'B', 'N. Muthusamy', 'ந. முத்துசாமி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('79c5d7e2-4bc2-5ac2-94a0-fc4a9b8b6134', 'd1ecd0ad-3429-5d81-9e55-fb6c82b196ae', 'C', 'Pammal Sambandha Mudaliar', 'பம்மல் சம்பந்த முதலியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('487d7436-c9d9-5ab0-bb83-351f47c3869b', 'd1ecd0ad-3429-5d81-9e55-fb6c82b196ae', 'D', 'Komal Swaminathan', 'கோமல் சுவாமிநாதன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dce0eaa8-8963-58a7-86e9-2a4f7c482815', 'd1ecd0ad-3429-5d81-9e55-fb6c82b196ae', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('34f7a0e9-5210-5b1f-bdc2-9df8a7b705b9', 'd1ecd0ad-3429-5d81-9e55-fb6c82b196ae', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd1ecd0ad-3429-5d81-9e55-fb6c82b196ae', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c5ef3782-638f-5c67-8c5b-1d264969aac3', 'TNPSC_G4_2024_0041', 41, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1f9dccc4-e0e8-5dbd-b0fc-fa9311097cd6', 'c5ef3782-638f-5c67-8c5b-1d264969aac3', 'en', 'ஆசியாவிலேயே மிகப் பழமையான நூலகம் என்ற புகழுக்குரியது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('74ac76e8-6d9e-568a-a6e1-8ba521b0e81f', 'c5ef3782-638f-5c67-8c5b-1d264969aac3', 'ta', 'ஆசியாவிலேயே மிகப் பழமையான நூலகம் என்ற புகழுக்குரியது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('67e1d99e-b59b-5520-a481-ffcb538d3950', 'c5ef3782-638f-5c67-8c5b-1d264969aac3', 'A', 'அண்ணண நூற்றாண்டு நூலகம்', 'அண்ணண நூற்றாண்டு நூலகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f38df765-fc81-55e8-8959-2c82d603869a', 'c5ef3782-638f-5c67-8c5b-1d264969aac3', 'B', 'திருவனந்தபுரம் நடுவண் நூலகம்', 'திருவனந்தபுரம் நடுவண் நூலகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9308377b-5543-5d9d-b668-eb3faae05123', 'c5ef3782-638f-5c67-8c5b-1d264969aac3', 'C', 'கன்னிமாரா நூலகம்', 'கன்னிமாரா நூலகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d6db84d3-5cb8-5e36-adfa-5fa62ab1b96c', 'c5ef3782-638f-5c67-8c5b-1d264969aac3', 'D', 'தஞ்சை சரஸ்வதி மகால் நூலகம்', 'தஞ்சை சரஸ்வதி மகால் நூலகம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c2d49b9c-c4b1-5c40-b8a4-e8fbb3861a82', 'c5ef3782-638f-5c67-8c5b-1d264969aac3', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b9d996a8-bd3e-5c60-aada-073846fe2444', 'c5ef3782-638f-5c67-8c5b-1d264969aac3', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c5ef3782-638f-5c67-8c5b-1d264969aac3', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ae588ee2-1dbe-5dda-9eee-ceef300b7a7b', 'TNPSC_G4_2024_0042', 42, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('253b82ed-7a2a-5724-90eb-c90f786117a2', 'ae588ee2-1dbe-5dda-9eee-ceef300b7a7b', 'en', 'மருந்தீச்சார்மாலைக்கு எளிய மருந்தாக இன்றும் பயன்பாட்டு வரும் செடி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6f97b53f-29b8-577b-a52d-da8faf27dc25', 'ae588ee2-1dbe-5dda-9eee-ceef300b7a7b', 'ta', 'மருந்தீச்சார்மாலைக்கு எளிய மருந்தாக இன்றும் பயன்பாட்டு வரும் செடி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('62068fed-aaa4-5639-bd70-2c1782ff0449', 'ae588ee2-1dbe-5dda-9eee-ceef300b7a7b', 'A', 'கீழ்க்காய்நெல்லி', 'கீழ்க்காய்நெல்லி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('84120369-2798-523d-bf82-a7308411b867', 'ae588ee2-1dbe-5dda-9eee-ceef300b7a7b', 'B', 'கீழாநெல்லி', 'கீழாநெல்லி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c3a34772-f1ee-5aab-8b9a-4b9ed598f5b9', 'ae588ee2-1dbe-5dda-9eee-ceef300b7a7b', 'C', 'கீழ்வாய்த்தெண்ணை', 'கீழ்வாய்த்தெண்ணை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('79479ad6-d1aa-53d6-a1eb-548da11262b5', 'ae588ee2-1dbe-5dda-9eee-ceef300b7a7b', 'D', 'இவை மூன்றும்', 'இவை மூன்றும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1ee0f74f-425f-5878-9af5-644ddd074f19', 'ae588ee2-1dbe-5dda-9eee-ceef300b7a7b', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7e9c0a6c-0bbe-5594-be98-89506c1956ad', 'ae588ee2-1dbe-5dda-9eee-ceef300b7a7b', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ae588ee2-1dbe-5dda-9eee-ceef300b7a7b', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('cf5e56e6-c25d-5994-be15-e57ee61900cd', 'TNPSC_G4_2024_0043', 43, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('66bf097c-83ce-590a-8c70-129d36a4a85e', 'cf5e56e6-c25d-5994-be15-e57ee61900cd', 'en', 'உப்பளத் தொழிலாளர் உயிர்ப்பு வாழ்க்கையைக் குறிக்கும் புதினம்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a8ef3120-028d-5b22-82d7-76c7f9422b73', 'cf5e56e6-c25d-5994-be15-e57ee61900cd', 'ta', 'உப்பளத் தொழிலாளர் உயிர்ப்பு வாழ்க்கையைக் குறிக்கும் புதினம்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b252a35-e4ee-5c4e-a494-5f12ae817809', 'cf5e56e6-c25d-5994-be15-e57ee61900cd', 'A', 'அலைவாய்க் கரையில்', 'அலைவாய்க் கரையில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('193e35c2-f5ad-5bde-84a0-a8237c65cf07', 'cf5e56e6-c25d-5994-be15-e57ee61900cd', 'B', 'கரிப்பு மணிகள்', 'கரிப்பு மணிகள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('96c7cc94-ea79-5746-9637-b1a5758eb538', 'cf5e56e6-c25d-5994-be15-e57ee61900cd', 'C', 'ஒரு கடலோர கிராமம்', 'ஒரு கடலோர கிராமம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7368a12c-1cde-5e76-bdca-abf55f9bb9df', 'cf5e56e6-c25d-5994-be15-e57ee61900cd', 'D', 'சேற்றில் மனிதர்கள்', 'சேற்றில் மனிதர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('65726b35-3bce-5439-bbdb-66135db08c8c', 'cf5e56e6-c25d-5994-be15-e57ee61900cd', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5e034ce4-b1ac-53f5-ad49-ce7a7319c8c7', 'cf5e56e6-c25d-5994-be15-e57ee61900cd', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'cf5e56e6-c25d-5994-be15-e57ee61900cd', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('70cb1282-d1c5-5295-89fd-4adb8809b04b', 'TNPSC_G4_2024_0044', 44, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6de0b5dc-1311-5f7a-bc06-8e9d7d70f976', '70cb1282-d1c5-5295-89fd-4adb8809b04b', 'en', '''தினத்தந்தி'' நாளிதழில் பணியாற்றய தமிழ்ப் படைப்பாளர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('008630ba-4d4b-5a1e-8da3-8de29f5a5148', '70cb1282-d1c5-5295-89fd-4adb8809b04b', 'ta', '''தினத்தந்தி'' நாளிதழில் பணியாற்றய தமிழ்ப் படைப்பாளர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31868260-1cf1-56ad-a82e-71730e1975bc', '70cb1282-d1c5-5295-89fd-4adb8809b04b', 'A', 'மா. இராமலிங்கம்', 'மா. இராமலிங்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d2ac3196-3699-5ade-a862-6be618f1b6b1', '70cb1282-d1c5-5295-89fd-4adb8809b04b', 'B', 'ப. சிங்காரம்', 'ப. சிங்காரம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('29110b98-b594-5f51-8a02-b57340085e46', '70cb1282-d1c5-5295-89fd-4adb8809b04b', 'C', 'ஜெயகாந்தன்', 'ஜெயகாந்தன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('316d41f2-e102-51eb-8eba-07050f24c1c6', '70cb1282-d1c5-5295-89fd-4adb8809b04b', 'D', 'பிச்சமூர்த்தி', 'பிச்சமூர்த்தி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('96b45b03-0a2b-5242-a9c3-e1fa5b79e50e', '70cb1282-d1c5-5295-89fd-4adb8809b04b', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9d4154e1-b98e-5243-a0a4-f4030d91ce44', '70cb1282-d1c5-5295-89fd-4adb8809b04b', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '70cb1282-d1c5-5295-89fd-4adb8809b04b', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a531b342-8df2-52ca-8212-64f0e7d60e07', 'TNPSC_G4_2024_0045', 45, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fe46f582-fb01-5ee9-bece-6ee745f2d1ad', 'a531b342-8df2-52ca-8212-64f0e7d60e07', 'en', 'முத்துராமலிங்கதேவரை ''தேசியம் காத்ர செம்மல்'' என்று பாராட்டியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('eaa208e8-7109-5d40-b9f3-29c854501e38', 'a531b342-8df2-52ca-8212-64f0e7d60e07', 'ta', 'முத்துராமலிங்கதேவரை ''தேசியம் காத்ர செம்மல்'' என்று பாராட்டியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0670ead3-8b7b-5f70-a8ca-2bf6d4f45152', 'a531b342-8df2-52ca-8212-64f0e7d60e07', 'A', 'ப. ஜீவானந்தம்', 'ப. ஜீவானந்தம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('780b49f0-816f-5096-b99a-cfece04967cf', 'a531b342-8df2-52ca-8212-64f0e7d60e07', 'B', 'திரு.வி. கல்யாணசுந்தரனார்', 'திரு.வி. கல்யாணசுந்தரனார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a0cd9266-f017-5a07-b1b8-5ec4e38edc58', 'a531b342-8df2-52ca-8212-64f0e7d60e07', 'C', 'காமராசர்', 'காமராசர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e77867a6-de75-51c0-8bc7-4ed8a36f3200', 'a531b342-8df2-52ca-8212-64f0e7d60e07', 'D', 'அறிஞர். அண்ணா', 'அறிஞர். அண்ணா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6e2b122-e9f6-5dc1-bcde-883996bf57fe', 'a531b342-8df2-52ca-8212-64f0e7d60e07', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d71dd750-541a-59a6-b44b-ccf6afffb209', 'a531b342-8df2-52ca-8212-64f0e7d60e07', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a531b342-8df2-52ca-8212-64f0e7d60e07', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d73ec75c-e185-5710-8852-89cad6f859cf', 'TNPSC_G4_2024_0046', 46, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('578f7e03-eafb-5487-a43c-0e1382223b7c', 'd73ec75c-e185-5710-8852-89cad6f859cf', 'en', 'What is the name for depicting and explaining events happening in various parts of the world through pictures?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cf9de5f5-b056-5f75-94c0-766991f388a5', 'd73ec75c-e185-5710-8852-89cad6f859cf', 'ta', 'உலகில் பல்வேறு பகுதிகளில் நடக்கும் நிகழ்வுகளை படமாக காட்டி விவரிப்பதற்கான பெயர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1dc2106-f3b9-567d-a052-c1fd64ab4574', 'd73ec75c-e185-5710-8852-89cad6f859cf', 'A', 'Diagram', 'விளக்கப்படம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f32376b2-5777-588b-86c0-a64197b8a57d', 'd73ec75c-e185-5710-8852-89cad6f859cf', 'B', 'Concept map', 'கருத்துப்படம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2afde3de-3d58-577d-927c-b7832cdbac9b', 'd73ec75c-e185-5710-8852-89cad6f859cf', 'C', 'News picture', 'செய்திப்படம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22e9003c-6f46-55d7-b9ef-aa8782723d22', 'd73ec75c-e185-5710-8852-89cad6f859cf', 'D', 'Propaganda picture', 'பிரச்சாரப்படம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('417b2b0f-3fc2-569f-a500-36d2395cb322', 'd73ec75c-e185-5710-8852-89cad6f859cf', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('70da46b6-a07b-5daf-93df-f424e89ac964', 'd73ec75c-e185-5710-8852-89cad6f859cf', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd73ec75c-e185-5710-8852-89cad6f859cf', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a82fa980-619e-5e67-b355-bf71a7fc6ee9', 'TNPSC_G4_2024_0047', 47, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5e516f80-881d-59b9-a7ab-2659e8b48002', 'a82fa980-619e-5e67-b355-bf71a7fc6ee9', 'en', 'Who refined the ancient Tamil literature at the very beginning?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0099b29e-ccca-5ba8-a170-1104b2ad4d9c', 'a82fa980-619e-5e67-b355-bf71a7fc6ee9', 'ta', 'தமிழ் மொழியில் தொன்மை மிக்க இலக்கியத்தினை தொடக்கத்திலேயே செம்மைப்படுத்தியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('03cc46fa-e809-50b7-91a1-a96ccc4a2047', 'a82fa980-619e-5e67-b355-bf71a7fc6ee9', 'A', 'P.S. Ramaiya', 'பி.எஸ். ராமாயா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e9259db-e1e4-5c26-9fb9-1162daf2d83b', 'a82fa980-619e-5e67-b355-bf71a7fc6ee9', 'B', 'Ku. Pa. Rajagopalan', 'கு.ப. ராஜகோபாலன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('23da0a65-d1a0-5dd3-8d12-9d26911514fa', 'a82fa980-619e-5e67-b355-bf71a7fc6ee9', 'C', 'Kalki', 'கல்கி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6033459a-65e2-5a43-8a38-88176881ed23', 'a82fa980-619e-5e67-b355-bf71a7fc6ee9', 'D', 'Pudhumaippithan', 'புதுமைப்பித்தன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eb614653-9a94-5e1c-8275-18b2721ee305', 'a82fa980-619e-5e67-b355-bf71a7fc6ee9', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ce98451a-793d-5d2b-82b7-20f8dfd19d9a', 'a82fa980-619e-5e67-b355-bf71a7fc6ee9', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a82fa980-619e-5e67-b355-bf71a7fc6ee9', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('266e7ffb-0dae-5d76-90dc-1f90b731009d', 'TNPSC_G4_2024_0048', 48, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e71ef2ae-447e-547f-9731-3a2a31496879', '266e7ffb-0dae-5d76-90dc-1f90b731009d', 'en', 'Who made Therukoothu a significant identity among Tamil arts?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('eee50cca-b8f6-54a3-a7ca-069df62b0742', '266e7ffb-0dae-5d76-90dc-1f90b731009d', 'ta', 'தெருக்கூத்தை தமிழ்க்கலைகளில் முக்கிய அடையாளமாக உருவாக்கியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('98d03ce7-982d-51f4-a962-244e69a6154b', '266e7ffb-0dae-5d76-90dc-1f90b731009d', 'A', 'P. Muthusamy', 'ப. முத்துசாமி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1d210b6-0fc1-59fc-88f8-f0182afcbc13', '266e7ffb-0dae-5d76-90dc-1f90b731009d', 'B', 'Kalanidhi', 'கலாநிதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a5e129ee-b676-5e75-85d2-f2dd81006937', '266e7ffb-0dae-5d76-90dc-1f90b731009d', 'C', 'Sarada', 'சாரதா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f7a0f2fb-1bbf-517d-b9b2-ad6871a838f9', '266e7ffb-0dae-5d76-90dc-1f90b731009d', 'D', 'Bhavani', 'பவானி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe264e49-702a-5ed5-aa84-f83c9e559e71', '266e7ffb-0dae-5d76-90dc-1f90b731009d', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b8cce563-e992-5bdd-9e31-3c6e2caf333e', '266e7ffb-0dae-5d76-90dc-1f90b731009d', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '266e7ffb-0dae-5d76-90dc-1f90b731009d', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5380675a-8f45-593f-9239-5fdaed0c060c', 'TNPSC_G4_2024_0049', 49, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('97ef48b8-5323-5a00-9429-ef7b4a5e7b2b', '5380675a-8f45-593f-9239-5fdaed0c060c', 'en', 'Which book is the reason for the dry leaves to behave lovingly towards their parents?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7be46048-ca31-5ba0-8ff7-f3ae689fff17', '5380675a-8f45-593f-9239-5fdaed0c060c', 'ta', 'காய்ந்த இலைகள் பெற்றோரிடம் அன்பாக நடந்துகொள்ள காரணமாக அமைந்த நூல் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7e414bb-76f0-57ac-87da-f2ee7aed2d76', '5380675a-8f45-593f-9239-5fdaed0c060c', 'A', 'Pagal Geethai', 'பகல் கீதை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('09bb60d7-d134-52b1-80e4-a48e772f1592', '5380675a-8f45-593f-9239-5fdaed0c060c', 'B', 'Anbu Ullam', 'அன்பு உள்ளம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('73cf3188-2709-5ff7-859b-c1e421f3e61e', '5380675a-8f45-593f-9239-5fdaed0c060c', 'C', 'Arichandri Nadagam', 'அரிச்சந்திரி நாடகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ccaf5adf-87ec-5fe1-8a21-33a46567e9b4', '5380675a-8f45-593f-9239-5fdaed0c060c', 'D', 'Siravana Igarppathi', 'சிரவண இகர்பத்தி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3dd20f66-42b5-5070-a274-5ad8767f39d3', '5380675a-8f45-593f-9239-5fdaed0c060c', 'E', 'Don''t know the answer', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0a4174a2-aeeb-5a51-becf-abfb2250eadd', '5380675a-8f45-593f-9239-5fdaed0c060c', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5380675a-8f45-593f-9239-5fdaed0c060c', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('067e3c8c-1fea-5349-a879-be13701a5047', 'TNPSC_G4_2024_0050', 50, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7bde99d4-1e9f-5850-99ee-fe9c0e99d361', '067e3c8c-1fea-5349-a879-be13701a5047', 'en', '1. Using horses to print with electricity
2. Online business
3. Personal phone-based vending machine
4. Automated cash vending machine')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8e1482d9-f100-5de8-91ec-275539abf395', '067e3c8c-1fea-5349-a879-be13701a5047', 'ta', '1. குதிரைகளை மின்னோற்றலுடன் அச்சிடுதல்
2. இணைய வணிகம்
3. தனிநபர் மூலம் தொலைபேசி எடுக்கும் இயந்திரம்
4. தானியங்கிப் பண இயந்திரம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6e34169d-a311-5bc3-9a26-aab4d2efca1f', '067e3c8c-1fea-5349-a879-be13701a5047', 'A', '1
3
4
2', '1
3
4
2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f52f5449-0755-5d0a-881f-6106e7adca69', '067e3c8c-1fea-5349-a879-be13701a5047', 'B', '1
4
2
3', '1
4
2
3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ab9329b1-4276-5044-a2e5-422f1ed62391', '067e3c8c-1fea-5349-a879-be13701a5047', 'C', '1
3
2
4', '1
3
2
4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bed121ef-7fbc-52fd-b389-90b1d288e262', '067e3c8c-1fea-5349-a879-be13701a5047', 'D', '2
4
1
3', '2
4
1
3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a7e4e484-c589-5621-b28d-d88facd25fc4', '067e3c8c-1fea-5349-a879-be13701a5047', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('779fd8b4-f900-5ad3-93b2-fe68212a8494', '067e3c8c-1fea-5349-a879-be13701a5047', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '067e3c8c-1fea-5349-a879-be13701a5047', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('60231605-5b91-5ffb-80f1-67e18bedb0a2', 'TNPSC_G4_2024_0051', 51, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6a575330-dd2d-5657-893e-9064e4ecb22e', '60231605-5b91-5ffb-80f1-67e18bedb0a2', 'en', 'He is hailed as the "Father of Tamil Publishing".')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('69e4be85-8b58-50b0-866c-d90c8fa5b0d8', '60231605-5b91-5ffb-80f1-67e18bedb0a2', 'ta', '“தமிழ் பதிப்புலகின் தலைமை” என்று போற்றப்படுபவர்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c8ebeb7e-e698-5e45-93f3-2bdd27414c2a', '60231605-5b91-5ffb-80f1-67e18bedb0a2', 'A', 'Satchidanandan', 'சச்சிதானந்தன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('89a6f567-0b7f-5d0e-aaac-a5f595997bcc', '60231605-5b91-5ffb-80f1-67e18bedb0a2', 'B', 'Arumuga Navalar', 'ஆறுமுக நாவலர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('94c62e91-5604-55be-8f48-93dbf92251a5', '60231605-5b91-5ffb-80f1-67e18bedb0a2', 'C', 'C. Vai. Thamootharanar', 'சி.வை. தாமோதரனார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4c945a80-2d1c-5847-b92b-b809f74f5c07', '60231605-5b91-5ffb-80f1-67e18bedb0a2', 'D', 'U. Ve. Saaminathiyar', 'உ.வே. சாமிநாதர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0e43b39b-269f-5a2c-9d63-bb234ca22eff', '60231605-5b91-5ffb-80f1-67e18bedb0a2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0ffac146-30b3-53b7-94d9-f4590bc721bb', '60231605-5b91-5ffb-80f1-67e18bedb0a2', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '60231605-5b91-5ffb-80f1-67e18bedb0a2', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ca953fad-20d1-5a1a-b5f3-2d259a0bbe44', 'TNPSC_G4_2024_0052', 52, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ba4348fa-6336-5c28-b5c2-9200cefbdeab', 'ca953fad-20d1-5a1a-b5f3-2d259a0bbe44', 'en', 'Statement 1: Rajaji was the head of Maharashtra''s coast.
Statement 2: M. Po. Si. proclaimed, "Even by giving leadership to the press, we will protect the head of the state."')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('53675d08-b78f-5145-91a3-f41f972ba4e8', 'ca953fad-20d1-5a1a-b5f3-2d259a0bbe44', 'ta', 'கூற்று 1 :Maharashtra கடற்கத்ததிற்கு தலைமை வகித்தவர் இராஜாஜி.
கூற்று 2 : அச்சுக்கத்ததில் "தலைமையக் கொடுத்தேனும் தலைநரகைக் காப்போம்" என்று ம.பொ.சி. முழங்கினார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a13d4b09-8c8a-52ba-9645-1348045b1336', 'ca953fad-20d1-5a1a-b5f3-2d259a0bbe44', 'A', 'Only statement 1 is correct', 'கூற்று 1 மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('707c1c03-db42-5cda-a140-f1112de95eb0', 'ca953fad-20d1-5a1a-b5f3-2d259a0bbe44', 'B', 'Only statement 2 is correct', 'கூற்று 2 மட்டும் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d93fc4ff-16fe-52f5-ac46-3991091a00a0', 'ca953fad-20d1-5a1a-b5f3-2d259a0bbe44', 'C', 'Both statement 1 and statement 2 are correct', 'கூற்று 1ம் கூற்று 2ம் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('75aa3c93-ddb2-5d48-8ff3-e3e2fcd568fc', 'ca953fad-20d1-5a1a-b5f3-2d259a0bbe44', 'D', 'Both statements are wrong', 'இரு கூற்றுகளும் தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('de34643b-b4af-5df4-881c-209de455f1d3', 'ca953fad-20d1-5a1a-b5f3-2d259a0bbe44', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f34b518a-4147-5f64-8be6-f6850721cbf4', 'ca953fad-20d1-5a1a-b5f3-2d259a0bbe44', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ca953fad-20d1-5a1a-b5f3-2d259a0bbe44', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('101b9d4f-c70a-5937-b240-de5c39c59c48', 'TNPSC_G4_2024_0053', 53, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('344f2d3c-91a3-5385-b96f-409ff762cb61', '101b9d4f-c70a-5937-b240-de5c39c59c48', 'en', 'He established the "Thiruvalluvar Traditional School" in Alvur, near Tiruchirappalli.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7c23811d-c4d7-5c33-bfe2-bae2c3661983', '101b9d4f-c70a-5937-b240-de5c39c59c48', 'ta', 'திருச்சிராப்பள்ளிக்கு அருகில் அமைந்துள்ள அல்வூரில "திருவுள்ள்குவர் தவச்சாலையை" அமைத்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2095e52e-27d1-5a81-a1c6-e5ff532caf7c', '101b9d4f-c70a-5937-b240-de5c39c59c48', 'A', 'Devanesan Paavannar', 'தேவநேசப் பாவாணர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('23b35bff-60cc-5fa8-8e01-38c27eb94ffa', '101b9d4f-c70a-5937-b240-de5c39c59c48', 'B', 'Ra. Ilango Manar', 'ரா. இளங்கோ மனார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('829d7a68-cdca-58cf-b1e4-ec6ccaa296b1', '101b9d4f-c70a-5937-b240-de5c39c59c48', 'C', 'M. Po. Sivagnanam', 'ம.பொ. சிவஞானம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('20c6e8ed-a6d7-5f10-85f5-72884ff8da85', '101b9d4f-c70a-5937-b240-de5c39c59c48', 'D', 'Kamadhe Malash', 'காமதே மலஷ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0ba4d250-c5cc-55ea-bccb-a7e0bac6893e', '101b9d4f-c70a-5937-b240-de5c39c59c48', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('bd202f6e-0b63-5313-abde-e7d1c1ef5b61', '101b9d4f-c70a-5937-b240-de5c39c59c48', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '101b9d4f-c70a-5937-b240-de5c39c59c48', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c542b03f-dd97-51c6-ac61-dbfe081dff91', 'TNPSC_G4_2024_0054', 54, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6717d493-2e80-5cac-9ad0-7247b8a6dce9', 'c542b03f-dd97-51c6-ac61-dbfe081dff91', 'en', 'Which temple inspired Rajaraja Chola to build a temple?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('93fc4a59-b637-5c20-a8b7-ad0653b7afbd', 'c542b03f-dd97-51c6-ac61-dbfe081dff91', 'ta', 'இராஜராஜ சோழனுக்கு கோயிலில் கட்டவேண்டுமென்ற ஆர்வத்தைத் தூண்டிய கோயிலு எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('542ff288-a242-5eb8-b2a9-3a1ca2cc751f', 'c542b03f-dd97-51c6-ac61-dbfe081dff91', 'A', 'Rajarajavaram temple', 'இராஜராஜவரம் கோயில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('373fdbee-dea7-5da2-9911-e197289ff97c', 'c542b03f-dd97-51c6-ac61-dbfe081dff91', 'B', 'Pallava cave temple', 'பல்லவ குடைவரைக் கோயில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aae88693-16e3-5e61-aac5-369e02fdd995', 'c542b03f-dd97-51c6-ac61-dbfe081dff91', 'C', 'Madurai Meenakshi temple', 'மதுரை மீனாட்சி கோயில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0c065723-17f6-51cf-b412-a2941c532c3a', 'c542b03f-dd97-51c6-ac61-dbfe081dff91', 'D', 'Rajaraja simmachetram temple', 'இராஜசிம்மேச்சரம் கோயில்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('067ad439-5af6-5ffb-8133-62ff41870c04', 'c542b03f-dd97-51c6-ac61-dbfe081dff91', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1de4db2d-7ff8-5948-b6fd-3a4b3c2af862', 'c542b03f-dd97-51c6-ac61-dbfe081dff91', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c542b03f-dd97-51c6-ac61-dbfe081dff91', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f5fc3e97-17f0-576e-b445-59fb77fc6302', 'TNPSC_G4_2024_0055', 55, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('39f4cfe2-a959-5d6d-bae6-5cf80498a1c6', 'f5fc3e97-17f0-576e-b445-59fb77fc6302', 'en', 'Write the meaning conveyed by the proverb ''Even mountains will erode if they stand still''.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fa53db74-e8ae-5d93-9cc3-a20b158baf92', 'f5fc3e97-17f0-576e-b445-59fb77fc6302', 'ta', 'குந்தி நின்றால் குன்றும் கரையும் என்னும் பழமொழி உணர்த்தும் பொருளை எழுது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bf98315e-27d2-589b-9d0b-1fc997a367d1', 'f5fc3e97-17f0-576e-b445-59fb77fc6302', 'A', 'Useless word', 'பயனற்ற சொல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b0ccf78b-d135-577e-b4e0-2142aa943eb0', 'f5fc3e97-17f0-576e-b445-59fb77fc6302', 'B', 'The wealth of the idle will perish', 'உழைக்காதவன் செல்வம் அழியும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('10da30ca-f2e5-5151-922f-82651bc7b3ef', 'f5fc3e97-17f0-576e-b445-59fb77fc6302', 'C', 'Easily impressed on the mind', 'எளிதில் மனதில் பதித்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('003be762-499f-533d-b8f2-ddd7aacf7f86', 'f5fc3e97-17f0-576e-b445-59fb77fc6302', 'D', 'Accidental event', 'தற்செயல் நிகழ்வு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6e161373-3173-5961-9c78-0993afce6114', 'f5fc3e97-17f0-576e-b445-59fb77fc6302', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('482c43ad-d0cd-5d47-affe-64de5022279d', 'f5fc3e97-17f0-576e-b445-59fb77fc6302', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f5fc3e97-17f0-576e-b445-59fb77fc6302', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('52d9d056-6cda-5f26-8ad6-974a7eebc245', 'TNPSC_G4_2024_0056', 56, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9bcf6e02-0133-5d4e-b1fe-f1e5aa01cccc', '52d9d056-6cda-5f26-8ad6-974a7eebc245', 'en', 'Arrange in alphabetical order.
Arrange the proper nouns in alphabetical order.
Padam, Thavil, Kanipoorai, Udukki, Nagasuram, Madhurai.
(A) Thavil, Padam, Kanipoorai, Nagasuram, Madhurai, Udukki
(B) Udukki, Kanipoorai, Thavil, Nagasuram, Padam, Madhurai
(C) Padam, Udukki, Madhurai, Nagasuram, Kanipoorai, Thavil
(D) Nagasuram, Kanipoorai, Udukki, Thavil, Madhurai
(E) Answer not known')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fcfbd7e3-f57e-5f98-9042-3f0b3b2f2cb9', '52d9d056-6cda-5f26-8ad6-974a7eebc245', 'ta', 'அகர வரிசைப்படுத்துக.
இளையனது பெயர்ச்சொற்கள் அகர வரிசைப்படுத்துக.
படம், தவில், கணிப்பறை, உடுக்கை, நாகசுரம், மதுர.
(A) தவில், படம், கணிப்பறை, நாகசுரம், மதுர, உடுக்கை
(B) உடுக்கை, கணிப்பறை, தவில், நாகசுரம், படம், மதுர
(C) படம், உடுக்கை, மதுர, நாகசுரம், கணிப்பறை, தவில்
(D) நாகசுரம், கணிப்பறை, உடுக்கை, தவில், மதுர
(E) விடை தெரியவில்லை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d814f4b4-c09a-54ed-a1a0-f5b32946825d', '52d9d056-6cda-5f26-8ad6-974a7eebc245', 'A', 'Thavil, Padam, Kanipoorai, Nagasuram, Madhurai, Udukki', 'தவில், படம், கணிப்பறை, நாகசுரம், மதுர, உடுக்கை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce931a77-457e-54e2-ab3b-944f6b986a94', '52d9d056-6cda-5f26-8ad6-974a7eebc245', 'B', 'Udukki, Kanipoorai, Thavil, Nagasuram, Padam, Madhurai', 'உடுக்கை, கணிப்பறை, தவில், நாகசுரம், படம், மதுர', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6b2bb3c5-17bd-5888-91ac-81ec2bc2acb5', '52d9d056-6cda-5f26-8ad6-974a7eebc245', 'C', 'Padam, Udukki, Madhurai, Nagasuram, Kanipoorai, Thavil', 'படம், உடுக்கை, மதுர, நாகசுரம், கணிப்பறை, தவில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3075c7f6-d028-5ed1-a5aa-725541d2fca8', '52d9d056-6cda-5f26-8ad6-974a7eebc245', 'D', 'Nagasuram, Kanipoorai, Udukki, Thavil, Madhurai', 'நாகசுரம், கணிப்பறை, உடுக்கை, தவில், மதுர', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bd84a8f1-61e7-56cb-9b38-2e7cd3e3febd', '52d9d056-6cda-5f26-8ad6-974a7eebc245', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0ac4cc65-b660-5c01-abe1-5ec4846747a5', '52d9d056-6cda-5f26-8ad6-974a7eebc245', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '52d9d056-6cda-5f26-8ad6-974a7eebc245', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7b4a15ad-c4ba-5005-b991-c360a1cf43e2', 'TNPSC_G4_2024_0057', 57, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3f70641a-1931-5d5f-9e50-22eb12783dcc', '7b4a15ad-c4ba-5005-b991-c360a1cf43e2', 'en', 'Give the grammatical description for "மனக்குரங்கு".')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5f4069cf-cad1-50c6-8f7c-863f3eeca804', '7b4a15ad-c4ba-5005-b991-c360a1cf43e2', 'ta', '"மனக்குரங்கு"-என்னுந் தொல்லுயிர் இலக்கணக் குறிப்புத் தருக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e0deafc-f5d9-5968-98ce-b8b0e5895994', '7b4a15ad-c4ba-5005-b991-c360a1cf43e2', 'A', 'Metaphor', 'உருவகம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f4080837-8f8f-5c82-8c21-72644040f8cd', '7b4a15ad-c4ba-5005-b991-c360a1cf43e2', 'B', 'Verbal noun', 'வினைப்பெயர்ச்சொல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3fce4b81-9b54-5c8f-8677-602c94036aed', '7b4a15ad-c4ba-5005-b991-c360a1cf43e2', 'C', 'Simile aggregation', 'உவமத்தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9be4a3c7-6783-53ea-99e7-c0ae2b78fa2b', '7b4a15ad-c4ba-5005-b991-c360a1cf43e2', 'D', 'Adjective phrase', 'உரிச்சொற்றொடர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('301473d5-7796-5144-925f-33cbcdbb4073', '7b4a15ad-c4ba-5005-b991-c360a1cf43e2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3740f0a8-de1d-5e96-af48-903a0a9af127', '7b4a15ad-c4ba-5005-b991-c360a1cf43e2', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7b4a15ad-c4ba-5005-b991-c360a1cf43e2', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1e12ee51-6432-5fa0-8444-cb8aaabdd3e7', 'TNPSC_G4_2024_0058', 58, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8ab027aa-5c92-5d2c-8ebf-adc33bd67ad0', '1e12ee51-6432-5fa0-8444-cb8aaabdd3e7', 'en', 'Match the following:
(A) Sea
(C) Paravai (Ocean/Sea)
(E) Answer not known')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9166b6f7-2a9c-54a9-9816-d3f4edbf32ef', '1e12ee51-6432-5fa0-8444-cb8aaabdd3e7', 'ta', 'பொருத்துக
(A) கடல்
(C) பரவை
(E) விடை தெரியவில்லை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c54c0325-f279-532d-830f-419a23c841a7', '1e12ee51-6432-5fa0-8444-cb8aaabdd3e7', 'A', 'Sea', 'கடல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('181c9b94-c115-589b-a5a8-3c647c289c7b', '1e12ee51-6432-5fa0-8444-cb8aaabdd3e7', 'B', 'Ocean/Sea', 'ஆழி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3ce3ff6c-9b99-5ac8-863e-b2b4b24e08b2', '1e12ee51-6432-5fa0-8444-cb8aaabdd3e7', 'C', 'Paravai (Ocean/Sea)', 'பரவை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ef57c26-9294-5eee-a49c-318d70e2c5d8', '1e12ee51-6432-5fa0-8444-cb8aaabdd3e7', 'D', 'River', 'ஆறு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('506c4765-d07a-5d79-803e-cfbedb7caf98', '1e12ee51-6432-5fa0-8444-cb8aaabdd3e7', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d447973f-ce87-54e1-be9a-761ba16e89a2', '1e12ee51-6432-5fa0-8444-cb8aaabdd3e7', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1e12ee51-6432-5fa0-8444-cb8aaabdd3e7', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('52c3a310-92aa-5892-b5a8-9cc20cf52296', 'TNPSC_G4_2024_0059', 59, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bb99a0aa-c641-5a5e-ab27-c9334477cb10', '52c3a310-92aa-5892-b5a8-9cc20cf52296', 'en', 'Correct the error.
(A) Peacock calls, cuckoo sings, owl hoots.
(B) Peacock calls, cuckoo calls, owl sings.
(C) Peacock calls, cuckoo sings, owl hoots.
(D) Peacock sings, cuckoo narrates, owl hoots.
(E) Answer not known')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b16bf8f2-f259-5e5b-aba0-20affd736448', '52c3a310-92aa-5892-b5a8-9cc20cf52296', 'ta', 'பிழை திருத்தம் செய்க.
(A) மயில் அகவும் குயில் கூவும் ஆந்தை அகவும்
(B) மயில் அகவும் குயில் அகவும் ஆந்தை கூவும்
(C) மயில் அகவும் குயில் கூவும் ஆந்தை அகவும்
(D) மயில் கூவும் குயில் அவளும் ஆந்தை அகவும்
(E) விடை தெரியவில்லை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('81ed1da9-30c7-5778-8aa1-aed7bd8331ec', '52c3a310-92aa-5892-b5a8-9cc20cf52296', 'A', 'Peacock calls, cuckoo sings, owl hoots.', 'மயில் அகவும் குயில் கூவும் ஆந்தை அகவும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6e2845a5-0b8e-5258-bf2f-545eee011243', '52c3a310-92aa-5892-b5a8-9cc20cf52296', 'B', 'Peacock calls, cuckoo calls, owl sings.', 'மயில் அகவும் குயில் அகவும் ஆந்தை கூவும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f7450ac1-72c1-571f-8142-84ad1ff08ab9', '52c3a310-92aa-5892-b5a8-9cc20cf52296', 'C', 'Peacock calls, cuckoo sings, owl hoots.', 'மயில் அகவும் குயில் கூவும் ஆந்தை அகவும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3eb2c91e-dbf7-5a9b-a576-20ed1868d5f0', '52c3a310-92aa-5892-b5a8-9cc20cf52296', 'D', 'Peacock sings, cuckoo narrates, owl hoots.', 'மயில் கூவும் குயில் அவளும் ஆந்தை அகவும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5cd5bd0b-c420-5c00-baf5-5f783829706d', '52c3a310-92aa-5892-b5a8-9cc20cf52296', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b6d31690-fdfa-59da-ae02-90f0588507e8', '52c3a310-92aa-5892-b5a8-9cc20cf52296', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '52c3a310-92aa-5892-b5a8-9cc20cf52296', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b1daf108-a71b-5c44-ad94-1d0c8e9141c3', 'TNPSC_G4_2024_0060', 60, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('db3606dd-3239-5312-81ae-c0a0d7c47a49', 'b1daf108-a71b-5c44-ad94-1d0c8e9141c3', 'en', 'Correct the error.
(A) A bird''s honey for a bird, for a poor man, for an old man.
(B) Bird''s honey for a bird and a poor man.
(C) Bird''s honey for a bird and a poor man.
(D) Bird''s honey for a bird and a poor man.
(E) Answer not known')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ed7fdff3-0bee-5524-a584-9028b37fabeb', 'b1daf108-a71b-5c44-ad94-1d0c8e9141c3', 'ta', 'பிழை திருத்தம் செய்க.
(A) வானம்பாடித் தேன் ஈருக்க ஏழைக்கு கிழவனுக்கு ஏழைக்கு கிழவனுக்கு
(B) வானம்பாடித் தேன் ஈருக்க ஏழைக்கு கிழவனுக்கு
(C) வானம்பாடித் தேன் ஈருக்க ஏழைக்கு கிழவனுக்கு
(D) வானம்பாடித் தேன் ஈருக்க ஏழைக்கு கிழவனுக்கு
(E) விடை தெரியவில்லை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('747b579f-b8c6-5fcb-abc1-195ce8180b6a', 'b1daf108-a71b-5c44-ad94-1d0c8e9141c3', 'A', 'A bird''s honey for a bird, for a poor man, for an old man.', 'வானம்பாடித் தேன் ஈருக்க ஏழைக்கு கிழவனுக்கு ஏழைக்கு கிழவனுக்கு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3eab8b93-6a82-5ede-a91b-8b8e2fb53cae', 'b1daf108-a71b-5c44-ad94-1d0c8e9141c3', 'B', 'Bird''s honey for a bird and a poor man.', 'வானம்பாடித் தேன் ஈருக்க ஏழைக்கு கிழவனுக்கு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('46ab182a-f141-51e1-8768-b023b974a648', 'b1daf108-a71b-5c44-ad94-1d0c8e9141c3', 'C', 'Bird''s honey for a bird and a poor man.', 'வானம்பாடித் தேன் ஈருக்க ஏழைக்கு கிழவனுக்கு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('30276f8a-7387-583e-81de-1a576d8147c1', 'b1daf108-a71b-5c44-ad94-1d0c8e9141c3', 'D', 'Bird''s honey for a bird and a poor man.', 'வானம்பாடித் தேன் ஈருக்க ஏழைக்கு கிழவனுக்கு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f996e3a9-f52c-5cda-ba3a-fbc15552fe84', 'b1daf108-a71b-5c44-ad94-1d0c8e9141c3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9a88c087-25b1-5857-bee7-332f5008fd88', 'b1daf108-a71b-5c44-ad94-1d0c8e9141c3', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b1daf108-a71b-5c44-ad94-1d0c8e9141c3', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c55fd044-c567-5d4b-9c1f-00a1dc8d8aa2', 'TNPSC_G4_2024_0061', 61, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('746391df-a546-5e6c-8f1d-2d6415ef02e2', 'c55fd044-c567-5d4b-9c1f-00a1dc8d8aa2', 'en', 'Identify the causative verbs (பிறவினைச் சொற்கள்).')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('daa131d7-c43b-53d9-88ef-e7490e2cdf1c', 'c55fd044-c567-5d4b-9c1f-00a1dc8d8aa2', 'ta', 'பிறவினைச் சொற்களைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b2a41b2a-6a21-54a5-bb86-d60ae0b61b44', 'c55fd044-c567-5d4b-9c1f-00a1dc8d8aa2', 'A', 'nainathaan, padiththaan', 'நனைத்தான், படித்தான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a18da5e5-c4f4-5e94-974a-1fda0877e390', 'c55fd044-c567-5d4b-9c1f-00a1dc8d8aa2', 'B', 'thiruththinaan, nainathaan', 'திருத்தினான், நனைத்தான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3ab96e96-b2fd-5cd6-817d-257568593adc', 'c55fd044-c567-5d4b-9c1f-00a1dc8d8aa2', 'C', 'varuviththaan, thiruththinaan', 'வருவித்தான், திருத்தினான்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('46f8ec59-a061-52a6-a4b1-b763138a90de', 'c55fd044-c567-5d4b-9c1f-00a1dc8d8aa2', 'D', 'padiththaan, varuviththaan', 'படித்தான், வருவித்தான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2864c31c-ca12-55eb-9724-760f60c473c1', 'c55fd044-c567-5d4b-9c1f-00a1dc8d8aa2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('df6123d0-c18e-58bb-a89e-4685d61b93c3', 'c55fd044-c567-5d4b-9c1f-00a1dc8d8aa2', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c55fd044-c567-5d4b-9c1f-00a1dc8d8aa2', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('27a747ad-19a4-591b-99e4-c1e7659e24f1', 'TNPSC_G4_2024_0062', 62, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('76417058-7a39-5ef8-a16c-779b4a782b0f', '27a747ad-19a4-591b-99e4-c1e7659e24f1', 'en', 'Identify the type of sentence for the following:
''Poonguzhali yaazh meettinaal''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5c443c21-80a6-5f85-90a0-aaf413021b77', '27a747ad-19a4-591b-99e4-c1e7659e24f1', 'ta', 'பின்வரும் தொடரைக் கண்டறிக.
''பூங்குழலி யாழ் மீட்டினாள்''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2d35024d-a719-5ba2-bdf7-133391f833c5', '27a747ad-19a4-591b-99e4-c1e7659e24f1', 'A', 'Negative sentence', 'எதிர்மறைத் தொடர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0b46251f-c014-5a8d-802e-b90387a54b35', '27a747ad-19a4-591b-99e4-c1e7659e24f1', 'B', 'Active voice sentence', 'செய்வினைத் தொடர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b832d5e8-32d8-53d9-88d9-e88075f36ac4', '27a747ad-19a4-591b-99e4-c1e7659e24f1', 'C', 'Passive voice sentence', 'செயப்பாட்டு வினைத் தொடர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b475601f-8783-5c18-aa9d-f01b92015e43', '27a747ad-19a4-591b-99e4-c1e7659e24f1', 'D', 'Imperative / Desiderative sentence', 'விழைவுத் தொடர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('504a1733-c8c0-570e-96dd-840ea5372f9a', '27a747ad-19a4-591b-99e4-c1e7659e24f1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('259d6aca-de80-5b05-8c21-89445d2779b9', '27a747ad-19a4-591b-99e4-c1e7659e24f1', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '27a747ad-19a4-591b-99e4-c1e7659e24f1', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('dcdfa6fc-7d15-5e22-ae28-5f5962417417', 'TNPSC_G4_2024_0063', 63, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d3d16c0e-f2a1-55e3-9e5f-c069623ca6d6', 'dcdfa6fc-7d15-5e22-ae28-5f5962417417', 'en', 'Formulate a suitable question for the given answer:
Business science discovers goods in order to multiply investments.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c767b0b2-96a7-5263-8589-08d47ea495bd', 'dcdfa6fc-7d15-5e22-ae28-5f5962417417', 'ta', 'விடைக்கேற்ற வினா அமைத்தல்.
வணிக அறிவியல் முதலீட்டைப் பெருக்குவதற்காகப் பொருட்களைக் கண்டுபிடிக்கிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4b381df1-206e-5fef-a949-729b82d1bf7e', 'dcdfa6fc-7d15-5e22-ae28-5f5962417417', 'A', 'What is business science?', 'வணிக அறிவியல் என்றால் என்ன?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('10ed2b4f-b29c-5ec0-86fd-87bd2c12f3fe', 'dcdfa6fc-7d15-5e22-ae28-5f5962417417', 'B', 'To multiply what kind of investment does it discover goods?', 'எத்தகைய முதலீட்டைப் பெருக்குவதற்காகப் பொருட்களைக் கண்டுபிடிக்கிறது?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c1a8aa6-cf49-500c-9274-a8526637cd70', 'dcdfa6fc-7d15-5e22-ae28-5f5962417417', 'C', 'Does business science discover goods to get investment?', 'வணிக அறிவியல் முதலீட்டைப் பெறுவதற்குப் பொருட்களைக் கண்டுபிடிக்கிறதா?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b5124c63-7bcd-519b-a5f1-b41fafa70e8a', 'dcdfa6fc-7d15-5e22-ae28-5f5962417417', 'D', 'Which investment needs to be multiplied?', 'எந்த முதலீட்டைப் பெருக்க வேண்டும்?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d184bd06-25c9-5945-8b76-9024e257f2a8', 'dcdfa6fc-7d15-5e22-ae28-5f5962417417', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1c377490-c25b-587e-84c3-18af9e616d07', 'dcdfa6fc-7d15-5e22-ae28-5f5962417417', 'ALL', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'dcdfa6fc-7d15-5e22-ae28-5f5962417417', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b1639ed3-3317-5140-b383-93d5a7b5d016', 'TNPSC_G4_2024_0064', 64, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a652b8c3-37d8-546f-91af-d904eb7a8a79', 'b1639ed3-3317-5140-b383-93d5a7b5d016', 'en', 'Arrange in alphabetical order.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4cdb04b5-8cfa-5928-9fd8-b83ba0accacd', 'b1639ed3-3317-5140-b383-93d5a7b5d016', 'ta', 'அகர வரிசைப்படுத்துக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('86419e4a-c5fc-562d-97e3-834c471c6056', 'b1639ed3-3317-5140-b383-93d5a7b5d016', 'A', 'கேள்வர், பொளிக்கு, நசைஇ, போந்து, மனனுகு, நல்குவர், சாவகர்', 'கேள்வர், பொளிக்கு, நசைஇ, போந்து, மனனுகு, நல்குவர், சாவகர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9248fb2c-3794-50a9-94f6-a2160c9e3cf4', 'b1639ed3-3317-5140-b383-93d5a7b5d016', 'B', 'சாவகர், நசைஇ, பொளிக்கு, மனனுகு, போந்து, கேள்வர், நல்குவர்', 'சாவகர், நசைஇ, பொளிக்கு, மனனுகு, போந்து, கேள்வர், நல்குவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('75b2d0b6-70a2-5fcf-a73b-89e72e5f742f', 'b1639ed3-3317-5140-b383-93d5a7b5d016', 'C', 'கேள்வர், சாவகர், நசைஇ, நல்குவர், பொளிக்கு, மனனுகு, போந்து', 'கேள்வர், சாவகர், நசைஇ, நல்குவர், பொளிக்கு, மனனுகு, போந்து', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('baf79e43-e265-5e83-b92d-4569f3fe4216', 'b1639ed3-3317-5140-b383-93d5a7b5d016', 'D', 'கேள்வர், சாவகர், நல்குவர், நசைஇ, பொளிக்கு, போந்து, மனனுகு', 'கேள்வர், சாவகர், நல்குவர், நசைஇ, பொளிக்கு, போந்து, மனனுகு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('43a3fab3-f02a-536f-a017-5ef775de1fdd', 'b1639ed3-3317-5140-b383-93d5a7b5d016', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('005fb8c7-42af-5f58-b793-7699ef8fff22', 'b1639ed3-3317-5140-b383-93d5a7b5d016', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b1639ed3-3317-5140-b383-93d5a7b5d016', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('85304eb2-9358-55c8-af7a-84289918e50f', 'TNPSC_G4_2024_0065', 65, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5acfb4a1-96ee-5824-8904-7e6ec957c7d6', '85304eb2-9358-55c8-af7a-84289918e50f', 'en', 'The verb and noun derived from the root ''த''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dd3f2402-5173-5f91-8332-c1e5e571447a', '85304eb2-9358-55c8-af7a-84289918e50f', 'ta', 'த என்ற வேர்ச்சொல்லின் வினையையையும் பெயர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('37cd7ac2-da21-5aac-8a62-261853cb4eec', '85304eb2-9358-55c8-af7a-84289918e50f', 'A', 'தந்து', 'தந்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e9b72509-0999-574c-a439-58853f2d504a', '85304eb2-9358-55c8-af7a-84289918e50f', 'B', 'தந்த', 'தந்த', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d04018d-8980-5a9d-a8ed-e19a8add1729', '85304eb2-9358-55c8-af7a-84289918e50f', 'C', 'தந்தது', 'தந்தது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b77b5591-50d9-50f4-b812-6ffe1039d2b6', '85304eb2-9358-55c8-af7a-84289918e50f', 'D', 'தந்தவர்', 'தந்தவர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('958c3a66-3ab4-592c-bda3-26b02abc421a', '85304eb2-9358-55c8-af7a-84289918e50f', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('611fd4cb-9f92-5a4f-bce6-33f71f29142e', '85304eb2-9358-55c8-af7a-84289918e50f', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '85304eb2-9358-55c8-af7a-84289918e50f', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0a183f9f-be99-5866-98e4-c44e7261ace7', 'TNPSC_G4_2024_0066', 66, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f7d05367-b494-53bc-9167-6d9a79f86f38', '0a183f9f-be99-5866-98e4-c44e7261ace7', 'en', 'Choose the root word. Malar went home.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('86d0489f-fb5a-531e-b85c-5dbf9cef7e2e', '0a183f9f-be99-5866-98e4-c44e7261ace7', 'ta', 'வேர்ச்சொல்லைத் தேர்வு செய்க.
மலர் வீட்டுக்குச் சென்றாள்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('91f22398-61c2-5178-9f30-60a5b2f21555', '0a183f9f-be99-5866-98e4-c44e7261ace7', 'A', 'சென்ற', 'சென்ற', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('23bae42d-8ef0-5981-bc07-36c3d871be90', '0a183f9f-be99-5866-98e4-c44e7261ace7', 'B', 'செல்ல', 'செல்ல', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6585d9c4-cda2-5baa-9baf-27523ee055e3', '0a183f9f-be99-5866-98e4-c44e7261ace7', 'C', 'செல்', 'செல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7680bf2-26b7-5bf7-bc38-002bd9ffff3e', '0a183f9f-be99-5866-98e4-c44e7261ace7', 'D', 'சென்று', 'சென்று', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fa172b4b-5706-5433-b2c0-7b0b472c972f', '0a183f9f-be99-5866-98e4-c44e7261ace7', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2cc6b251-307e-5c68-b98e-960580ca0579', '0a183f9f-be99-5866-98e4-c44e7261ace7', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0a183f9f-be99-5866-98e4-c44e7261ace7', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4dcc047e-a2e5-523f-a00b-da9412ec1c3d', 'TNPSC_G4_2024_0067', 67, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f3309ab6-a9d8-5438-9179-b5145e3f5d49', '4dcc047e-a2e5-523f-a00b-da9412ec1c3d', 'en', 'Understand the correct meaning of the correct sound difference. Kal, Kuzh, Kul')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('101e88d3-892e-5482-965f-5663c11fe60c', '4dcc047e-a2e5-523f-a00b-da9412ec1c3d', 'ta', 'ஒலி வேறுபாட்டி65995 சரியான் பொருளை அறிதல்.
கல், குழ், குள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1c1b1424-21d9-5dc7-ad85-43075da84ba1', '4dcc047e-a2e5-523f-a00b-da9412ec1c3d', 'A', 'கருப்பம், கன்று, சப்தம்', 'கருப்பம், கன்று, சப்தம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('864b2f85-84b1-5094-aa72-5c01ef02ccff', '4dcc047e-a2e5-523f-a00b-da9412ec1c3d', 'B', 'சப்தம், கவர், தானியம்', 'சப்தம், கவர், தானியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e3d39868-7745-53d7-a06c-b42fc9f2a032', '4dcc047e-a2e5-523f-a00b-da9412ec1c3d', 'C', 'ஆலோசைனை, ஆணை, வாய்ப்பில்', 'ஆலோசைனை, ஆணை, வாய்ப்பில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f9501ed5-45e7-5601-850a-3967061d7679', '4dcc047e-a2e5-523f-a00b-da9412ec1c3d', 'D', 'ஆணை, முற்றுக்கைடு, சருடும', 'ஆணை, முற்றுக்கைடு, சருடும', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8f18c127-8e2a-5056-80c9-749eda41596f', '4dcc047e-a2e5-523f-a00b-da9412ec1c3d', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('dcd29556-4f50-54a9-bdb8-4fd10fa57dad', '4dcc047e-a2e5-523f-a00b-da9412ec1c3d', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4dcc047e-a2e5-523f-a00b-da9412ec1c3d', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1559e961-3620-51e4-bdb7-30d637ba192a', 'TNPSC_G4_2024_0068', 68, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6f7f1c9d-c456-599b-874b-08563d89f453', '1559e961-3620-51e4-bdb7-30d637ba192a', 'en', 'Identify the erroneous sentence.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6215e00d-07ec-5c9d-8375-06e14c7b1cd9', '1559e961-3620-51e4-bdb7-30d637ba192a', 'ta', 'பிழைபற்றும் தொடரைசைக் கண்டறி க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('58289662-f4c1-5714-b944-07761e75bd33', '1559e961-3620-51e4-bdb7-30d637ba192a', 'A', 'எங்களுருல் புலவர் ஒருவர் வாழ்ந்தார்', 'எங்களுருல் புலவர் ஒருவர் வாழ்ந்தார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d0de3efb-f69a-5e7c-bbdc-c20830eb3e73', '1559e961-3620-51e4-bdb7-30d637ba192a', 'B', 'எங்களுருல் புலவர் இருவர் வாழ்ந்தது', 'எங்களுருல் புலவர் இருவர் வாழ்ந்தது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c8c87521-4317-5b4a-be4c-fa07d12a8551', '1559e961-3620-51e4-bdb7-30d637ba192a', 'C', 'எங்களுருல் பல புலவர்கள் வாழ்ந்தார்', 'எங்களுருல் பல புலவர்கள் வாழ்ந்தார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dfd83c4f-321b-5593-845c-38707ba740da', '1559e961-3620-51e4-bdb7-30d637ba192a', 'D', 'எங்களுருல் புலவர்கள் வாழ்ந்தாள்', 'எங்களுருல் புலவர்கள் வாழ்ந்தாள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8b4a386b-9ad4-5635-b0cb-530e138aa0a1', '1559e961-3620-51e4-bdb7-30d637ba192a', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('513d83bc-bba4-5831-8d08-a35e5f035dbb', '1559e961-3620-51e4-bdb7-30d637ba192a', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1559e961-3620-51e4-bdb7-30d637ba192a', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0e742617-4ef0-5a31-8962-8921ab81c33e', 'TNPSC_G4_2024_0069', 69, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f8653a3b-007b-5484-a7ab-ba5ab3ef6b56', '0e742617-4ef0-5a31-8962-8921ab81c33e', 'en', 'Arrange the following word usages in order.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('37cc1526-f3c8-587f-9292-f8f420e52a9e', '0e742617-4ef0-5a31-8962-8921ab81c33e', 'ta', 'கீழ்க்காணும் சொல்வழக்கினை வரிசைப்படுத்துக.
(I) நாகரிகம் கருதி மறைமுகமாகக் குறிப்பிடுதல் இடக்கரடக்கல்
(II) மங்களமான சொற்களை மாற்றி மங்களம் இல்லாச் சொற்களால் குறிப்பிடுதல் மங்களம்
(III) ஒரு சொல்லுக்கு மாற்றாக வேறு சொல்லைப் பயன்படுத்தும் முறையே இடக்கரடக்கல், மங்களம் ஆகியனவாகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4d178e38-c3ac-5546-9095-f7ed8cfae2eb', '0e742617-4ef0-5a31-8962-8921ab81c33e', 'A', '(I) Correct (II) Correct (III) Incorrect', '(I) சரி (II) சரி (III) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('27c9ca92-7dfb-552c-be35-896f5a225b18', '0e742617-4ef0-5a31-8962-8921ab81c33e', 'B', '(I) Correct (II) Incorrect (III) Correct', '(I) சரி (II) தவறு (III) சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e540fc83-36b5-5907-a63b-fe73819d17fd', '0e742617-4ef0-5a31-8962-8921ab81c33e', 'C', '(I) Correct (II) Incorrect (III) Incorrect', '(I) சரி (II) தவறு (III) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6757dd06-d620-52ea-bd46-30b76157ee23', '0e742617-4ef0-5a31-8962-8921ab81c33e', 'D', '(I) Incorrect (II) Correct (III) Correct', '(I) தவறு (II) சரி (III) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('338fd16f-8b48-5ff1-a809-c2d08e9218db', '0e742617-4ef0-5a31-8962-8921ab81c33e', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1de2953d-ba76-5c43-aaaa-627b6fc498d0', '0e742617-4ef0-5a31-8962-8921ab81c33e', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0e742617-4ef0-5a31-8962-8921ab81c33e', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bbe307b1-d959-55ab-92c2-13646e0ba76c', 'TNPSC_G4_2024_0070', 70, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('09456b52-1162-5cc9-a784-349652b4a39d', 'bbe307b1-d959-55ab-92c2-13646e0ba76c', 'en', 'The rhythm (osai) appropriate for Venpa')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('54706fab-6997-5220-b7d0-65f2676d287f', 'bbe307b1-d959-55ab-92c2-13646e0ba76c', 'ta', 'வெண்பா-வுக்குரிய ஓசை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a4b79253-9c6c-5484-8998-853a8fc55935', 'bbe307b1-d959-55ab-92c2-13646e0ba76c', 'A', 'Thullal', 'துள்ளல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('08812844-19bb-52d2-897c-45840ebb79d5', 'bbe307b1-d959-55ab-92c2-13646e0ba76c', 'B', 'Thoongal', 'தூங்கல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af6b91ca-ae00-50cc-8354-b63ddfafd852', 'bbe307b1-d959-55ab-92c2-13646e0ba76c', 'C', 'Ahaval', 'அகவல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d02f52f0-a668-5108-ab88-40b767458148', 'bbe307b1-d959-55ab-92c2-13646e0ba76c', 'D', 'Seppal', 'செப்பல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8edf5005-8016-56ec-8bf5-907f24bfa7c2', 'bbe307b1-d959-55ab-92c2-13646e0ba76c', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('bf936a66-2b3b-553f-be57-c20bce8774ba', 'bbe307b1-d959-55ab-92c2-13646e0ba76c', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bbe307b1-d959-55ab-92c2-13646e0ba76c', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3b01914d-e8fc-5e01-b890-c8f8643a4301', 'TNPSC_G4_2024_0071', 71, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('889808a1-da6b-5f3c-836a-d7eabecab1d4', '3b01914d-e8fc-5e01-b890-c8f8643a4301', 'en', 'Select the correct match.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7dfcdc91-1a15-5a7e-8366-1f958701bcfc', '3b01914d-e8fc-5e01-b890-c8f8643a4301', 'ta', 'பொருத்தமான பொருளைத் தேர்வு செய்தல்.
(a) முல்லைப்பாட்டு - 1. கண்ணதாசன்
(b) காசிக்காண்டம் - 2. இளங்கோவடிகள்
(c) சிலப்பதிகாரம் - 3. நப்பூதனார்
(d) காலக்கணிதம் - 4. அதிவீரராமப்பண்டியர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c8c0c37-425f-5d6f-90a5-c44ec1e5bdcf', '3b01914d-e8fc-5e01-b890-c8f8643a4301', 'A', '1 2 3 4', '1 2 3 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1978dbd4-f3cc-518a-8574-3f47cfd23b29', '3b01914d-e8fc-5e01-b890-c8f8643a4301', 'B', '3 4 2 1', '3 4 2 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('70611e38-b87b-5820-bbee-c3c195e1f94e', '3b01914d-e8fc-5e01-b890-c8f8643a4301', 'C', '2 4 3 1', '2 4 3 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('06ef22e5-507f-5512-86f5-c7abf0cd074e', '3b01914d-e8fc-5e01-b890-c8f8643a4301', 'D', '2 3 1 4', '2 3 1 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97379101-6872-5c37-bba8-223d0be691d5', '3b01914d-e8fc-5e01-b890-c8f8643a4301', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a0171665-422c-5b3e-90e0-3d45cd48bb74', '3b01914d-e8fc-5e01-b890-c8f8643a4301', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3b01914d-e8fc-5e01-b890-c8f8643a4301', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('20bf11da-86c6-538b-b1f4-d1946afbd4f8', 'TNPSC_G4_2024_0072', 72, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('28e4b11d-c201-51ee-af26-ed8d3cdb2767', '20bf11da-86c6-538b-b1f4-d1946afbd4f8', 'en', 'Meaning of the single letter word ''ஐ''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('da19b242-4ff2-5d74-817e-4f0df33c2fca', '20bf11da-86c6-538b-b1f4-d1946afbd4f8', 'ta', 'ஐ - எனும் ஓரெழுத்து ஒரு மொழியின் பொருள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1ae79665-cf7d-55e5-9ce0-079af8fec828', '20bf11da-86c6-538b-b1f4-d1946afbd4f8', 'A', 'King', 'அரசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5a870c83-8774-59a2-b5f0-a576f0eecb5b', '20bf11da-86c6-538b-b1f4-d1946afbd4f8', 'B', 'Hero', 'வீரன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('04aec0dd-d0b4-5b08-bb96-f2b5d7d0cb3a', '20bf11da-86c6-538b-b1f4-d1946afbd4f8', 'C', 'Spy', 'ஒற்றன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('48694c52-5ab3-58ad-aa26-17e4ca22ff00', '20bf11da-86c6-538b-b1f4-d1946afbd4f8', 'D', 'Leader', 'தலைவன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d33dc0af-76d2-57be-9edf-d99aba169b40', '20bf11da-86c6-538b-b1f4-d1946afbd4f8', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9cf96ac2-f04e-5f80-8d03-47dc32cefc0a', '20bf11da-86c6-538b-b1f4-d1946afbd4f8', 'A/D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '20bf11da-86c6-538b-b1f4-d1946afbd4f8', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('019a82f5-6749-56a8-8ae1-0dc4f17b3044', 'TNPSC_G4_2024_0073', 73, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('02ef1979-07a2-583d-8ca9-96b49f0cb6d1', '019a82f5-6749-56a8-8ae1-0dc4f17b3044', 'en', 'Tamil word for ''Fiction''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3a4ee7db-2cfe-53ee-b5e0-6567f2f5a3d2', '019a82f5-6749-56a8-8ae1-0dc4f17b3044', 'ta', 'Fiction என்னும் சொல்லின் தமிழ்ச் சொல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97a0c0c3-4b0a-5827-90ba-c3515088e3d8', '019a82f5-6749-56a8-8ae1-0dc4f17b3044', 'A', 'வனைவு', 'வனைவு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6884cdfe-af49-5478-b9fd-75cd928102e1', '019a82f5-6749-56a8-8ae1-0dc4f17b3044', 'B', 'புனைவு', 'புனைவு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('53483dd3-7306-5675-8fee-b12b314a9ae8', '019a82f5-6749-56a8-8ae1-0dc4f17b3044', 'C', 'புதுமை', 'புதுமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2304521f-5b1e-5a93-b427-56f225adca1b', '019a82f5-6749-56a8-8ae1-0dc4f17b3044', 'D', 'வளைவு', 'வளைவு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('92da4767-6078-5294-8a7a-7412a4ebb9a2', '019a82f5-6749-56a8-8ae1-0dc4f17b3044', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6c3feb6c-11bb-5333-a7bb-0492060c17a5', '019a82f5-6749-56a8-8ae1-0dc4f17b3044', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '019a82f5-6749-56a8-8ae1-0dc4f17b3044', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('483a988a-d41b-5659-a49b-ca134a8df4f4', 'TNPSC_G4_2024_0074', 74, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('92aa376c-400f-5f7c-9b4c-4e4e033da003', '483a988a-d41b-5659-a49b-ca134a8df4f4', 'en', '"கத்துங் குயிலோசை - சற்றே வந்து
காதிற் படவேண்டும்" - பாரதியார்.
இத்தொடரில் இடம்பெற்றுள்ள வழுவமைதியைக் குறிப்பிடுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fa808a13-b4fb-5502-9a3e-3b04aa467a64', '483a988a-d41b-5659-a49b-ca134a8df4f4', 'ta', '"கத்துங் குயிலோசை - சற்றே வந்து
காதிற் படவேண்டும்" - பாரதியார்.
இத்தொடரில் இடம்பெற்றுள்ள வழுவமைதியைக் குறிப்பிடுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b925f82d-47ec-56d5-ac0c-01f4fac9b978', '483a988a-d41b-5659-a49b-ca134a8df4f4', 'A', 'திணை வழுவமைதி', 'திணை வழுவமைதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be63ac12-3ff1-5bd0-ab4d-db7ac3fda272', '483a988a-d41b-5659-a49b-ca134a8df4f4', 'B', 'பால் வழுவமைதி', 'பால் வழுவமைதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('129a0f69-80a7-5a09-aa06-7a7fb9169fba', '483a988a-d41b-5659-a49b-ca134a8df4f4', 'C', 'மரபு வழுவமைதி', 'மரபு வழுவமைதி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82b2ef9d-1237-5df8-97e3-05f020fdebe8', '483a988a-d41b-5659-a49b-ca134a8df4f4', 'D', 'இட வழுவமைதி', 'இட வழுவமைதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eb84fe59-b719-508f-9df5-d01bbe9f9331', '483a988a-d41b-5659-a49b-ca134a8df4f4', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('dc8ded02-49b2-5c24-9ee1-a4772a0ed680', '483a988a-d41b-5659-a49b-ca134a8df4f4', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '483a988a-d41b-5659-a49b-ca134a8df4f4', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d221b3d9-a2c0-5e48-a4f3-1955adc37d2e', 'TNPSC_G4_2024_0075', 75, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a40fd199-85fb-5a3a-a4a4-b04d9f467886', 'd221b3d9-a2c0-5e48-a4f3-1955adc37d2e', 'en', 'மணிமொழிக்கோவை - அடைமொழியால் குறிக்கப்படும் நூல்கள்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ec92f859-2154-528e-ae12-c1aac4b34781', 'd221b3d9-a2c0-5e48-a4f3-1955adc37d2e', 'ta', 'மணிமொழிக்கோவை - அடைமொழியால் குறிக்கப்படும் நூல்கள்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('202381af-6fdd-5888-a2a0-80ff78b824bc', 'd221b3d9-a2c0-5e48-a4f3-1955adc37d2e', 'A', 'நான்மணிக்கடிகை, முதுமொழிக்காஞ்சி, ஆசாரக்கோவை', 'நான்மணிக்கடிகை, முதுமொழிக்காஞ்சி, ஆசாரக்கோவை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('91069be7-e2dd-5e89-952c-7984df44d09f', 'd221b3d9-a2c0-5e48-a4f3-1955adc37d2e', 'B', 'இன்னா நாற்பது, இனியவை நாற்பது, களவழி நாற்பது', 'இன்னா நாற்பது, இனியவை நாற்பது, களவழி நாற்பது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('52c04fae-b3fb-5fd2-a41c-812620693898', 'd221b3d9-a2c0-5e48-a4f3-1955adc37d2e', 'C', 'இன்னா நாற்பது, நாலடியார், நான்மணிக்கடிகை', 'இன்னா நாற்பது, நாலடியார், நான்மணிக்கடிகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c6715bb3-e83c-5ba7-8f16-47e7309df197', 'd221b3d9-a2c0-5e48-a4f3-1955adc37d2e', 'D', 'பழமொழி, ஏலாதி, ஆசாரக்கோவை', 'பழமொழி, ஏலாதி, ஆசாரக்கோவை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f89e5389-9194-54cc-b228-45bcc731d9b5', 'd221b3d9-a2c0-5e48-a4f3-1955adc37d2e', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1e2e96f7-7b56-5fed-a0c5-ea78aac1b687', 'd221b3d9-a2c0-5e48-a4f3-1955adc37d2e', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd221b3d9-a2c0-5e48-a4f3-1955adc37d2e', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('381d3f36-da10-5430-8800-9c6490f4a8ff', 'TNPSC_G4_2024_0076', 76, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e902ed14-2e27-5821-b04e-707f86e8b0a9', '381d3f36-da10-5430-8800-9c6490f4a8ff', 'en', 'What does ''Pathinen'' mean?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b903205a-a462-532e-82cc-f370369dd406', '381d3f36-da10-5430-8800-9c6490f4a8ff', 'ta', 'பதினெண் என்றால்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('05d364cc-64bf-54ba-b136-d3a87c9925c7', '381d3f36-da10-5430-8800-9c6490f4a8ff', 'A', '18', '18', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1068e6a-690b-50d5-a4d0-1b84c12deadd', '381d3f36-da10-5430-8800-9c6490f4a8ff', 'B', '20', '20', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('91dfc29a-81d3-53fa-83b3-2c3d7f7dacae', '381d3f36-da10-5430-8800-9c6490f4a8ff', 'C', '11', '11', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bf6a2683-75e1-57ea-96ce-39705f18783a', '381d3f36-da10-5430-8800-9c6490f4a8ff', 'D', '17', '17', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('869ef1be-63a7-5731-80cb-141a08c17f15', '381d3f36-da10-5430-8800-9c6490f4a8ff', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b4e5d011-c4c8-5e0d-98dc-6541fb2083a9', '381d3f36-da10-5430-8800-9c6490f4a8ff', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '381d3f36-da10-5430-8800-9c6490f4a8ff', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d3f6f845-ef63-5f36-90d7-2a820556a868', 'TNPSC_G4_2024_0077', 77, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4ec647a6-e696-5a2f-aed5-0b253c77dadf', 'd3f6f845-ef63-5f36-90d7-2a820556a868', 'en', 'Who is the author of the poem ''Iniyavai Narpathu''?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4a7d5430-cb5c-5a05-810f-1393633ac823', 'd3f6f845-ef63-5f36-90d7-2a820556a868', 'ta', '''இனியவை நாற்பது'' பாடலின் ஆசிரியர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca1a7608-e3b0-54dc-8eb5-d6b707cc3654', 'd3f6f845-ef63-5f36-90d7-2a820556a868', 'A', 'Nappasulaiyar', 'நப்பசலையார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c1b0bf2e-37ab-5ac7-8535-bac9a2f94598', 'd3f6f845-ef63-5f36-90d7-2a820556a868', 'B', 'Poothandhentanaar', 'பூதஞ்சேந்தனார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('87b4b5f4-6450-50f0-b5ab-5d91aaf5c3ce', 'd3f6f845-ef63-5f36-90d7-2a820556a868', 'C', 'Poongundranaar', 'பூங்குன்றனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('99d10fdc-aff3-5176-8829-6165f8300af5', 'd3f6f845-ef63-5f36-90d7-2a820556a868', 'D', 'Kudappulaviyanaar', 'குடப்புலவியனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('404a822e-0d26-54b2-8bf7-57fdbc99f431', 'd3f6f845-ef63-5f36-90d7-2a820556a868', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('883ce56e-43d2-598b-9fa0-5f21c02b125b', 'd3f6f845-ef63-5f36-90d7-2a820556a868', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd3f6f845-ef63-5f36-90d7-2a820556a868', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d33e7cc7-3c21-5f3d-bf0d-4e22e1ce02bc', 'TNPSC_G4_2024_0078', 78, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('eb66b89f-f446-56ff-a11f-7f5ee9732f3a', 'd33e7cc7-3c21-5f3d-bf0d-4e22e1ce02bc', 'en', '"Poovaiyum kuyilkalum polangai vandarum" - In this line, ''poovaiyum'' refers to _________.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e42a66eb-baa2-510d-912c-daf5239a55ee', 'd33e7cc7-3c21-5f3d-bf0d-4e22e1ce02bc', 'ta', '"பூவையும் குயில்களும் பொலங்கை வண்டரும்" - இவ்வாடியில் பூவையும் என்பது _________ குறிக்கும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f96150e6-8e1e-5377-81e6-3f978fd2956c', 'd33e7cc7-3c21-5f3d-bf0d-4e22e1ce02bc', 'A', 'Peacocks', 'மயில்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bd5fae80-0557-5818-b8ad-78a2000ca343', 'd33e7cc7-3c21-5f3d-bf0d-4e22e1ce02bc', 'B', 'Women', 'பெண்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3b3cb262-c99b-5fe3-b850-1066745acfd2', 'd33e7cc7-3c21-5f3d-bf0d-4e22e1ce02bc', 'C', 'Myna birds', 'நாகணவாய்ப் பறவைகள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('471611e3-1a65-5a2d-af73-366349ee6737', 'd33e7cc7-3c21-5f3d-bf0d-4e22e1ce02bc', 'D', 'Woodpecker birds', 'மரங்கொத்திப் பறவைகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fbfdb7b5-8395-5d9e-abe5-6e3d2a9d29dd', 'd33e7cc7-3c21-5f3d-bf0d-4e22e1ce02bc', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('12e58c27-6dce-5248-ad86-135e860bcde8', 'd33e7cc7-3c21-5f3d-bf0d-4e22e1ce02bc', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd33e7cc7-3c21-5f3d-bf0d-4e22e1ce02bc', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5da51c6f-60be-55aa-aa96-bb9c6b7de523', 'TNPSC_G4_2024_0079', 79, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6dc3f188-c00d-5836-ab3f-1dd9a879d946', '5da51c6f-60be-55aa-aa96-bb9c6b7de523', 'en', 'Who wrote ''Uttara Kandam''?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('19dc8e34-6701-572b-ac82-9cd4f4b77d35', '5da51c6f-60be-55aa-aa96-bb9c6b7de523', 'ta', '''உத்தர காண்டம்'' எழுதியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('08f5a682-2acb-5d33-b70d-fc2917455ac6', '5da51c6f-60be-55aa-aa96-bb9c6b7de523', 'A', 'Ottakoothar', 'ஒட்டக்கூத்தர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a8607e46-84fb-536c-ac83-ccfc1614e111', '5da51c6f-60be-55aa-aa96-bb9c6b7de523', 'B', 'Kambar', 'கம்பர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bec53400-5698-5058-8a76-7ec2adfd8293', '5da51c6f-60be-55aa-aa96-bb9c6b7de523', 'C', 'Villiputhurar', 'வில்லிபுத்தூரார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6a435d59-7571-5967-9575-595a3cb8253a', '5da51c6f-60be-55aa-aa96-bb9c6b7de523', 'D', 'Pugalenthi', 'புகழேந்தி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4301c53b-118b-5e56-b24f-c1e145362532', '5da51c6f-60be-55aa-aa96-bb9c6b7de523', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('cef55268-1a55-55a2-971e-36d30b84cae5', '5da51c6f-60be-55aa-aa96-bb9c6b7de523', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5da51c6f-60be-55aa-aa96-bb9c6b7de523', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('abe7e06c-add7-56b3-a539-33689327bc07', 'TNPSC_G4_2024_0080', 80, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8035e66b-a111-52f2-a9e7-27d6b94e081c', 'abe7e06c-add7-56b3-a539-33689327bc07', 'en', 'Who are called as "Paadai Maakkal"?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ee0a3237-3077-5928-b609-8370c459e4ec', 'abe7e06c-add7-56b3-a539-33689327bc07', 'ta', '"பாடை மாக்கள்" என அழைக்கப்படுபவர்கள் யாவர்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ced5163-00a6-5418-8eeb-47e3c84e5317', 'abe7e06c-add7-56b3-a539-33689327bc07', 'A', 'Religious philosophers', 'சமயத் தத்துவவாதிகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c99e6f0-8098-513e-b575-a5680ec40164', 'abe7e06c-add7-56b3-a539-33689327bc07', 'B', 'People speaking multiple languages', 'பல மொழி பேசும் மக்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a4537da-e8cf-54a5-ba18-8edd45f0c6cf', 'abe7e06c-add7-56b3-a539-33689327bc07', 'C', 'Soldiers', 'படை வீரர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('63c4467b-ad4c-5b4b-895b-be8992d09810', 'abe7e06c-add7-56b3-a539-33689327bc07', 'D', 'Merchants', 'வணிகர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a22c2d3-e471-5a9e-8d9f-2de678e3ef0f', 'abe7e06c-add7-56b3-a539-33689327bc07', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('45a3846a-a208-5f08-82fd-0de19c900956', 'abe7e06c-add7-56b3-a539-33689327bc07', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'abe7e06c-add7-56b3-a539-33689327bc07', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a6261af4-4ffa-5cfb-93d3-8fe95ff35c64', 'TNPSC_G4_2024_0081', 81, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4de2a6c4-d07a-544e-b69d-b418cea66a8b', 'a6261af4-4ffa-5cfb-93d3-8fe95ff35c64', 'en', 'Match the following:
(a) Manimekalai
(b) Silappathikaram
(c) Periyapuranam
(d) Thiruvilaiyadal Puranam

1. Sekkizhar
2. Seethalai Sathanar
3. Paranajothi Munivar
4. Ilango Adigal')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('be0fa8d7-f03e-55bd-94a9-6b8a1a307f9d', 'a6261af4-4ffa-5cfb-93d3-8fe95ff35c64', 'ta', 'பொருத்துக.
(a) மணிமேகலை
(b) சிலப்பதிகாரம்
(c) பெரியபுராணம்
(d) திருவிளையாடற் புராணம்

1. சேக்கிழார்
2. சீத்தலைச்சாத்தனார்
3. பரஞ்சோதி முனிவர்
4. இளங்கோவடிகள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('76ddf56e-e650-5544-a88d-84ae5b18ba97', 'a6261af4-4ffa-5cfb-93d3-8fe95ff35c64', 'A', '(a) 3 (b) 4 (c) 1 (d) 2', '(a) 3 (b) 4 (c) 1 (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('16ebe697-cd2b-5373-a5ae-b9ffccc125a3', 'a6261af4-4ffa-5cfb-93d3-8fe95ff35c64', 'B', '(a) 2 (b) 4 (c) 1 (d) 3', '(a) 2 (b) 4 (c) 1 (d) 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('96281f9e-a112-571e-ab26-90d8fdfc1662', 'a6261af4-4ffa-5cfb-93d3-8fe95ff35c64', 'C', '(a) 2 (b) 1 (c) 4 (d) 3', '(a) 2 (b) 1 (c) 4 (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5c4a7b3b-46af-54c5-97f8-f5efb598ae50', 'a6261af4-4ffa-5cfb-93d3-8fe95ff35c64', 'D', '(a) 1 (b) 2 (c) 3 (d) 4', '(a) 1 (b) 2 (c) 3 (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('42684f28-234c-56f1-8acc-43d82fe65f8a', 'a6261af4-4ffa-5cfb-93d3-8fe95ff35c64', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('05da01ee-4433-5566-92da-d87fd8bbd324', 'a6261af4-4ffa-5cfb-93d3-8fe95ff35c64', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a6261af4-4ffa-5cfb-93d3-8fe95ff35c64', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('66e5379c-13eb-5ded-a49c-19d18aae1559', 'TNPSC_G4_2024_0082', 82, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a03ec224-bfe0-5a61-bea4-a10547b20cd7', '66e5379c-13eb-5ded-a49c-19d18aae1559', 'en', 'Which epic is called ''Mudikezu Venthar Moovarkkum Uriyathu''?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ecb45d08-4812-5aae-a882-4b01b4b3097f', '66e5379c-13eb-5ded-a49c-19d18aae1559', 'ta', '''முடிிகெழு வேந்தர் மூவர்க்கும் உரியது'' - என அழைக்கப்படும் காப்பியம் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c3836de1-04c2-51c8-8f49-0539afcf0aea', '66e5379c-13eb-5ded-a49c-19d18aae1559', 'A', 'Kambaramayanam', 'கம்பராமாயணம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d356d60-f422-5e96-bd27-0d62999eeb63', '66e5379c-13eb-5ded-a49c-19d18aae1559', 'B', 'Periyapuranam', 'பெரியபுராணம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bacac55c-29c4-5b71-b4de-9b5d2998f774', '66e5379c-13eb-5ded-a49c-19d18aae1559', 'C', 'Seevaga Chinthamani', 'சீவகசிந்தாமணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0235b84e-de00-584e-9a1c-7e4c5c7a2e84', '66e5379c-13eb-5ded-a49c-19d18aae1559', 'D', 'Silappathikaram', 'சிலப்பதிகாரம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f5a6e7f4-d4d7-562f-9ee4-bd81631759e2', '66e5379c-13eb-5ded-a49c-19d18aae1559', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('678f6bdb-04cd-59a2-a401-ebb87a1efccd', '66e5379c-13eb-5ded-a49c-19d18aae1559', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '66e5379c-13eb-5ded-a49c-19d18aae1559', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b5213158-1500-55b0-a90d-3998e58225de', 'TNPSC_G4_2024_0083', 83, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9f13ab1b-48af-5dcc-8878-719379813d2b', 'b5213158-1500-55b0-a90d-3998e58225de', 'en', '"Oongu Thanpanai soozh Neepa vanathai neethu oru pothenum" in this line Neepa vanam means')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1d623301-1171-56b2-92b9-3fecae51d645', 'b5213158-1500-55b0-a90d-3998e58225de', 'ta', '"ஓங்கு தண்பனைசூழ் நீப வனத்தை நீத்து ஒரு போதேனும்" இவ்வாடியில் நீப வனம் என்பது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec50b84e-1165-5a6e-9ca0-2f02b627ac2b', 'b5213158-1500-55b0-a90d-3998e58225de', 'A', 'Kadambavanam', 'கடம்பவனம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('df8ba3aa-d4ae-5bb5-855a-0c2b4702df81', 'b5213158-1500-55b0-a90d-3998e58225de', 'B', 'Uvavanam', 'உவவனம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1131b99f-0929-5ab7-ab1a-9d494fe4937b', 'b5213158-1500-55b0-a90d-3998e58225de', 'C', 'Paalaivanam', 'பாலைவனம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('93751c5b-9a99-524e-a84b-8bf939ec6bcc', 'b5213158-1500-55b0-a90d-3998e58225de', 'D', 'Malarvanam', 'மலர்வனம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cde2814b-1e1d-5b15-b7e3-543710f7ca70', 'b5213158-1500-55b0-a90d-3998e58225de', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f0eb989c-73fb-5cca-978f-b0c70fc11ccb', 'b5213158-1500-55b0-a90d-3998e58225de', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b5213158-1500-55b0-a90d-3998e58225de', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4420ba48-a7ee-5072-adf1-dc6ec8ce3db9', 'TNPSC_G4_2024_0084', 84, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('780e33f0-2c3d-5b04-adbd-410f1d134bc5', '4420ba48-a7ee-5072-adf1-dc6ec8ce3db9', 'en', 'One of the poems sung by Bharathiyar')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('53ff6865-1893-58e0-8651-accf2a82e615', '4420ba48-a7ee-5072-adf1-dc6ec8ce3db9', 'ta', 'பாரதியார் பாடிய பாடல்களில் ஒன்று')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3811250c-822e-5b7f-bb71-17b1288793d9', '4420ba48-a7ee-5072-adf1-dc6ec8ce3db9', 'A', 'Kudumba Vilakku', 'குடும்ப விளக்கு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88ae2529-ec9a-5734-ab7e-11ba668e9714', '4420ba48-a7ee-5072-adf1-dc6ec8ce3db9', 'B', 'Marumakkal Vazhi Maanmiyam', 'மருமக்கள் வழி மான்மியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('446ff6ba-8d09-5504-a04e-cf87695f7bee', '4420ba48-a7ee-5072-adf1-dc6ec8ce3db9', 'C', 'Kuyil Paattu', 'குயில் பாட்டு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f6df805e-5952-5b8b-bbcb-34d56f80840c', '4420ba48-a7ee-5072-adf1-dc6ec8ce3db9', 'D', 'Seerapuraanam', 'சீறாப்புராணம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0b4768a6-27bf-532d-803b-2fce618b2d20', '4420ba48-a7ee-5072-adf1-dc6ec8ce3db9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('42746fc2-eefd-5908-b93c-db734028086b', '4420ba48-a7ee-5072-adf1-dc6ec8ce3db9', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4420ba48-a7ee-5072-adf1-dc6ec8ce3db9', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c9621a4d-0fa1-5458-9222-ed0388d04cb8', 'TNPSC_G4_2024_0085', 85, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b6f922a3-0a84-5eac-afff-eb4411820a93', 'c9621a4d-0fa1-5458-9222-ed0388d04cb8', 'en', 'Who is the author of the Iratturamozhithal poem beginning with ''Vaalenge? Neendhu ezhundha vallugi renge? Naalu ...''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7a4c0a67-3a16-532a-a5a4-3b21acc25c5c', 'c9621a4d-0fa1-5458-9222-ed0388d04cb8', 'ta', '''வாலெங்கே? நீண்டுஎழுந்த வல்லுகி ரெங்கே? நாலு
.................................................................
எனத் தொடங்கும் இரட்டுறமொழிதல் பாடலின் ஆசிரியர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5bc48acf-759d-59c4-8b2d-f849eb4a536f', 'c9621a4d-0fa1-5458-9222-ed0388d04cb8', 'A', 'Sokkanatha Palapattadaithar', 'சொக்கநாதர் பலபட்டடைத்தார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('18127380-17f0-58c5-8ce3-49807e9b8384', 'c9621a4d-0fa1-5458-9222-ed0388d04cb8', 'B', 'Azhagiya Sokkanathar', 'அழகிய சொக்கநாதர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6441f65a-00c5-56c0-a230-89b6f4995b71', 'c9621a4d-0fa1-5458-9222-ed0388d04cb8', 'C', 'Kavi Kaalamegam', 'கவி காளமேகம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5b040679-b538-521d-aec0-d6dccc261c56', 'c9621a4d-0fa1-5458-9222-ed0388d04cb8', 'D', 'Kumaresar', 'குமரேசர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('12482cff-7d7f-50c7-b98a-a068e98eff5a', 'c9621a4d-0fa1-5458-9222-ed0388d04cb8', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('caeb0217-7ecc-5a07-a57f-cfdf17eb37a0', 'c9621a4d-0fa1-5458-9222-ed0388d04cb8', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c9621a4d-0fa1-5458-9222-ed0388d04cb8', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('42c77dd1-0ad4-5a8c-90d8-b24ac766bb4b', 'TNPSC_G4_2024_0086', 86, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3032e003-7a60-5742-b02d-54d4e8b0ac25', '42c77dd1-0ad4-5a8c-90d8-b24ac766bb4b', 'en', 'Find the correct statements regarding Manonmaniyam.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a9aac07d-4bc8-5ed7-a8bd-987fa7c15c8f', '42c77dd1-0ad4-5a8c-90d8-b24ac766bb4b', 'ta', 'சரியானதைக் கண்டறிக.
(I) மனோன்மணியத்தின் கிளைக்கதை சிவகாமியின் சபதம்.
(II) நூலின் தொடக்கத்தில் கடவுள் வாழ்த்துடன் தமிழ்த்தாய் வாழ்த்தும் இடம் பெற்றுள்ளது.
(III) எளிய நடையில் வெண்பாவால் அமைந்தது.
(IV) மனோன்மணியம் தமிழின் முதல் பா வடிவ நாடக நூல்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d63bf6e-443c-56d0-83a7-9977e14d6aae', '42c77dd1-0ad4-5a8c-90d8-b24ac766bb4b', 'A', '(I) and (II)', '(I) மற்றும் (II)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f72a1c43-475a-5dc5-9051-4bf2d81d6854', '42c77dd1-0ad4-5a8c-90d8-b24ac766bb4b', 'B', '(I), (II) and (III)', '(I), (II) மற்றும் (III)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3927617e-91ed-5ab9-91bb-62bd97fba204', '42c77dd1-0ad4-5a8c-90d8-b24ac766bb4b', 'C', '(I), (II), (IV) are correct', '(I), (II), (IV) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88ad0c7c-5ebd-577a-9786-a4bd80bf3de2', '42c77dd1-0ad4-5a8c-90d8-b24ac766bb4b', 'D', 'All are correct', 'அனைத்தும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('066fb653-0bbb-5aba-ad04-d8df418e0939', '42c77dd1-0ad4-5a8c-90d8-b24ac766bb4b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2e936f85-c653-5d64-b772-abc274f42c1a', '42c77dd1-0ad4-5a8c-90d8-b24ac766bb4b', 'ALL', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '42c77dd1-0ad4-5a8c-90d8-b24ac766bb4b', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c4b8e2ed-e3ac-5d42-8165-7e281bd36da6', 'TNPSC_G4_2024_0087', 87, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('93eb9199-771b-58ec-a169-79ddc5df1051', 'c4b8e2ed-e3ac-5d42-8165-7e281bd36da6', 'en', 'The author of the book ''Thiruvirutham''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b1c58b9c-eac8-57d0-a2f1-868a071f71ee', 'c4b8e2ed-e3ac-5d42-8165-7e281bd36da6', 'ta', '''திருவிருத்தம்'' என்ற நூலின் ஆசிரியர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('63eaf158-c1f9-5626-826c-454262b06b33', 'c4b8e2ed-e3ac-5d42-8165-7e281bd36da6', 'A', 'Nammazhwar', 'நம்மாழ்வார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('59746edb-d8d6-5617-9604-7db9cf65cb3e', 'c4b8e2ed-e3ac-5d42-8165-7e281bd36da6', 'B', 'Thiruppanazhwar', 'திருப்பாணாழ்வார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1bcf7108-b9f0-5527-9541-a29ae75f8610', 'c4b8e2ed-e3ac-5d42-8165-7e281bd36da6', 'C', 'Madhurakaviyazhwar', 'மதுரகவியாழ்வார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('176815c6-3e36-5de2-b094-e83eeb7ddb7d', 'c4b8e2ed-e3ac-5d42-8165-7e281bd36da6', 'D', 'Peyazhwar', 'பேயாழ்வார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a04210e7-ddce-5202-90bf-a18cd8a8f760', 'c4b8e2ed-e3ac-5d42-8165-7e281bd36da6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c2d45ef9-f374-5daa-ac2c-398eb2fbf843', 'c4b8e2ed-e3ac-5d42-8165-7e281bd36da6', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c4b8e2ed-e3ac-5d42-8165-7e281bd36da6', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c115b064-f823-59ee-9161-9995e0373d24', 'TNPSC_G4_2024_0088', 88, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f128c2b8-759a-5646-8b95-f8ade0f943b5', 'c115b064-f823-59ee-9161-9995e0373d24', 'en', 'Who sang the ''Thirukkedara pathigam''?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d0ba975f-aed4-54b4-8904-635c38254e86', 'c115b064-f823-59ee-9161-9995e0373d24', 'ta', '''திருக்கேதாரப்'' பதிகத்தைப் பாடியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('632170eb-e1b4-5111-ad6b-564674daa26e', 'c115b064-f823-59ee-9161-9995e0373d24', 'A', 'Appar', 'அப்பர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('16a03082-cefe-5bf9-a8d3-3aa28291af0e', 'c115b064-f823-59ee-9161-9995e0373d24', 'B', 'Sambanthar', 'சம்பந்தர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c4dd344-0267-50f6-8eab-cfde9aa9fff4', 'c115b064-f823-59ee-9161-9995e0373d24', 'C', 'Sundarar', 'சுந்தரர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9b2dbf5d-2d34-576e-b794-bd2c75c12378', 'c115b064-f823-59ee-9161-9995e0373d24', 'D', 'Manickavasagar', 'மாணிக்கவாசகர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2a66f586-e81d-581a-b672-c384761af6b7', 'c115b064-f823-59ee-9161-9995e0373d24', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('022992f8-ec66-5bd6-ae0b-ffbdcddff54b', 'c115b064-f823-59ee-9161-9995e0373d24', 'B/C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c115b064-f823-59ee-9161-9995e0373d24', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7e063f1e-86ce-5b5d-8cc8-821ea296444c', 'TNPSC_G4_2024_0089', 89, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e8d7fb71-2c49-5be3-9b93-f788edd62b94', '7e063f1e-86ce-5b5d-8cc8-821ea296444c', 'en', 'The song chanted in Vishnu temples and houses in the month of Margazhi')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4c3d5dc3-4bf3-5f15-945d-f3092e3090cb', '7e063f1e-86ce-5b5d-8cc8-821ea296444c', 'ta', 'மார்கழித் திங்களில் திருமால் கோயில்களிலும் வீடுகளிலும் ஓதப்படும் பாடல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b420a4a4-3ab9-5e6f-9a9c-70079b7ad9fc', '7e063f1e-86ce-5b5d-8cc8-821ea296444c', 'A', 'Thiruppavai', 'திருப்பாவை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('52e038ee-6a71-50db-bc20-5060e5073452', '7e063f1e-86ce-5b5d-8cc8-821ea296444c', 'B', 'Thiruvaimozhi', 'திருவாய்மொழி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('583bee30-3b15-546d-b6c4-801a03686f55', '7e063f1e-86ce-5b5d-8cc8-821ea296444c', 'C', 'Nachiyar Thirumozhi', 'நாச்சியார் திருமமொழி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1a069872-8758-57f5-b0d7-0af55a8d43dd', '7e063f1e-86ce-5b5d-8cc8-821ea296444c', 'D', 'Thevaram', 'தேவாரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3d089a61-5409-5e07-8005-3e8e1e7e398f', '7e063f1e-86ce-5b5d-8cc8-821ea296444c', 'E', 'Answer not known.', 'விடை தெரியவில்லை.', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('803783f5-8ea3-5eae-9280-695f79855dc2', '7e063f1e-86ce-5b5d-8cc8-821ea296444c', 'A', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7e063f1e-86ce-5b5d-8cc8-821ea296444c', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9fc957e4-1437-5fd2-8b13-840ac4b79ca6', 'TNPSC_G4_2024_0090', 90, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9329880d-07cb-54a0-82cb-9dbfcf3bc801', '9fc957e4-1437-5fd2-8b13-840ac4b79ca6', 'en', 'Who is entitled with the special name ''Tamil Perungkavalar''?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0ed2064e-8692-5423-a6d5-938e57d99eed', '9fc957e4-1437-5fd2-8b13-840ac4b79ca6', 'ta', '''தமிழ்ப் பெருங்காவலர்'' என்ற சிறப்புப் பெயருக்குரியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a75ffca6-f00e-592a-a6a9-33573976c189', '9fc957e4-1437-5fd2-8b13-840ac4b79ca6', 'A', 'Maraimalai Adigal', 'மறைமலையடிகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('13e01a4c-3cea-5a51-80b0-3026807f93c2', '9fc957e4-1437-5fd2-8b13-840ac4b79ca6', 'B', 'Prof. Thaninayagam', 'பேரா. தனிநாயகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ff581e5b-4bbc-52a2-9efb-f6eee3566f83', '9fc957e4-1437-5fd2-8b13-840ac4b79ca6', 'C', 'Devaneya Pavanar', 'தேவநேயப்பாவாணர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2d75bcd0-c2ea-5616-841d-ff5bf8d2a82a', '9fc957e4-1437-5fd2-8b13-840ac4b79ca6', 'D', 'U. V. Swaminathar', 'உ.வே. சாமிநாதர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d4cba10-46cc-5ea4-a0af-987cbe98e9d0', '9fc957e4-1437-5fd2-8b13-840ac4b79ca6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('909ab4ac-5b6b-5161-8f9b-2f4bd3da7a50', '9fc957e4-1437-5fd2-8b13-840ac4b79ca6', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9fc957e4-1437-5fd2-8b13-840ac4b79ca6', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5a7aa2d9-ceb5-5bd5-85ab-fe01761bf00c', 'TNPSC_G4_2024_0091', 91, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0fb84e03-703a-56c8-8964-7f3d3a9b3021', '5a7aa2d9-ceb5-5bd5-85ab-fe01761bf00c', 'en', 'Who stated, ''I started learning Tamil because I wanted to read the original Thirukkural directly''?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0717c7ec-0c99-5732-adcb-41b960b1b496', '5a7aa2d9-ceb5-5bd5-85ab-fe01761bf00c', 'ta', '''திருக்குறள் மூலத்தை நேரடியாகப் படிக்க விரும்பியே தமிழ் பயிலத் தொடங்கினேன்'' என்று கூறியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('691e95e8-5ef1-50c4-8fd3-c2f1064db849', '5a7aa2d9-ceb5-5bd5-85ab-fe01761bf00c', 'A', 'Annal Ambedkar', 'அண்ணல் அம்பேத்கர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1acabf33-7f6a-5430-9beb-de75e7418bdf', '5a7aa2d9-ceb5-5bd5-85ab-fe01761bf00c', 'B', 'Dr. Emeneau', 'முனைவர். எமினோ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5cb2277d-2c5f-56f0-aae6-78c3556c747a', '5a7aa2d9-ceb5-5bd5-85ab-fe01761bf00c', 'C', 'Gandhi', 'காந்தியடிகள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('18fdafb6-2c90-5224-85c8-0e41ffc00fec', '5a7aa2d9-ceb5-5bd5-85ab-fe01761bf00c', 'D', 'G.U. Pope', 'ஜி.யு. போப்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('37382660-a70d-5853-b3aa-d14ab1152590', '5a7aa2d9-ceb5-5bd5-85ab-fe01761bf00c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('07616143-4029-5279-89fa-2b7c33c36d00', '5a7aa2d9-ceb5-5bd5-85ab-fe01761bf00c', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5a7aa2d9-ceb5-5bd5-85ab-fe01761bf00c', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('dfb0918e-a0dd-549e-b604-ef33abd9bc14', 'TNPSC_G4_2024_0092', 92, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('51a6574c-5d58-55fa-8c5a-e895a8f830eb', 'dfb0918e-a0dd-549e-b604-ef33abd9bc14', 'en', 'The first poet to receive the Tamil Nadu Government''s Pavendar Memorial Award.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b5d9dc9f-a9d6-5e47-9ead-07df23d2e08a', 'dfb0918e-a0dd-549e-b604-ef33abd9bc14', 'ta', 'தமிழக அரசின் பாவேந்தர் நினைவுப்பரிசினைப் பெற்ற முதற்பாவலர்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('67662ec1-750e-5ae4-9c79-20253c2a23bc', 'dfb0918e-a0dd-549e-b604-ef33abd9bc14', 'A', 'Vanidasan', 'வாணிதாசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('629cc860-e6e1-5e7c-99fb-29be7a565a1e', 'dfb0918e-a0dd-549e-b604-ef33abd9bc14', 'B', 'Uvamai Kavingar Suratha', 'உவமைக் கவிஞர் சுரதா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e46ee65d-61c3-500f-926f-b2845f2a1c3e', 'dfb0918e-a0dd-549e-b604-ef33abd9bc14', 'C', 'Mu. Metha', 'மு. மேத்தா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e415a75b-1a0d-5d98-a4a4-00ce2a282d55', 'dfb0918e-a0dd-549e-b604-ef33abd9bc14', 'D', 'Erode Thamizhanban', 'ஈரோடு தமிழன்பன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1eeea2ed-9976-512f-a02b-7845f344a2b6', 'dfb0918e-a0dd-549e-b604-ef33abd9bc14', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7033336c-9aa2-53bf-bafe-d2d9e49ade74', 'dfb0918e-a0dd-549e-b604-ef33abd9bc14', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'dfb0918e-a0dd-549e-b604-ef33abd9bc14', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ac6b6003-7e64-55f9-82f2-073d756b63e5', 'TNPSC_G4_2024_0093', 93, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cf0307dd-78cd-56a9-aa6c-247eb0d28b1a', 'ac6b6003-7e64-55f9-82f2-073d756b63e5', 'en', 'Who is praised as the ''Rationalist Poet'' (Pakutharivu Kavingar)?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7cdb14ee-a368-5212-a876-c2192d287dbb', 'ac6b6003-7e64-55f9-82f2-073d756b63e5', 'ta', '''பகுத்தறிவுக் கவிஞர்'' என்று புகழப்படுபவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a2aec3a3-d695-5913-bbc1-1f0f6e1f93e0', 'ac6b6003-7e64-55f9-82f2-073d756b63e5', 'A', 'Kaviyarasar Kannadasan', 'கவியரசர் கண்ணதாசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('48b737de-c337-52e3-b431-796b9d9e2ef0', 'ac6b6003-7e64-55f9-82f2-073d756b63e5', 'B', 'Udumalai Narayanana Kavi', 'உடுமலை நாராயணண் கவி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('10ba2cbc-161f-5dce-8059-5ce5fad9c0cd', 'ac6b6003-7e64-55f9-82f2-073d756b63e5', 'C', 'Kavichakravarthi Kamban', 'கவிச்சக்கரவர்த்தி கம்பன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af59b825-7587-560c-bfef-07fb6d8f8e87', 'ac6b6003-7e64-55f9-82f2-073d756b63e5', 'D', 'Kaviventhar Mu. Metha', 'கவிவேந்தர் மு. மேத்தா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3a7809cf-d226-5a7e-95cc-429373d139fb', 'ac6b6003-7e64-55f9-82f2-073d756b63e5', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2c2caed6-52d3-5204-a7d7-17bf9b9b1844', 'ac6b6003-7e64-55f9-82f2-073d756b63e5', 'ALL', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ac6b6003-7e64-55f9-82f2-073d756b63e5', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('48469370-f223-51d2-be50-2dd6575a2f7d', 'TNPSC_G4_2024_0094', 94, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('44c1d38f-b937-548d-9bba-d51c224a3f98', '48469370-f223-51d2-be50-2dd6575a2f7d', 'en', 'Who sang the Tamil Thai Vazhthu song starting with "Vazhvinil Semmaiyai Seypaval Neeye"?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2c9a02a4-9b1a-5187-a9e4-6cbbd4e96539', '48469370-f223-51d2-be50-2dd6575a2f7d', 'ta', '"வாழ்வினில் செம்மையைச் செய்பவள் நீயே" எனும் தமிழ்த்தாய் வாழ்த்துப்பாடலைப் பாடியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cd6518f2-cdc6-5625-a2cd-9821130b6f2d', '48469370-f223-51d2-be50-2dd6575a2f7d', 'A', 'Mahakavi Bharathiyar', 'மகாகவி பாரதியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('07521c7e-27c4-5394-96f0-9688c596d984', '48469370-f223-51d2-be50-2dd6575a2f7d', 'B', 'Kavingar Vanidasan', 'கவிஞர் வாணிதாசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9dea3804-425b-51e2-bfb1-e1c4e6338bd7', '48469370-f223-51d2-be50-2dd6575a2f7d', 'C', 'Pavendar Bharathidasan', 'பாவேந்தர் பாரதிதாசன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2af3965c-432b-5572-9ba1-bf2f7a73d126', '48469370-f223-51d2-be50-2dd6575a2f7d', 'D', 'Namakkal Kavingar Ve. Ramalingam', 'நாமக்கல் கவிஞர் வெ. இராமலிங்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4246fef9-5f79-515c-a319-97f9d07aea8f', '48469370-f223-51d2-be50-2dd6575a2f7d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ca574fc3-3a9e-5fed-be4b-665e71fc551e', '48469370-f223-51d2-be50-2dd6575a2f7d', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '48469370-f223-51d2-be50-2dd6575a2f7d', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c3f0cba8-1ad6-51e7-b0d4-a2a5df8301cb', 'TNPSC_G4_2024_0095', 95, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7f9d1262-492c-5aa3-b25e-4adea64bcc2a', 'c3f0cba8-1ad6-51e7-b0d4-a2a5df8301cb', 'en', 'The majestic statues of the Nayak king and his queen at Srirangam are located in/at...')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dba503fb-a635-5c88-9da8-a2104ec4bac3', 'c3f0cba8-1ad6-51e7-b0d4-a2a5df8301cb', 'ta', 'திருவரங்கத்தில் நாயக்க மன்னர் மற்றும் அவரது பட்டத்தரசியின் உருவங்கள் கம்பீரமாக காட்சியளிப்பது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bb19d5f7-595a-54b9-9272-2b0748cc3237', 'c3f0cba8-1ad6-51e7-b0d4-a2a5df8301cb', 'A', 'At a height of 40 feet', 'நாற்பது அடி உயரத்தில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ef695ca4-1f45-5172-bc96-7dea26b30710', 'c3f0cba8-1ad6-51e7-b0d4-a2a5df8301cb', 'B', 'At a height of 60 feet', 'அறுபது அடி உயரத்தில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88f6e51f-666a-51c7-9a9e-0f461550e227', 'c3f0cba8-1ad6-51e7-b0d4-a2a5df8301cb', 'C', 'At a height of 6 feet', 'ஆறு அடி உயரத்தில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('98fb11b9-1406-51de-bf73-fbf03d8b876e', 'c3f0cba8-1ad6-51e7-b0d4-a2a5df8301cb', 'D', 'At a height of 4 feet', 'நான்கு அடி உயரத்தில்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d6b6fba-e9c9-557f-8279-254f650a992a', 'c3f0cba8-1ad6-51e7-b0d4-a2a5df8301cb', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('699b15d2-d089-56a9-a84a-ed40140e3a93', 'c3f0cba8-1ad6-51e7-b0d4-a2a5df8301cb', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c3f0cba8-1ad6-51e7-b0d4-a2a5df8301cb', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('80b436ac-718b-5a80-ad5f-df425343ee17', 'TNPSC_G4_2024_0096', 96, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c5026dec-5a40-5562-966e-f464c606e925', '80b436ac-718b-5a80-ad5f-df425343ee17', 'en', 'Match the following correctly.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5156c3fe-cded-5058-bf22-d9becf04eb15', '80b436ac-718b-5a80-ad5f-df425343ee17', 'ta', 'சரியானவற்றைப் பொருத்துக.
(a) அக்ஷராப்பியாசம்
(b) வித்தியாப்பியாசம்
(c) வித்தியாரம்பம்
(d) சீதாள பத்திரம்
1. தாழை மடல்
2. கல்விப் பயிற்சி
3. எழுத்துப் பயிற்சி
4. கல்வித் தொடக்கம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('85367000-aa31-5945-bce7-a5b700e873b5', '80b436ac-718b-5a80-ad5f-df425343ee17', 'A', '(a) 2, (b) 3, (c) 1, (d) 4', '(a) 2, (b) 3, (c) 1, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('54dbe0bf-c5f1-5a1d-a27a-b8de0c1d9872', '80b436ac-718b-5a80-ad5f-df425343ee17', 'B', '(a) 1, (b) 3, (c) 4, (d) 2', '(a) 1, (b) 3, (c) 4, (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('345e90fe-8173-5e77-8cc8-323bc210d164', '80b436ac-718b-5a80-ad5f-df425343ee17', 'C', '(a) 4, (b) 1, (c) 3, (d) 2', '(a) 4, (b) 1, (c) 3, (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b96d97f6-a967-5bf4-a72a-613746f35165', '80b436ac-718b-5a80-ad5f-df425343ee17', 'D', '(a) 3, (b) 2, (c) 4, (d) 1', '(a) 3, (b) 2, (c) 4, (d) 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a1a60525-703b-5e83-a3c1-39eae9309529', '80b436ac-718b-5a80-ad5f-df425343ee17', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('27dab8a5-71f9-5c6f-ad12-082b50a0724f', '80b436ac-718b-5a80-ad5f-df425343ee17', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '80b436ac-718b-5a80-ad5f-df425343ee17', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fdb0deb1-0d11-56be-a99a-c4bc894959fe', 'TNPSC_G4_2024_0097', 97, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f04ddcba-c180-5354-ae38-3864890e0d02', 'fdb0deb1-0d11-56be-a99a-c4bc894959fe', 'en', '"I have poverty; I have a wife and children; along with them I also have self-respect" - Which Tamil scholar stated this?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d7075679-7757-52a0-b794-fd0f1e3cae39', 'fdb0deb1-0d11-56be-a99a-c4bc894959fe', 'ta', '"எனக்கு வறுமையும் உண்டு; மனைவி மக்களும் உண்டு; அவற்றோடு மானமும் உண்டு" - என்று கூறிய தமிழறிஞர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d3a69a92-d0b9-5ce9-a371-2c82c236cc06', 'fdb0deb1-0d11-56be-a99a-c4bc894959fe', 'A', 'Maraimalai Adigal', 'மறைமலையடிகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9dc875fb-2efd-5da1-95df-16318053b215', 'fdb0deb1-0d11-56be-a99a-c4bc894959fe', 'B', 'Devaneya Pavanar', 'தேவநேயப்பாவாணர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8e8f6c52-c855-5a77-bf2a-9ac6bedd7f0e', 'fdb0deb1-0d11-56be-a99a-c4bc894959fe', 'C', 'M.P. Sivagnanam', 'ம.பொ. சிவஞானம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bbb5182e-08d0-5d82-9de8-b968611b78f8', 'fdb0deb1-0d11-56be-a99a-c4bc894959fe', 'D', 'Parithimar Kalaignar', 'பரிதிமாற்கலைஞர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fc600940-dcd8-5461-b8d6-aab462d560d2', 'fdb0deb1-0d11-56be-a99a-c4bc894959fe', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8899d1e0-a67e-5eef-b536-c281822df606', 'fdb0deb1-0d11-56be-a99a-c4bc894959fe', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fdb0deb1-0d11-56be-a99a-c4bc894959fe', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('97406f8b-b4a2-5665-97ea-f1794a6c2b78', 'TNPSC_G4_2024_0098', 98, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('43468804-d50e-5203-8bce-d8016b0862fc', '97406f8b-b4a2-5665-97ea-f1794a6c2b78', 'en', 'The form through which a creator expresses their thoughts with emotions')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('11e9edd5-66b9-5601-a967-253f63954bec', '97406f8b-b4a2-5665-97ea-f1794a6c2b78', 'ta', 'படைப்பாளன் தன் கருத்துக்களை உணர்ச்சிகளோடு வெளிப்படுத்தும் வடிவம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6e11c071-631a-597c-8d2a-55d1fdee9f0c', '97406f8b-b4a2-5665-97ea-f1794a6c2b78', 'A', 'Drama', 'நாடகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ccd225f7-af81-586f-8df8-d4456a0c9acc', '97406f8b-b4a2-5665-97ea-f1794a6c2b78', 'B', 'Story', 'கதை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22f35581-2c3b-5bc7-9468-6e04004065a0', '97406f8b-b4a2-5665-97ea-f1794a6c2b78', 'C', 'Poem', 'கவிதை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7f62120a-178d-55d0-832b-8accbac9d1b1', '97406f8b-b4a2-5665-97ea-f1794a6c2b78', 'D', 'Essay', 'கட்டுரை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bcb5967d-f528-524d-82a7-36512a90a6b3', '97406f8b-b4a2-5665-97ea-f1794a6c2b78', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0de713a5-a61c-5174-88d9-009b0134a1e0', '97406f8b-b4a2-5665-97ea-f1794a6c2b78', 'C', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '97406f8b-b4a2-5665-97ea-f1794a6c2b78', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('dc6c2bd9-c5d3-5c7e-a7ae-30499f3a9afe', 'TNPSC_G4_2024_0099', 99, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0364d1e1-7543-57db-a6d8-28852649a81e', 'dc6c2bd9-c5d3-5c7e-a7ae-30499f3a9afe', 'en', 'Choose and write: ''Makkal Kavignar'' is called _________, ''Pakutharivu Kavirayar'' is called _________ respectively,')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ec5af447-9c6a-5b10-9d15-8d9d9bbad4bb', 'dc6c2bd9-c5d3-5c7e-a7ae-30499f3a9afe', 'ta', 'தேர்ந்தெடுத்து எழுதுக.
''மக்கள் கவிஞர்'' என்றழைக்கப்படுவர் _________,
''பகுத்தறிவுக் கவிராயர்'' என்றழைக்கப்படுவர் ____________ முறையே,')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c3ea1ba4-b75c-5ca8-bf6f-810f71051d92', 'dc6c2bd9-c5d3-5c7e-a7ae-30499f3a9afe', 'A', 'Vani Dhasan - Perunchithiranar', 'வாணிதாசன் - பெருஞ்சித்திரனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('120eb3cc-6384-5caf-ab59-93fe14a46d1e', 'dc6c2bd9-c5d3-5c7e-a7ae-30499f3a9afe', 'B', 'Bharathiyar - Kannadhasan', 'பாரதியார் - கண்ணதாசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0072ba31-b02c-5bc8-a5ee-431f26c27f0c', 'dc6c2bd9-c5d3-5c7e-a7ae-30499f3a9afe', 'C', 'N. Pichamurthy - Mu. Metha', 'ந. பிச்சமூர்த்தி - மு. மேத்தா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('58ba4392-8ce6-50f6-9568-345fd505f4d4', 'dc6c2bd9-c5d3-5c7e-a7ae-30499f3a9afe', 'D', 'Pattukottai Kalyanasundaram - Udumalai Narayana Kavi', 'பட்டுக்கோட்டை கல்யாணசுந்தரம் - உடுமலை நாராயண கவி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('700bdb27-f9ba-5fa2-852c-146121815d0f', 'dc6c2bd9-c5d3-5c7e-a7ae-30499f3a9afe', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b1cbbef0-2765-559d-bae3-714586b9bc22', 'dc6c2bd9-c5d3-5c7e-a7ae-30499f3a9afe', 'D', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'dc6c2bd9-c5d3-5c7e-a7ae-30499f3a9afe', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2ab28161-3ff3-593f-86d9-4458e17b9229', 'TNPSC_G4_2024_0100', 100, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6f8eec5d-4d96-5aa7-a398-d7beea39b2d5', '2ab28161-3ff3-593f-86d9-4458e17b9229', 'en', 'Choose the incorrect statement.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cde21022-0f52-5391-9aab-a38289323cc8', '2ab28161-3ff3-593f-86d9-4458e17b9229', 'ta', 'தவறான தொடரைத் தேர்ந்தெடுக்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('da5391af-29d2-5120-8a11-08d6440eb6ab', '2ab28161-3ff3-593f-86d9-4458e17b9229', 'A', 'Thanjavur Saraswathi Mahal Library is the oldest library in Asia', 'ஆசியாவிலேயே மிகப்பழமையான நூலகம் தஞ்சை சரசுவதி மகால் நூலகமாகும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd01e6eb-bfe8-5600-bf99-40080823542a', '2ab28161-3ff3-593f-86d9-4458e17b9229', 'B', 'India''s first public library is the Mumbai Central Library', 'இந்தியாவின் முதல் பொது நூலகம் மும்பை நடுவண் நூலகமாகும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4aa7df77-b90a-59ae-9c4c-43df0ee77c8e', '2ab28161-3ff3-593f-86d9-4458e17b9229', 'C', 'Connemara Library is the library with the most Tamil books globally', 'உலகளவில் தமிழ் நூல்கள் அதிகம் உள்ள நூலகம் கன்னிமாரா நூலகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('30eb3851-91f0-5b91-8231-2f0cae6c36d2', '2ab28161-3ff3-593f-86d9-4458e17b9229', 'D', 'The National Library of Kolkata is India''s largest library', 'கொல்கத்தாவின் தேசிய நூலகமே இந்தியாவின் பெரிய நூலகமாகும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d43f1a19-1468-5c6d-9f72-cf64a93e743d', '2ab28161-3ff3-593f-86d9-4458e17b9229', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8748c1ed-0684-531d-8ae4-8b393f1ebe86', '2ab28161-3ff3-593f-86d9-4458e17b9229', 'B', '', '', 'Standard 10 General Tamil, General Tamil (SSLC Standard), Topic: Tamil Language & Literature', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2ab28161-3ff3-593f-86d9-4458e17b9229', id, true, 1.0
FROM topics WHERE title_en = 'Tamil Language & Literature' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5db315b9-3c6b-5ca5-8d06-921928aaea59', 'TNPSC_G4_2024_0101', 101, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('31e6e09e-7a56-5077-ab76-67c6c32f410a', '5db315b9-3c6b-5ca5-8d06-921928aaea59', 'en', 'The acids present in Grape and Tomato are ___________,')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('17e30624-34a1-5c78-96d1-99a2d7814917', '5db315b9-3c6b-5ca5-8d06-921928aaea59', 'ta', 'திராட்சை மற்றும் தக்காளியில் உள்ள அமிலங்கள் ___________ ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('47aeeee4-c3b9-5e44-90c3-c5777f36cd9f', '5db315b9-3c6b-5ca5-8d06-921928aaea59', 'A', 'Malic acid, Citric acid', 'மாலிக் அமிலம், சிட்ரிக் அமிலம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('50834a37-c801-5f0d-bb02-472c77e0f756', '5db315b9-3c6b-5ca5-8d06-921928aaea59', 'B', 'Acetic acid, Lactic acid', 'அசிட்டிக் அமிலம், லாக்டிக் அமிலம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d8b1468e-4ab9-5c09-af79-c571b0d05041', '5db315b9-3c6b-5ca5-8d06-921928aaea59', 'C', 'Tartaric acid, Oxalic acid', 'டார்டாரிக் அமிலம், ஆக்ஸாலிக் அமிலம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3211c5c6-264a-5205-85e7-5e16a6f72cad', '5db315b9-3c6b-5ca5-8d06-921928aaea59', 'D', 'Ascorbic acid, Tannic acid', 'அஸ்கார்பிக் அமிலம், டானிக் அமிலம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('90cceca8-1593-5494-8f07-a9f2f750dacc', '5db315b9-3c6b-5ca5-8d06-921928aaea59', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0c0203a0-34c8-5418-afcc-d281594b972e', '5db315b9-3c6b-5ca5-8d06-921928aaea59', 'C', '', '', 'Standard 10 Science, Acids, Bases and Salts, Topic: Organic Acids in Food (Tartaric & Oxalic Acid)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5db315b9-3c6b-5ca5-8d06-921928aaea59', id, true, 1.0
FROM topics WHERE title_en = 'Organic Acids in Food (Tartaric & Oxalic Acid)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('719d9bb8-7e7c-55b7-b33e-33f8468d41e6', 'TNPSC_G4_2024_0102', 102, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('48425dcf-0177-5150-869a-8ff722558ef5', '719d9bb8-7e7c-55b7-b33e-33f8468d41e6', 'en', 'Match the following:
(a) Cerebral cortex
(b) Hypothalamus
(c) Cerebellum
(d) Pons

1. Temperature control
2. Sensory perception
3. Role in sleep-awake cycle
4. Maintenance of posture and balance')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('90bb96b5-79f8-5444-b41a-c24a3d6c026d', '719d9bb8-7e7c-55b7-b33e-33f8468d41e6', 'ta', 'கீழ்க்காண்பவற்றை பொருத்துக:
(a) பெருமூளையடி புறணி
(b) ஹைப்போதலாமஸ்
(c) சிறுமூளை
(d) பான்ஸ்

1. உடல் வெப்பநிலையைக் கட்டுப்படுத்துதல்
2. உணர்வுகளைப் பெறுதல்
3. உறக்க-விழிப்பு சுழற்சி
4. உடல் சமநிலை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('85862af2-0a2c-5de9-9add-fabca31d7c2d', '719d9bb8-7e7c-55b7-b33e-33f8468d41e6', 'A', '(a) 1 (b) 3 (c) 2 (d) 4', '(a) 1 (b) 3 (c) 2 (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('873f4f86-68f0-50ee-a08d-ad78aee11eb5', '719d9bb8-7e7c-55b7-b33e-33f8468d41e6', 'B', '(a) 2 (b) 3 (c) 4 (d) 1', '(a) 2 (b) 3 (c) 4 (d) 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a0c4a9e5-0837-5a63-9c44-5bd9c681683d', '719d9bb8-7e7c-55b7-b33e-33f8468d41e6', 'C', '(a) 2 (b) 1 (c) 3 (d) 4', '(a) 2 (b) 1 (c) 3 (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c6752739-ac4f-5f60-b4be-2d17faa50875', '719d9bb8-7e7c-55b7-b33e-33f8468d41e6', 'D', '(a) 2 (b) 1 (c) 4 (d) 3', '(a) 2 (b) 1 (c) 4 (d) 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2733eb99-c143-5a2e-9b34-b346f8fb31b6', '719d9bb8-7e7c-55b7-b33e-33f8468d41e6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('192162b0-0291-5335-9ffa-79c838c5c123', '719d9bb8-7e7c-55b7-b33e-33f8468d41e6', 'D', '', '', 'Standard 10 Science, Nervous System, Topic: Human Brain Anatomy & Functions', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '719d9bb8-7e7c-55b7-b33e-33f8468d41e6', id, true, 1.0
FROM topics WHERE title_en = 'Human Brain Anatomy & Functions' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fcb5913e-9b58-5da1-a172-d6f64a8716aa', 'TNPSC_G4_2024_0103', 103, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5d3e70f2-4028-5826-80e2-c2d67034aeff', 'fcb5913e-9b58-5da1-a172-d6f64a8716aa', 'en', '103. Match the following :

(a) Ganymede
(b) Titan
(c) Neptune
(d) Triton

1. Moves in opposite direction to the direction of the spin of its planet
2. Greenish star like appearance
3. Moon with clouds in our solar system
4. Largest moon of our solar system')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('77e835b9-8156-5074-bfec-466d2f3e1f7e', 'fcb5913e-9b58-5da1-a172-d6f64a8716aa', 'ta', '103. கீழ்க்காண்பனவற்றை பொருத்துக :

(a) கொனிமீட்
(b) டைட்டன்
(c) நெப்டியூன்
(d) ட்ரைட்டான்

1. அதன் கோளின் சுழற்சிக்கு எதிர் திசையில் சுற்றும்
2. பச்சை நிற விண்மீன் போன்ற தோற்றம்
3. சூரிய மண்டலத்தின் மேகங்களுடன் கூடிய நிலவு
4. சூரிய மண்டலத்தின் மிகப் பெரிய நிலவு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7820f2a7-5369-5b04-94a5-f128bd9aa219', 'fcb5913e-9b58-5da1-a172-d6f64a8716aa', 'A', '(a) 4 (b) 3 (c) 2 (d) 1', '(a) 4 (b) 3 (c) 2 (d) 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4be5d84b-bf8e-5fc3-9be2-2f7f5a6df6ee', 'fcb5913e-9b58-5da1-a172-d6f64a8716aa', 'B', '(a) 3 (b) 4 (c) 1 (d) 2', '(a) 3 (b) 4 (c) 1 (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22cc39ae-e7c0-53f9-81dd-bccce7da6f9e', 'fcb5913e-9b58-5da1-a172-d6f64a8716aa', 'C', '(a) 2 (b) 3 (c) 4 (d) 1', '(a) 2 (b) 3 (c) 4 (d) 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1ffdbcd-010c-57d9-9237-c1a54ec36087', 'fcb5913e-9b58-5da1-a172-d6f64a8716aa', 'D', '(a) 4 (b) 1 (c) 2 (d) 3', '(a) 4 (b) 1 (c) 2 (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('35cd95b2-24ef-5fb3-ab91-e874f54b61b5', 'fcb5913e-9b58-5da1-a172-d6f64a8716aa', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4fff7ff7-3c05-597f-b3bc-eae013d0b97e', 'fcb5913e-9b58-5da1-a172-d6f64a8716aa', 'A', '', '', 'Standard 10 Geography, Solar System, Topic: Planets & Natural Satellites', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fcb5913e-9b58-5da1-a172-d6f64a8716aa', id, true, 1.0
FROM topics WHERE title_en = 'Planets & Natural Satellites' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4038a96f-89f4-5353-8180-d3958918f6c4', 'TNPSC_G4_2024_0104', 104, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7cfbc885-d1f4-51c6-a98b-b0c7ff093f6c', '4038a96f-89f4-5353-8180-d3958918f6c4', 'en', 'Who is the Chief Executive Authority of the Municipal Corporation?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b7e56eab-9886-58ad-9bd9-6496b34f3b1d', '4038a96f-89f4-5353-8180-d3958918f6c4', 'ta', 'நகராட்சி நிர்வாகத்தின் முதன்மை நிர்வாக அலுவலர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1ce5e6b0-cce9-5066-aff9-79a5d299d2c9', '4038a96f-89f4-5353-8180-d3958918f6c4', 'A', 'City Manager', 'நகர மேலாளர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d75c13e2-2256-57ec-8b64-d6cf606abd9d', '4038a96f-89f4-5353-8180-d3958918f6c4', 'B', 'Municipal Commissioner', 'நகராட்சி ஆணையர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6a7d3376-b8d7-5c5d-adc3-827f356d8b34', '4038a96f-89f4-5353-8180-d3958918f6c4', 'C', 'Collector', 'மாவட்ட ஆட்சியர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0056366c-e5d5-5979-8ac6-252eedf6a0e3', '4038a96f-89f4-5353-8180-d3958918f6c4', 'D', 'Assistant Commissioner of Police', 'காவல்துறறை உதவி ஆணையர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('93ed1e04-a4b8-5ea3-816f-eda06fbdc2e9', '4038a96f-89f4-5353-8180-d3958918f6c4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5eca5c3c-606c-5ec8-a384-6d4384c07d4f', '4038a96f-89f4-5353-8180-d3958918f6c4', 'B', '', '', 'Standard 10 Polity, Urban Local Bodies, Topic: Municipal Corporation & Commissioner', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4038a96f-89f4-5353-8180-d3958918f6c4', id, true, 1.0
FROM topics WHERE title_en = 'Municipal Corporation & Commissioner' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6abd5829-c112-5a6a-bf48-108b90810ef4', 'TNPSC_G4_2024_0105', 105, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('545fff3c-6c2d-53d0-9af2-0ff2b8708b5d', '6abd5829-c112-5a6a-bf48-108b90810ef4', 'en', 'One of history''s great oration, “I have a dream” was given by')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b9fb66e3-9921-5e8d-af24-f91790248a12', '6abd5829-c112-5a6a-bf48-108b90810ef4', 'ta', 'வரலாற்றில் சிறந்த சொற்பொழிவுகளில் ஒன்றான, “எனக்கு ஒரு கனவு இருக்கிறது” என்று கூறியது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('726ba1f4-64e7-5a9c-a1c0-3905d56eb1cd', '6abd5829-c112-5a6a-bf48-108b90810ef4', 'A', 'Winston Churchill', 'வின்ஸ்டன் சர்ச்சில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1498a095-f0b3-5d88-858b-2b3f7bb2b501', '6abd5829-c112-5a6a-bf48-108b90810ef4', 'B', 'Paul Kennedy', 'பால் கென்னடி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ffa4cb22-4119-5b8e-b8f6-52c626b56df3', '6abd5829-c112-5a6a-bf48-108b90810ef4', 'C', 'Martin Luther King', 'மார்ட்டின் லூதர் கிங்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('165498d1-45c8-597b-9673-730a4555d9c4', '6abd5829-c112-5a6a-bf48-108b90810ef4', 'D', 'Abraham Lincoln', 'ஆபிரகாம் லிங்கன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b35bee74-769f-5812-96b3-26aa1329920f', '6abd5829-c112-5a6a-bf48-108b90810ef4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('01489ee1-431f-5184-8220-5b8df34cb7f4', '6abd5829-c112-5a6a-bf48-108b90810ef4', 'C', '', '', 'Standard 10 General Knowledge, Famous Speeches & Leaders, Topic: Martin Luther King Jr - Civil Rights Movement', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6abd5829-c112-5a6a-bf48-108b90810ef4', id, true, 1.0
FROM topics WHERE title_en = 'Martin Luther King Jr - Civil Rights Movement' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ae77896f-7496-5bd4-87b2-6ee123574248', 'TNPSC_G4_2024_0106', 106, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5b1f9138-62dc-50c5-b238-5df014ad2410', 'ae77896f-7496-5bd4-87b2-6ee123574248', 'en', 'Samagara Shiksha Abhiyan Scheme aims to')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b2a01479-8889-570c-92f7-92df21eb4daa', 'ae77896f-7496-5bd4-87b2-6ee123574248', 'ta', 'சமக்ரா சிக்ஷா அபியான் திட்டத்தின் நோக்கம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f737b582-a18a-5b0b-89e3-16ae82563b5f', 'ae77896f-7496-5bd4-87b2-6ee123574248', 'A', 'Integrate vocational education with General Academic Education', 'பொதுக் கல்வியுடன் தொழிற்கல்வியை இணைப்பது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('640df791-f366-55fb-bd19-deba9f9a00bd', 'ae77896f-7496-5bd4-87b2-6ee123574248', 'B', 'Integrate Technical Education with Higher Education', 'தொழில் நுட்பக் கல்வியுடன் உயர் கல்வியை இணைப்பது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2d7ed752-5759-5d4c-b740-3e00f4ed2f62', 'ae77896f-7496-5bd4-87b2-6ee123574248', 'C', 'Integrate Teacher Education with General Education', 'பொதுக் கல்வியுடன் ஆசிரியர் கல்வியை இணைப்பது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3fb3d971-b86e-5535-a2c0-06f052884f31', 'ae77896f-7496-5bd4-87b2-6ee123574248', 'D', 'Integrate Formal Education with Non-formal Education', 'முறைசார்ந்த கல்வியுடன் முறைசாராக் கல்வியை இணைப்பது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('79b43de0-2520-5a94-aa28-2ed2f0aba93c', 'ae77896f-7496-5bd4-87b2-6ee123574248', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1f069b97-0809-520e-8177-9217036c6404', 'ae77896f-7496-5bd4-87b2-6ee123574248', 'A', '', '', 'Standard 10 Economics, Reserve Bank of India, Topic: Monetary Policy & Inflation Control', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ae77896f-7496-5bd4-87b2-6ee123574248', id, true, 1.0
FROM topics WHERE title_en = 'Monetary Policy & Inflation Control' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('de4fd43c-5c4b-567d-9516-a8abff5006b5', 'TNPSC_G4_2024_0107', 107, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f38354be-a5e9-52b2-b1fa-c5b750deeca7', 'de4fd43c-5c4b-567d-9516-a8abff5006b5', 'en', 'Who is the author of the book “Ambedkar : A Life”?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('92980afb-7569-593f-b562-d6c436b82997', 'de4fd43c-5c4b-567d-9516-a8abff5006b5', 'ta', '“அம்பேத்கர் : ஒரு வாழ்க்கை” என்னும் புத்தகத்தை எழுதியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('24782e71-39f9-54b8-831b-548589321492', 'de4fd43c-5c4b-567d-9516-a8abff5006b5', 'A', 'Shashi Tharoor', 'சசி தரூர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b6066b64-dffc-5eea-a69f-28cf5ab60929', 'de4fd43c-5c4b-567d-9516-a8abff5006b5', 'B', 'Ashwin Fernandes', 'அஸ்வின் பெர்னாண்டஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('249383e4-b9fa-51ae-a270-25e410897175', 'de4fd43c-5c4b-567d-9516-a8abff5006b5', 'C', 'Meghnad Desai', 'மேக்நாத் தேசாய்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ecc661f3-2ffc-5ec0-86d1-243dce3ddc6a', 'de4fd43c-5c4b-567d-9516-a8abff5006b5', 'D', 'Satyajit Ray', 'சத்யஜித் ரே', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ec6d259-4dd9-57a2-a563-49b10c767411', 'de4fd43c-5c4b-567d-9516-a8abff5006b5', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('65af3a19-778e-52ec-a229-339afc1936f9', 'de4fd43c-5c4b-567d-9516-a8abff5006b5', 'A', '', '', 'Standard 10 Polity, Fundamental Rights, Topic: Right to Equality & Reservation (Article 15/16)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'de4fd43c-5c4b-567d-9516-a8abff5006b5', id, true, 1.0
FROM topics WHERE title_en = 'Right to Equality & Reservation (Article 15/16)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a29771ef-a175-51df-99ee-c46684dc19b0', 'TNPSC_G4_2024_0108', 108, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2bad32c7-99ef-5c1a-95ff-3caf7baca85d', 'a29771ef-a175-51df-99ee-c46684dc19b0', 'en', 'Match the Religion and Place of worship :
Religion
(a) Jainism
(b) Judaism
(c) Buddhism
(d) Zoroastrianism
Places of worship
1. Synagogue
2. Agiyari
3. Basadi
4. Vihara')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('eb7d48b5-9174-5cbb-8784-7790d3e8d837', 'a29771ef-a175-51df-99ee-c46684dc19b0', 'ta', 'மதம் மற்றும் வழிபாட்டுத் தலங்களைப் பொருத்துக :
மதம்
(a) சமணம்
(b) ஜூடாய்ஸம்
(c) புத்தமதம்
(d) ஜெராஸ்ட்ரியம்
வழிபாட்டுத் தலம்
1. சினகாக்
2. அகியாரி
3. பசாதி
4. விஹாரா')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('157a976e-1f6b-5e85-a650-85a87614d174', 'a29771ef-a175-51df-99ee-c46684dc19b0', 'A', '(a) 2 (b) 4 (c) 1 (d) 3', '(a) 2 (b) 4 (c) 1 (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('17a5d152-1255-5087-9833-0cab89811fc6', 'a29771ef-a175-51df-99ee-c46684dc19b0', 'B', '(a) 2 (b) 3 (c) 1 (d) 4', '(a) 2 (b) 3 (c) 1 (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19b6ee20-e8e2-57a6-a40f-bf954491460c', 'a29771ef-a175-51df-99ee-c46684dc19b0', 'C', '(a) 1 (b) 4 (c) 2 (d) 3', '(a) 1 (b) 4 (c) 2 (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ffa4329-e95d-559c-a4b2-a8be2898772c', 'a29771ef-a175-51df-99ee-c46684dc19b0', 'D', '(a) 3 (b) 1 (c) 4 (d) 2', '(a) 3 (b) 1 (c) 4 (d) 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a26586a2-818c-5421-b3e2-1945491a7f74', 'a29771ef-a175-51df-99ee-c46684dc19b0', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f2fb0ed4-8b2a-5307-8f47-1b763f154ba9', 'a29771ef-a175-51df-99ee-c46684dc19b0', 'D', '', '', 'Standard 10 Science, Environmental Management, Topic: Biodiversity Hotspots & Conservation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a29771ef-a175-51df-99ee-c46684dc19b0', id, true, 1.0
FROM topics WHERE title_en = 'Biodiversity Hotspots & Conservation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f5415b8d-8afb-5b07-a1b8-6654da8304ea', 'TNPSC_G4_2024_0109', 109, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('29b47d45-4207-5afb-b5b9-cd6d4a640f0d', 'f5415b8d-8afb-5b07-a1b8-6654da8304ea', 'en', 'Consider the following statement (Reason and Assertion type):
Assertion [A] : Make in India program was launched in 2014.
Reason [R] : Intended to boost the domestic manufacturing sector and also augment investment into the country.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6196f938-450a-5e9d-9fec-263d08b1ca17', 'f5415b8d-8afb-5b07-a1b8-6654da8304ea', 'ta', 'கீழ்கண்ட வாக்கியங்களை கவனி (கூற்று மற்றும் காரணம் வகை):
கூற்று [A] : இந்தியாவில் உற்பத்தி செய்யும் திட்டம் 2014-ல் அறிமுகமானது.
காரணம் [R] : இதன் முக்கிய நோக்கம் உள்நாட்டு உற்பத்தித் துறையை ஊக்குவிப்பதும் மற்றும் நாட்டிற்கான முதலீடுகளை அதிகரிப்பதே ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ffe1595-9762-5943-923e-fc424d8c6942', 'f5415b8d-8afb-5b07-a1b8-6654da8304ea', 'A', '[A] is true, but [R] is false', '[A] சரி, ஆனால் [R] தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('63c44231-dbe6-5c91-88ed-82cce66e878a', 'f5415b8d-8afb-5b07-a1b8-6654da8304ea', 'B', 'Both [A] and [R] are true, and [R] is the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி, மற்றும் [R] என்பது [A] விற்கான சரியான விளக்கம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0aed04b3-21f6-521e-a60d-9ff4fcb09f3b', 'f5415b8d-8afb-5b07-a1b8-6654da8304ea', 'C', '[A] is false, [R] is true', '[A] தவறு, [R] சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fed4a9a4-b92c-5420-84f2-c294f189ee4f', 'f5415b8d-8afb-5b07-a1b8-6654da8304ea', 'D', 'Both [A] and [R] are true, but [R] is not the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி, ஆனால் [R] என்பது [A] விற்கான சரியான விளக்கம் அல்ல', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1dfe4b8-0f19-5c8b-8c04-ec86006e13a8', 'f5415b8d-8afb-5b07-a1b8-6654da8304ea', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0e7185b0-80c1-5f5d-a5aa-3c8d994b5787', 'f5415b8d-8afb-5b07-a1b8-6654da8304ea', 'B', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f5415b8d-8afb-5b07-a1b8-6654da8304ea', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('34304882-52ab-5c29-aee6-06993306281d', 'TNPSC_G4_2024_0110', 110, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('76408ebf-f534-560a-9e23-e662f24cccf4', '34304882-52ab-5c29-aee6-06993306281d', 'en', 'Which of the following statements are true about the Himalayas?
(i) Zaskar, Ladakh, Kailash and Karakoram ranges are found in the trans – Himalayas.
(ii) The Greater Himalayas receives lesser rainfall as compared to the lesser Himalayas and the Siwaliks.
(iii) The Outer Himalayas is the most continuous range.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('69798c54-3654-5a1f-b76c-eb6d420f637b', '34304882-52ab-5c29-aee6-06993306281d', 'ta', 'கீழ்க்காணும் வாக்கியங்களில் எவை சரியாக இமயமலையுடன் தொடர்புடையது?
(i) சாஸ்கர், லடாக், கைலாஸ் மற்றும் காரகோரம் ஆகிய முக்கியமான மலைத்தொடர்கள் ட்ரான்ஸ் இமயமலையில் அமைந்துள்து.
(ii) சிறிய இமயமலை மற்றும் சிவாலிக் குன்றுகளை ஒப்பிடும்போது இப்பகுதி குறைவான மழையைப் பெறுகிறது.
(iii) வெளி இமயமலை மிகவும் தொடர்ச்சியான மலைத்தொடராக அமைந்துள்து.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e8ee18e-0b7d-5876-b56b-12fca2b2c55a', '34304882-52ab-5c29-aee6-06993306281d', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd139f09-8d8d-5d04-ae8f-2a701ece7001', '34304882-52ab-5c29-aee6-06993306281d', 'B', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4c4832b-0891-557f-8e04-fc20a04600df', '34304882-52ab-5c29-aee6-06993306281d', 'C', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c17a8c47-35ad-5afc-b708-9d176fa6ab57', '34304882-52ab-5c29-aee6-06993306281d', 'D', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3720a711-a03d-54ed-a1e6-f39d95b491bd', '34304882-52ab-5c29-aee6-06993306281d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4e8a8ad2-47cd-5510-b500-d3ab28b597a9', '34304882-52ab-5c29-aee6-06993306281d', 'B', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '34304882-52ab-5c29-aee6-06993306281d', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2ffa3d9b-8fc0-5171-b8d4-8435233f2dcb', 'TNPSC_G4_2024_0111', 111, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a2828745-17c0-5120-a575-b96dc4deb9fb', '2ffa3d9b-8fc0-5171-b8d4-8435233f2dcb', 'en', 'Which animal was not known to the Harappans?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5a346b48-3338-5b57-8dda-cba25dea6e24', '2ffa3d9b-8fc0-5171-b8d4-8435233f2dcb', 'ta', 'ஹரப்பர்களால் அறியப்படாத விலங்கு எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('afb7ee8e-2ec8-50b2-992a-12cedf8c4ee1', '2ffa3d9b-8fc0-5171-b8d4-8435233f2dcb', 'A', 'Pig', 'பன்றி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0d946c91-ddcb-5580-922b-b08ea6b5ce55', '2ffa3d9b-8fc0-5171-b8d4-8435233f2dcb', 'B', 'Elephant', 'யானை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cda53ff8-f231-5e9d-9379-03d2613495fa', '2ffa3d9b-8fc0-5171-b8d4-8435233f2dcb', 'C', 'Horse', 'குதிரை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cf70d7b6-0251-50a9-bba3-a0bc36f60969', '2ffa3d9b-8fc0-5171-b8d4-8435233f2dcb', 'D', 'Buffalo', 'எருமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('076579f8-4087-55b4-b4c0-73c63342d86c', '2ffa3d9b-8fc0-5171-b8d4-8435233f2dcb', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('48184bfa-feaa-5551-8467-b2eafa2e510d', '2ffa3d9b-8fc0-5171-b8d4-8435233f2dcb', 'C', '', '', 'Standard 10 Science, Plant and Animal Hormones, Topic: Plant Hormones (Auxins, Gibberellins, Cytokinins)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2ffa3d9b-8fc0-5171-b8d4-8435233f2dcb', id, true, 1.0
FROM topics WHERE title_en = 'Plant Hormones (Auxins, Gibberellins, Cytokinins)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('635bfd56-0d63-5524-a649-f0d87aa9e288', 'TNPSC_G4_2024_0112', 112, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9b53560b-f242-5419-aa02-209494051c0f', '635bfd56-0d63-5524-a649-f0d87aa9e288', 'en', 'Match the following with their correct answers:
(a) Peshwa
(b) Shurnavis
(c) Nyayadish
(d) Pandit Rao

1. Secretary
2. Chief Justice
3. High Priest
4. Prime Minister')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5fbfe351-b557-5004-9541-f4f9006215d2', '635bfd56-0d63-5524-a649-f0d87aa9e288', 'ta', 'பின்வருவனவற்றை அவற்றின் சரியான பதிலுடன் பொருத்தவும் :
(a) பேஷ்வா
(b) சூர்நாவிஸ்
(c) நியாயதீஸ்
(d) பண்டிட் ராவ்

1. செயலர்
2. தலைமை நீதிபதி
3. தலைமை அர்ச்சகர்
4. பிரதம அமைச்சர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f1ea5ad3-0e7c-5c28-905d-301b6c63afe6', '635bfd56-0d63-5524-a649-f0d87aa9e288', 'A', '(a)-1, (b)-2, (c)-3, (d)-4', '(a)-1, (b)-2, (c)-3, (d)-4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cffa4e84-96d9-5775-b7f8-147636262351', '635bfd56-0d63-5524-a649-f0d87aa9e288', 'B', '(a)-4, (b)-1, (c)-2, (d)-3', '(a)-4, (b)-1, (c)-2, (d)-3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('93aeab01-3e9c-5a09-a005-d0907afde296', '635bfd56-0d63-5524-a649-f0d87aa9e288', 'C', '(a)-3, (b)-4, (c)-2, (d)-1', '(a)-3, (b)-4, (c)-2, (d)-1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('de6f5e43-9ca6-5f44-a937-8e31e6636d13', '635bfd56-0d63-5524-a649-f0d87aa9e288', 'D', '(a)-2, (b)-3, (c)-4, (d)-1', '(a)-2, (b)-3, (c)-4, (d)-1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('61144797-6c19-51b3-990a-ceb49eb40cdb', '635bfd56-0d63-5524-a649-f0d87aa9e288', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3563a337-d390-5435-8bb7-18ca8e409055', '635bfd56-0d63-5524-a649-f0d87aa9e288', 'B', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '635bfd56-0d63-5524-a649-f0d87aa9e288', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6a66c80d-e721-5c97-8963-c2b767506402', 'TNPSC_G4_2024_0113', 113, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bb2c481b-dc7e-5b7e-97cc-1c7ab66ca662', '6a66c80d-e721-5c97-8963-c2b767506402', 'en', 'Which of the following states have a Common High Court?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('51879da3-236f-5b9f-8ded-1f0a50bc31fb', '6a66c80d-e721-5c97-8963-c2b767506402', 'ta', 'கீழ்க்காணும் எந்த மாநிலங்கள் பொதுவான உயர்நீதி மன்றத்தைப் பெற்றுள்ளன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cab113d5-ed7d-5897-9f4c-9f21b553da16', '6a66c80d-e721-5c97-8963-c2b767506402', 'A', 'Delhi and Calcutta', 'டெல் லி மற்றும் கொல்கத்தா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('06a6f6ef-dfbf-5a4b-9fb6-c7b2c18a40ec', '6a66c80d-e721-5c97-8963-c2b767506402', 'B', 'Kerala and Telangana', 'கேரள மற்றும் தெலுங்கானா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b706060-e89f-5422-b1c9-877d102e8f16', '6a66c80d-e721-5c97-8963-c2b767506402', 'C', 'Punjab and Haryana', 'பஞ்சாப் மற்றும் ஹரியானா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6b4b242b-329e-5e5e-a4ff-f14903a2c200', '6a66c80d-e721-5c97-8963-c2b767506402', 'D', 'Maharashtra and Gujarat', 'மகாராஷ்டிரா மற்றும் குஜராத்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c1ab27ab-9c7d-5fbc-a812-8bf5af9e474e', '6a66c80d-e721-5c97-8963-c2b767506402', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d9dae2d0-0c8c-5a58-9752-61fdebc5e583', '6a66c80d-e721-5c97-8963-c2b767506402', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6a66c80d-e721-5c97-8963-c2b767506402', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8a1b40f3-0114-5a2c-99b9-8f3f45785013', 'TNPSC_G4_2024_0114', 114, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f7548643-aab2-5c24-b1ec-65c7644e1d5d', '8a1b40f3-0114-5a2c-99b9-8f3f45785013', 'en', 'In which year did the Govt. of India declare Tamil as the first Classical Language?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cdf0d997-b60d-52d5-bada-4a37051b5ce1', '8a1b40f3-0114-5a2c-99b9-8f3f45785013', 'ta', 'எந்த ஆண்டு இந்திய அரசால் முதல் செம்மொழியாக தமிழ் மொழி அறிவிக்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2a8aeaa-70fe-5737-871c-2d2d55bc8615', '8a1b40f3-0114-5a2c-99b9-8f3f45785013', 'A', '2008', '2008', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('066c7df4-1665-5cf1-9354-ec42f0f8a370', '8a1b40f3-0114-5a2c-99b9-8f3f45785013', 'B', '2010', '2010', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5a65c2e3-748f-54d2-bedc-fbf7b0ff6c95', '8a1b40f3-0114-5a2c-99b9-8f3f45785013', 'C', '2004', '2004', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2478ab3f-38d2-5c88-82fb-8913db4e3710', '8a1b40f3-0114-5a2c-99b9-8f3f45785013', 'D', '2002', '2002', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e4f73f74-3aa7-56ea-a10f-3301f61a1441', '8a1b40f3-0114-5a2c-99b9-8f3f45785013', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d15ec3cd-ee40-57ad-afeb-f26c62cd6f51', '8a1b40f3-0114-5a2c-99b9-8f3f45785013', 'C', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8a1b40f3-0114-5a2c-99b9-8f3f45785013', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2a8b3bd9-b3cf-5a52-9d20-a373dabe994d', 'TNPSC_G4_2024_0115', 115, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8ea52996-7b86-58b2-8b75-721e69200f08', '2a8b3bd9-b3cf-5a52-9d20-a373dabe994d', 'en', 'Human Rights Day is celebrated on')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1aed6f2f-6597-5720-a217-b409b73b7371', '2a8b3bd9-b3cf-5a52-9d20-a373dabe994d', 'ta', 'மனித உரிமை நாள் கொண்டாடப்படுவது ஆகும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c903a2ab-a1a4-5777-8c26-f4d11e8fe3ad', '2a8b3bd9-b3cf-5a52-9d20-a373dabe994d', 'A', '9th December', 'டிசம்பர் 9', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0683d7bd-fed1-5918-89a6-7e8cd39c7243', '2a8b3bd9-b3cf-5a52-9d20-a373dabe994d', 'B', '11th December', 'டிசம்பர் 11', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc582fc1-d4fc-5b8b-9ae3-ec1c65ad5367', '2a8b3bd9-b3cf-5a52-9d20-a373dabe994d', 'C', '10th December', 'டிசம்பர் 10', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('79837d91-eafc-5d17-b1b0-68d1a2322cb5', '2a8b3bd9-b3cf-5a52-9d20-a373dabe994d', 'D', '12th December', 'டிசம்பர் 12', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c6113de5-1da1-56e9-b63c-b3605bc891b8', '2a8b3bd9-b3cf-5a52-9d20-a373dabe994d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('cfb54888-ad48-5c3a-ab9f-dd5edfd58fa3', '2a8b3bd9-b3cf-5a52-9d20-a373dabe994d', 'C', '', '', 'Standard 10 Science, Optics, Topic: Human Eye & Optical Instruments', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2a8b3bd9-b3cf-5a52-9d20-a373dabe994d', id, true, 1.0
FROM topics WHERE title_en = 'Human Eye & Optical Instruments' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f4821be2-9e4f-5013-8799-e85a53464f5b', 'TNPSC_G4_2024_0116', 116, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3ae0b961-c586-53f7-8e2b-f03626ca5eb3', 'f4821be2-9e4f-5013-8799-e85a53464f5b', 'en', 'Arrange the following Committees in the correct chronological order:
I. G.V.K. Rao Committee
II. Balwant Rai Mehta Committee
III. L.M. Singhvi Committee
IV. Ashok Mehta Committee')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d83e4ec3-6149-5873-a906-abe2a0cae3c5', 'f4821be2-9e4f-5013-8799-e85a53464f5b', 'ta', 'கீழே கொடுக்கப்பட்டுள்ள குழுக்களை காலவரிசைப்படி எழுதுக :
I. ஜி.வி.கே. ராவ் குழு
II. பல்வந்த்ராய் மேத்தா குழு
III. எல்.எம். சிங்வி குழு
IV. அசோக் மேத்தா குழு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ff251bf5-22c6-5450-8e43-3b8a02511bf4', 'f4821be2-9e4f-5013-8799-e85a53464f5b', 'A', 'III, I, II, IV', 'III, I, II, IV', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e310ef37-19f7-592f-9138-3593a6e6a053', 'f4821be2-9e4f-5013-8799-e85a53464f5b', 'B', 'IV, III, I, II', 'IV, III, I, II', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('450f3904-4dc4-5548-bac9-b71e01e6d3b8', 'f4821be2-9e4f-5013-8799-e85a53464f5b', 'C', 'II, IV, III, I', 'II, IV, III, I', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9e866ccb-37f3-5435-ab84-254423da1a75', 'f4821be2-9e4f-5013-8799-e85a53464f5b', 'D', 'II, IV, I, III', 'II, IV, I, III', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('61b1001b-c095-5b48-97d2-e0907e8dfd3c', 'f4821be2-9e4f-5013-8799-e85a53464f5b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e087b0b3-3254-5823-91a2-612232061bcd', 'f4821be2-9e4f-5013-8799-e85a53464f5b', 'D', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f4821be2-9e4f-5013-8799-e85a53464f5b', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fbf51196-65e3-5290-abad-469818b2bc8b', 'TNPSC_G4_2024_0117', 117, 'needs_manual_review', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cff23afd-7fa0-596a-a973-347632207f9a', 'fbf51196-65e3-5290-abad-469818b2bc8b', 'en', 'Which of the following statements are true about "Anti-defection law"?
(i) Provided by the 52nd Amendment Act of 1985
(ii) Added in the 9th schedule to the Constitution
(iii) Made some changes in the 91st Amendment Act of 2003')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7c3ebb49-8912-5adc-acb2-1804704c9fa6', 'fbf51196-65e3-5290-abad-469818b2bc8b', 'ta', 'கீழ்க்காணும் வாக்கியங்களில் கட்சி தாவல் தடைச் சட்டத்தைப் பற்றி சரியான கூற்று எது?
(i) 52வது அரசமைப்புச் சட்டத்திருத்தம் 1985, அளித்தது.
(ii) அரசமைப்பில் 9வது அட்டவணையில் இணைக்கப்பட்டது.
(iii) 91வது அரசமைப்புச் சட்டத்திருத்தம் 2003ன் மூலமாக ஓர் சிறு திருத்தம் செய்யப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('df67d47e-ab6e-5a8d-ab12-3fb12ead49e9', 'fbf51196-65e3-5290-abad-469818b2bc8b', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('997c5c9c-8d4f-51c9-b864-0703d6bc3b38', 'fbf51196-65e3-5290-abad-469818b2bc8b', 'B', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3dd46b16-1e19-5538-a277-fb4907d42c06', 'fbf51196-65e3-5290-abad-469818b2bc8b', 'C', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('509fc3eb-5acf-5a1b-9442-55bf9521ecb1', 'fbf51196-65e3-5290-abad-469818b2bc8b', 'D', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cba8bd9a-935c-5680-a393-1c37ffe36155', 'fbf51196-65e3-5290-abad-469818b2bc8b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3dd9717b-37d3-5288-9f0c-51f1630ae462', 'fbf51196-65e3-5290-abad-469818b2bc8b', 'B', '', '', 'Standard 10 Science, Electricity, Topic: Ohm''s Law', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fbf51196-65e3-5290-abad-469818b2bc8b', id, true, 1.0
FROM topics WHERE title_en = 'Ohm''s Law' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ab799be6-171f-541f-902e-f00541ac9448', 'TNPSC_G4_2024_0118', 118, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4673eb58-a6c8-577a-adc6-5c09223668e2', 'ab799be6-171f-541f-902e-f00541ac9448', 'en', 'The Industrial Policy of India, which abolished the MRTP Act in 1969 was')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8b742d70-8452-56b7-b30f-6c152a818aeb', 'ab799be6-171f-541f-902e-f00541ac9448', 'ta', 'எந்த தொழில் கொள்கையானது இந்தியாவில் MRTP 1969 சட்டத்தை ஒழித்தது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('634366a9-42e4-57ac-98a4-adee4e912136', 'ab799be6-171f-541f-902e-f00541ac9448', 'A', '1991 Industrial Policy', '1991 ஆம் ஆண்டின் தொழில் கொள்கை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('09e47f8e-9366-5d0b-95c9-21da7fcb914d', 'ab799be6-171f-541f-902e-f00541ac9448', 'B', '1977 Industrial Policy', '1977 ஆம் ஆண்டின் தொழில் கொள்கை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca7c41e7-6223-58c4-ada9-f5c5084ad4f2', 'ab799be6-171f-541f-902e-f00541ac9448', 'C', '1980 Industrial Policy', '1980 ஆம் ஆண்டின் தொழில் கொள்கை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('901e4e3d-dd57-5a56-90a0-d19dabcc4638', 'ab799be6-171f-541f-902e-f00541ac9448', 'D', '1990 Industrial Policy', '1990 ஆம் ஆண்டின் தொழில் கொள்கை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eb47ae7f-ff89-5edf-815b-083df1318bf0', 'ab799be6-171f-541f-902e-f00541ac9448', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('70c0d642-7489-514e-ad5f-3f03a86a45d8', 'ab799be6-171f-541f-902e-f00541ac9448', 'A', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ab799be6-171f-541f-902e-f00541ac9448', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e852962b-a7df-552b-b66e-ebe4aee63384', 'TNPSC_G4_2024_0119', 119, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9859074e-bc4d-5e5e-9948-15b7c0b5eb17', 'e852962b-a7df-552b-b66e-ebe4aee63384', 'en', 'Kisan Credit Card (KCC) was launched in 1998 by')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7f9f9df1-d44f-5e19-ae12-39fc565b3bcb', 'e852962b-a7df-552b-b66e-ebe4aee63384', 'ta', 'உழவர் கடன் அட்டை (KCC) 1998-ல் யாரால் தொடங்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7a2918a6-2a5b-5adc-bf44-285c8d94fc74', 'e852962b-a7df-552b-b66e-ebe4aee63384', 'A', 'Reserve Bank of India', 'மைய வங்கி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('56d01d7e-3778-5a3c-8eb0-0eeec7c8f3b0', 'e852962b-a7df-552b-b66e-ebe4aee63384', 'B', 'NABARD Bank', 'நபார்டு வங்கி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d57b8ddb-cbc1-56a1-a9ad-a21e472b782e', 'e852962b-a7df-552b-b66e-ebe4aee63384', 'C', 'Govt. of India', 'இந்திய அரசு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('df5a01de-1c7c-53c0-b6a0-2223292055ab', 'e852962b-a7df-552b-b66e-ebe4aee63384', 'D', 'Reserve Bank of India and NABARD Bank', 'மைய வங்கி மற்றும் நபார்டு வங்கி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('67e9ba92-22d1-5e96-bf15-3f8889de3aa6', 'e852962b-a7df-552b-b66e-ebe4aee63384', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7705dba7-2ffc-55f8-9a86-729626d50996', 'e852962b-a7df-552b-b66e-ebe4aee63384', 'D', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e852962b-a7df-552b-b66e-ebe4aee63384', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d14f59a1-a757-54ca-a9bf-3ff4fe49b837', 'TNPSC_G4_2024_0120', 120, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7430749d-a713-54da-bb26-8d7145643656', 'd14f59a1-a757-54ca-a9bf-3ff4fe49b837', 'en', '120. Assertion [A]: The Ministry of Education (Formerly Human Resource Development-MHRD) in India formulates education Policy in India and also undertakes Education Programs.
Reason [R]: The centre is represented by the Ministry of Education decides the India''s Education budget.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('03dc0da9-5436-58ca-89b0-be40ee1d23ed', 'd14f59a1-a757-54ca-a9bf-3ff4fe49b837', 'ta', '120. கூற்று [A]: மத்தியக் கல்வி அமைச்சகம் (இதற்கு முன் மனிதவள மேம்பாட்டு அமைச்சகம்-MHRD) நம் நாட்டின் கல்விக் கொள்கைகளையும் திட்டங்களையும் வகுத்து நடைமுறைப்படுத்தி வருகிறது.
காரணம் [R]: மத்தியக் கல்வி அமைச்சகம் கல்விக்கான வரவு செலவு திட்டத்தை முடிவு செய்கிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a10c5f6c-1b81-5a85-8424-e5182fcd55d9', 'd14f59a1-a757-54ca-a9bf-3ff4fe49b837', 'A', 'Both [A] and [R] are true and [R] explains [A]', '[A] மற்றும் [R] இரண்டும் சரியானது, மற்றும் [R], [A] வை விளக்குகிறது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ee224183-aa9d-56e1-a62b-9f9368cacc27', 'd14f59a1-a757-54ca-a9bf-3ff4fe49b837', 'B', 'Both [A] and [R] are true and [R] does not explains [A]', '[A] மற்றும் [R] இரண்டும் சரியானது, மற்றும் [R], [A] வை விளக்கவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3252c39a-405a-5920-8e79-70b57574f00d', 'd14f59a1-a757-54ca-a9bf-3ff4fe49b837', 'C', '[A] is correct and [R] is false', '[A] சரியானது மற்றும் [R] தவறானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f1c4dc5d-2ae8-571b-9d31-10eb67895c9b', 'd14f59a1-a757-54ca-a9bf-3ff4fe49b837', 'D', '[A] is false and [R] is true', '[A] தவறானது மற்றும் [R] சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4da61c20-6ea4-5536-9d01-fddb0998fbe7', 'd14f59a1-a757-54ca-a9bf-3ff4fe49b837', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d7c25aac-aa89-5374-ae26-d91c33f143c9', 'd14f59a1-a757-54ca-a9bf-3ff4fe49b837', 'A', '', '', 'Standard 10 Science, Optics, Topic: Human Eye & Optical Instruments', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd14f59a1-a757-54ca-a9bf-3ff4fe49b837', id, true, 1.0
FROM topics WHERE title_en = 'Human Eye & Optical Instruments' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e541b6aa-d98a-52e0-b93d-680c609ca30f', 'TNPSC_G4_2024_0121', 121, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8526c610-70dd-5679-9165-cfcfc37e1656', 'e541b6aa-d98a-52e0-b93d-680c609ca30f', 'en', '"The Swadeshi Steam Navigation Company" started with capital amount of')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6f90e0c0-a0d0-59f8-8ea1-be4c2f8fb8ae', 'e541b6aa-d98a-52e0-b93d-680c609ca30f', 'ta', '"சுதேசி நீராவிக்கு கப்பல் கம்பெனியின்" ஆரம்ப மொத்த முதலீட்டு தொகை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('01d2c81f-f8c9-506e-bd8c-3182b36ee321', 'e541b6aa-d98a-52e0-b93d-680c609ca30f', 'A', 'Rs. 2 lakh', 'ரூ. 2 இலட்சம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b643f578-01c2-569a-b79b-66be6e979ae8', 'e541b6aa-d98a-52e0-b93d-680c609ca30f', 'B', 'Rs. 5 lakh', 'ரூ. 5 இலட்சம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2cdbaf03-cf59-5ecd-9828-9ac7f622eacc', 'e541b6aa-d98a-52e0-b93d-680c609ca30f', 'C', 'Rs. 8 lakh', 'ரூ. 8 இலட்சம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('05c57db3-ebe7-5a26-a3dc-b7a9f32d25a0', 'e541b6aa-d98a-52e0-b93d-680c609ca30f', 'D', 'Rs. 10 lakh', 'ரூ. 10 இலட்சம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e76194fe-2a9f-58dc-b969-edb31a84b790', 'e541b6aa-d98a-52e0-b93d-680c609ca30f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('803bb94a-702f-59c9-9858-238d2c334697', 'e541b6aa-d98a-52e0-b93d-680c609ca30f', 'D', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e541b6aa-d98a-52e0-b93d-680c609ca30f', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7fddeec6-1127-58a7-a58c-53e8f4c434e4', 'TNPSC_G4_2024_0122', 122, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5d01527d-1ffc-57fe-978d-8f48f308fea3', '7fddeec6-1127-58a7-a58c-53e8f4c434e4', 'en', 'Ram Prasad Bismil and Ashfaqualla Khan were arrested and tried in the __________ case.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e6ceca75-0881-5973-bb61-c5581008f2b7', '7fddeec6-1127-58a7-a58c-53e8f4c434e4', 'ta', '__________ நடவடிக்கைகளுக்காக ராம்பிரசாத் பிஸ்மில் மற்றும் அஷ்ஃபாக்குல்லா கானும் கைது செய்யப்பட்டு சிறைத்தண்டனை விதிக்கப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('14d95ebd-5842-5e1d-8f22-6e3d90d69b05', '7fddeec6-1127-58a7-a58c-53e8f4c434e4', 'A', 'Chittagong Armoury raid', 'சிட்டகாங் ஆயுதக்கிடங்கு மீதானத் தாக்குதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c007c6c5-2f56-5e89-83c8-e871cb166177', '7fddeec6-1127-58a7-a58c-53e8f4c434e4', 'B', 'Kakori conspiracy case', 'காகோரி சதி வழக்கு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0d599dd0-9985-552c-af37-8c827b397619', '7fddeec6-1127-58a7-a58c-53e8f4c434e4', 'C', 'Lahore conspiracy case', 'லாகூர் சதி வழக்கு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ddccc7d5-a631-55ba-85d0-eb6fd267b41c', '7fddeec6-1127-58a7-a58c-53e8f4c434e4', 'D', 'Bomb Throwing in the Central Legislative Assembly', 'மத்தியச் சட்டப் பேரவையில் குண்டு வீசியதற்காக', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ccfe7e64-ed58-5d7d-a7bc-6df27688cc0c', '7fddeec6-1127-58a7-a58c-53e8f4c434e4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('073a8ef0-796c-581b-8a63-98471c999c14', '7fddeec6-1127-58a7-a58c-53e8f4c434e4', 'B', '', '', 'Standard 10 Science, Nervous System, Topic: Central Nervous System (Brain & Spinal Cord)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7fddeec6-1127-58a7-a58c-53e8f4c434e4', id, true, 1.0
FROM topics WHERE title_en = 'Central Nervous System (Brain & Spinal Cord)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e86fbd29-9562-5a67-8d87-57e5d3cf18bb', 'TNPSC_G4_2024_0123', 123, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3040dd56-b0a7-5175-8074-08a7a2bd8c1a', 'e86fbd29-9562-5a67-8d87-57e5d3cf18bb', 'en', 'Who appeared in the court in defence of revolutionary nationalists in the Alipur blast case?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2d7755b0-00f9-5c04-a4bc-d92299b1d6db', 'e86fbd29-9562-5a67-8d87-57e5d3cf18bb', 'ta', 'அலிப்பூர் குண்டு வெடிப்பு வழக்கில் புரட்சிகர தேசியவாதிகளுக்காக வாதாடியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('34e7f59d-decc-574f-bee0-80f7a8de0e0f', 'e86fbd29-9562-5a67-8d87-57e5d3cf18bb', 'A', 'Chittaranjan Dass', 'சித்தராஜன் தாஸ்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('85840378-c1b4-5180-99e1-6750658999b7', 'e86fbd29-9562-5a67-8d87-57e5d3cf18bb', 'B', 'Bala Gangadhar Tilak', 'பாலகங்காதர திலகர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('560288f9-0a14-50c4-b972-bd7c76545d50', 'e86fbd29-9562-5a67-8d87-57e5d3cf18bb', 'C', 'V.O. Chidambaram', 'வ.உ. சிதம்பரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c4fed6a8-2d4a-5322-b17b-3281c26d9ee1', 'e86fbd29-9562-5a67-8d87-57e5d3cf18bb', 'D', 'G. Subramaniyam', 'G. சுப்ரமணியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1b07fcf-9901-5565-a2f2-a8e6aed613ef', 'e86fbd29-9562-5a67-8d87-57e5d3cf18bb', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b71138cd-2369-505c-a9dd-f0190308fbc5', 'e86fbd29-9562-5a67-8d87-57e5d3cf18bb', 'A', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e86fbd29-9562-5a67-8d87-57e5d3cf18bb', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e8610db7-0790-51c3-b63c-567ed13443c9', 'TNPSC_G4_2024_0124', 124, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('65b152eb-e2ad-56cc-80b4-000528209ff4', 'e8610db7-0790-51c3-b63c-567ed13443c9', 'en', 'Who was honoured with such titles as Rao Sahib (1926), Rao Bahadur (1930) and Divan Bahadur (1936) for his selfless social services?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5078d4c9-4a56-52b7-9467-f891135bc37c', 'e8610db7-0790-51c3-b63c-567ed13443c9', 'ta', 'தன்னலமற்ற சேவைக்காக ராவ் சாகிப் (1926), ராவ் பகதூர் (1930), திவான் பகதூர் (1936) ஆகிய பட்டங்களைப் பெற்றவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc05026d-4741-52d4-90a7-44767bd691e3', 'e8610db7-0790-51c3-b63c-567ed13443c9', 'A', 'Rettaimalai Srinivasan', 'இரட்டைமலை சீனிவாசன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e61a78ea-3eae-59c0-9f31-1f53f3ce8cc9', 'e8610db7-0790-51c3-b63c-567ed13443c9', 'B', 'Mylai Chinnathambi Raja', 'மயிலை சின்னத்தம்பி ராஜா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c5bfed8-71c5-55ee-b96b-099d6cd97e4d', 'e8610db7-0790-51c3-b63c-567ed13443c9', 'C', 'M. Singaravelar', 'ம. சிங்கார வேலர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('95e5d500-c975-5e5a-8541-757cac02a428', 'e8610db7-0790-51c3-b63c-567ed13443c9', 'D', 'Dr. C. Natesanar', 'டாக்டர். சி. நடேசனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('515c87cf-8c89-56af-9b9c-597d9be1e1b0', 'e8610db7-0790-51c3-b63c-567ed13443c9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2cb2b55c-ad3e-53fd-97ac-662c6efa7c50', 'e8610db7-0790-51c3-b63c-567ed13443c9', 'A', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e8610db7-0790-51c3-b63c-567ed13443c9', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('500e7365-0241-5a63-883d-8841258e376c', 'TNPSC_G4_2024_0125', 125, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5bfc88d7-c885-5478-9f85-499f3d6b8283', '500e7365-0241-5a63-883d-8841258e376c', 'en', 'What removes inner negativity of a Mankind like a lamp according to Valluvar?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0dbd17de-ddeb-53b5-84f6-8552cb09a588', '500e7365-0241-5a63-883d-8841258e376c', 'ta', 'அகத்தின் இருளைப் போக்கும் விளக்காக வள்ளுவர் எதனைக் கூறுகின்றார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('95ddd049-a619-5b5f-894a-a84a99412d92', '500e7365-0241-5a63-883d-8841258e376c', 'A', 'Lamp of Penance', 'தவ விளக்கு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1c5afc8a-3643-54b7-a060-0e2b0d41697d', '500e7365-0241-5a63-883d-8841258e376c', 'B', 'Blessed Lamp', 'அருள் விளக்கு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c11e1152-fb43-5261-ba94-09ff40ef617a', '500e7365-0241-5a63-883d-8841258e376c', 'C', 'Light of the Family', 'குடும்ப விளக்கு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1ac20842-d216-5d7b-a41d-f16cb6cf9fd6', '500e7365-0241-5a63-883d-8841258e376c', 'D', 'Lamp with truth''s pure radiance', 'பொய்யா விளக்கு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b4e0799-c849-561c-abd5-9b418f3d5327', '500e7365-0241-5a63-883d-8841258e376c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d4b0816e-341c-53e6-9807-2b0dfee01721', '500e7365-0241-5a63-883d-8841258e376c', 'D', '', '', 'Standard 10 Science, Optics, Topic: Properties of Light', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '500e7365-0241-5a63-883d-8841258e376c', id, true, 1.0
FROM topics WHERE title_en = 'Properties of Light' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('75f75d3d-4696-5176-9e18-b4f543a6b665', 'TNPSC_G4_2024_0126', 126, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1dec59b4-fa29-5023-ab4e-e2905b29fbf6', '75f75d3d-4696-5176-9e18-b4f543a6b665', 'en', 'A person invested Rs.12,000 in a fixed deposit scheme for 2 years at the rate of 5% compound interest. How much amount will be got on maturity of the fixed deposit?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a6d858d0-3c92-5ae9-bdd8-c3f662d0e93f', '75f75d3d-4696-5176-9e18-b4f543a6b665', 'ta', 'ஒருவர் ரூ. 12,000 ஐ 5% கூட்டுவட்டி விகிதத்தில் 2 ஆண்டுகளுக்கு நிரந்தர வைப்பு திட்டத்தில் செலுத்துகிறார். நிரந்தர வைப்பு முதிர்வு தொகையாக அவர் எவ்வளவு பெறுவார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('acf4bb86-cc6b-563f-a069-c2d9ebed34f5', '75f75d3d-4696-5176-9e18-b4f543a6b665', 'A', 'Rs.13,200', 'ரூ. 13,200', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('675c9bdf-efef-5420-80d9-4408c22885c8', '75f75d3d-4696-5176-9e18-b4f543a6b665', 'B', 'Rs.13,430', 'ரூ. 13,430', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f918f728-241a-5433-87ee-f977c33a7f94', '75f75d3d-4696-5176-9e18-b4f543a6b665', 'C', 'Rs.13,230', 'ரூ. 13,230', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('66f3fec3-39e7-5060-9eed-c7ae00e864e9', '75f75d3d-4696-5176-9e18-b4f543a6b665', 'D', 'Rs.12,600', 'ரூ. 12,600', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7624acce-302f-5ede-bb2f-af41f49a809f', '75f75d3d-4696-5176-9e18-b4f543a6b665', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7ae994b2-4a5f-5b35-b1f3-2def26dc840f', '75f75d3d-4696-5176-9e18-b4f543a6b665', 'C', '', '', 'Standard 10 Science, Types of Chemical Reactions, Topic: Rate of Reaction', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '75f75d3d-4696-5176-9e18-b4f543a6b665', id, true, 1.0
FROM topics WHERE title_en = 'Rate of Reaction' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5a356695-bc37-539b-af45-24eba6737a67', 'TNPSC_G4_2024_0127', 127, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('39ada1ec-5a9b-5496-85d2-ab42cc1c4f80', '5a356695-bc37-539b-af45-24eba6737a67', 'en', 'The Roman Writer Piliny the Elder writes of ____________''s, in his Natural History as the first emporium of India.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b52cf646-e741-5714-b333-1c61816d94d3', '5a356695-bc37-539b-af45-24eba6737a67', 'ta', 'ரோம் நாட்டைச் சேர்ந்த மூத்த பிளினி தன்னுடைய இயற்கை வரலாறு எனும் நூலில் ____________ இந்தியாவின் முதல் பேரங்காடி எனக் குறிப்பிட்டுள்ளார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e1e1a796-a507-5c5c-b332-44a72860af22', '5a356695-bc37-539b-af45-24eba6737a67', 'A', 'Kaveripumpattinam', 'காவிரிப்பூம்பட்டினம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a53f93ac-3f7d-58dc-a7f4-182c3ba0f3d8', '5a356695-bc37-539b-af45-24eba6737a67', 'B', 'Nagapattinam', 'நாகப்பட்டினம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('182fe00b-a312-5669-a654-e6bc48c0cf0f', '5a356695-bc37-539b-af45-24eba6737a67', 'C', 'Musiri', 'முசிறி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a69235a3-41f9-570c-9615-c2af93a5c45e', '5a356695-bc37-539b-af45-24eba6737a67', 'D', 'Korkai', 'கொற்கை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('128fcaf8-cce0-5d08-9283-802e99f9569f', '5a356695-bc37-539b-af45-24eba6737a67', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c7247893-3820-51f7-9fc0-eb913f35b943', '5a356695-bc37-539b-af45-24eba6737a67', 'C', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5a356695-bc37-539b-af45-24eba6737a67', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7df59c02-cd46-5fb6-81bd-891f04204e1a', 'TNPSC_G4_2024_0128', 128, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7f4b30fe-fd86-511e-afbf-04d5a88b58fd', '7df59c02-cd46-5fb6-81bd-891f04204e1a', 'en', 'Iyothee Thassar founded the Dravida Mahajana Sabha in 1891 and organised the First Conference of the association at')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8fbfbd42-f260-5353-bdeb-aec2d32b8cba', '7df59c02-cd46-5fb6-81bd-891f04204e1a', 'ta', '1891 இல் அயோத்தி தாசரால் நிறுவப்பட்ட திராவிட மகாஜனச்சபையின் முதல் மாநாடு நடைபெற்ற இடம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dc474b64-3de5-577d-a51b-64ad596dea43', '7df59c02-cd46-5fb6-81bd-891f04204e1a', 'A', 'Salem', 'சேலம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1ade3eff-381c-5908-b278-138e94b7645f', '7df59c02-cd46-5fb6-81bd-891f04204e1a', 'B', 'Trichy', 'திருச்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f204bc6b-47e8-5799-bd7a-4baa26de144e', '7df59c02-cd46-5fb6-81bd-891f04204e1a', 'C', 'Nilgiris', 'நீலகிரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f676cc81-2017-5a1d-a66f-1e8efb8a50a4', '7df59c02-cd46-5fb6-81bd-891f04204e1a', 'D', 'Madurai', 'மதுரை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d07ada8b-2397-50b2-a02c-fc98acbc2cc8', '7df59c02-cd46-5fb6-81bd-891f04204e1a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8e55f146-2fee-5907-a765-03a2fc3da20b', '7df59c02-cd46-5fb6-81bd-891f04204e1a', 'C', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7df59c02-cd46-5fb6-81bd-891f04204e1a', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f1c08f8e-98b3-5073-9ed6-d3ef08353b42', 'TNPSC_G4_2024_0129', 129, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8c586503-029a-52f9-9ea2-a8bfd2be9ca8', 'f1c08f8e-98b3-5073-9ed6-d3ef08353b42', 'en', 'Who did eulogise Thirukkural as given below?
"Will any other didactic book is needed if one knows Thirukkural".')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c6dd4e6a-c1c7-5b6a-b822-5902ed6dc8c5', 'f1c08f8e-98b3-5073-9ed6-d3ef08353b42', 'ta', 'வள்ளுவன் செய்த திருக்குறளை நன்கு கற்றுணர்ந்தோர் உள்ளுவரோ மனுவாதி நூல்களை என்று திருக்குறளைப் புகழ்ந்துரைத்தவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ff5fd48-97e8-5288-a92e-c5050fd80c16', 'f1c08f8e-98b3-5073-9ed6-d3ef08353b42', 'A', 'Avvaiyaar', 'ஒளவையார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2ddcb7df-04dc-5fb8-886e-f7d5d747cc72', 'f1c08f8e-98b3-5073-9ed6-d3ef08353b42', 'B', 'Prof. Sundarampillai', 'பேரா. சுந்தரம் பிள்ளை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3f974fba-5a24-51dc-9a1b-624f4928e190', 'f1c08f8e-98b3-5073-9ed6-d3ef08353b42', 'C', 'Bharathiyaar', 'பாரதியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9e0a7308-a52a-5881-ac80-0d6038cb267b', 'f1c08f8e-98b3-5073-9ed6-d3ef08353b42', 'D', 'Shuddhananda Bharathi', 'சுத்தானந்த பாரதியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aeddbb34-0234-5d35-aa6e-c847c603e849', 'f1c08f8e-98b3-5073-9ed6-d3ef08353b42', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8ae90837-f15c-505c-a039-15f9716195e5', 'f1c08f8e-98b3-5073-9ed6-d3ef08353b42', 'B', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f1c08f8e-98b3-5073-9ed6-d3ef08353b42', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6e851c97-5187-526e-84cb-5b54b08c01b1', 'TNPSC_G4_2024_0130', 130, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('edc226de-dc4b-51e8-af13-baa138c5bbf6', '6e851c97-5187-526e-84cb-5b54b08c01b1', 'en', 'What are the two things that one should keep in mind when setting out to conquer the world in the Kural?
"Gnalam Karuthinum Kaikoodum"')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('29768842-1bde-56d5-8ba9-c8cd9e3ebcd7', '6e851c97-5187-526e-84cb-5b54b08c01b1', 'ta', '“ஞாலம் கருதினும் கை கூடும்” -
மேற்கூறிய திருக்குறளின்படி ஒருவர் உலகம் முழுவதையும் கைப்பற்றிக் கருதினாலும் அவர் எந்த இரண்டை அறிந்து செயல்பட வேண்டும்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d9fd4490-8823-5d3e-8a6b-3f6c3174acfb', '6e851c97-5187-526e-84cb-5b54b08c01b1', 'A', 'Wealth and Bravery / courage', 'செல்வமும், வீரமும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2354140a-a1d2-5426-9ee3-ab3883e34e3c', '6e851c97-5187-526e-84cb-5b54b08c01b1', 'B', 'Time and Place', 'காலமும், இடமும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3e9cb73f-fb2a-5561-a01a-5ccd515c13c4', '6e851c97-5187-526e-84cb-5b54b08c01b1', 'C', 'Brother-sister help', 'சகோதர - சகோதரி உதவி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22b2c943-de6b-5628-94a4-d8c414efe748', '6e851c97-5187-526e-84cb-5b54b08c01b1', 'D', 'Father, mother help', 'தாய், தந்தை உதவி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d46eb44-e3ed-5b88-8b00-360a92391db9', '6e851c97-5187-526e-84cb-5b54b08c01b1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5ad27fa1-9b1e-5d1c-86d7-c1491ed0b3f7', '6e851c97-5187-526e-84cb-5b54b08c01b1', 'B', '', '', 'Standard 10 Aptitude and Mental Ability, Aptitude and Mental Ability, Topic: Simplification, Percentage, Ratio, LCM & HCF', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6e851c97-5187-526e-84cb-5b54b08c01b1', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage, Ratio, LCM & HCF' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9e9e42ea-8d6d-5cdd-a2e4-711091a4e78a', 'TNPSC_G4_2024_0131', 131, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2fe0e93d-76ce-5f9e-94b6-a728eeb39449', '9e9e42ea-8d6d-5cdd-a2e4-711091a4e78a', 'en', 'Anemia Mukt Bharat was implemented in Tamil Nadu in the year')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1e47e429-c75b-5875-90fd-0c859de3ce41', '9e9e42ea-8d6d-5cdd-a2e4-711091a4e78a', 'ta', 'தமிழ்நாட்டில் இரத்த சோகை முக்த பாரத் திட்டம் எந்த ஆண்டு தொடங்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('240e76d3-8ec8-5809-83b5-68f938851267', '9e9e42ea-8d6d-5cdd-a2e4-711091a4e78a', 'A', '2010', '2010', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ba01ff44-521c-5d6e-acf6-3dd477babeb1', '9e9e42ea-8d6d-5cdd-a2e4-711091a4e78a', 'B', '2015', '2015', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('69aa4d5c-82bb-56c0-8fb1-a963862c2b26', '9e9e42ea-8d6d-5cdd-a2e4-711091a4e78a', 'C', '2018', '2018', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9e04707b-d5ff-5dd1-ac40-9209964028c5', '9e9e42ea-8d6d-5cdd-a2e4-711091a4e78a', 'D', '2020', '2020', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('85ef5ad2-e135-5401-ad34-2b1b77c8df31', '9e9e42ea-8d6d-5cdd-a2e4-711091a4e78a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4c72e489-84ca-578c-a525-b34f7c0e181d', '9e9e42ea-8d6d-5cdd-a2e4-711091a4e78a', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9e9e42ea-8d6d-5cdd-a2e4-711091a4e78a', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3a5a7ce5-c451-5d14-a2a2-8b02bb6c71d5', 'TNPSC_G4_2024_0132', 132, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('15f9f400-9dfa-5593-af1a-69071c9c0840', '3a5a7ce5-c451-5d14-a2a2-8b02bb6c71d5', 'en', 'Implementation of the Tamil Nadu Urban Healthcare project funded by the Japan International Corporation agency for — years.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b608c62f-ae63-5f41-8de5-3085cd376b67', '3a5a7ce5-c451-5d14-a2a2-8b02bb6c71d5', 'ta', 'ஜப்பான் பன்னாட்டு கூட்டுறவு முகமை நிதி உதவியுடன் செயல்படுத்தப்படும் தமிழ்நாடு நகர்ப்புற சுகாதார திட்டத்தின் செயலாக்கக் காலம் — ஆண்டுகள்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3af6ab4c-a751-5b7b-bc64-7ee5010787c1', '3a5a7ce5-c451-5d14-a2a2-8b02bb6c71d5', 'A', '5', '5', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b9ae6a55-c927-5b36-aeb7-28c1bfe02a86', '3a5a7ce5-c451-5d14-a2a2-8b02bb6c71d5', 'B', '6', '6', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('75cc8414-a6a5-5541-ba9e-4a54e6ab5647', '3a5a7ce5-c451-5d14-a2a2-8b02bb6c71d5', 'C', '7', '7', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('26fd30af-24de-5f26-be67-903a7b28408e', '3a5a7ce5-c451-5d14-a2a2-8b02bb6c71d5', 'D', '8', '8', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('26403061-e19b-5158-8b3d-d21741960587', '3a5a7ce5-c451-5d14-a2a2-8b02bb6c71d5', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d974b5ef-dfb9-5ca0-afaf-95bcc19e2ce9', '3a5a7ce5-c451-5d14-a2a2-8b02bb6c71d5', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3a5a7ce5-c451-5d14-a2a2-8b02bb6c71d5', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7e505b38-ffe9-54ae-958c-43eab84e3569', 'TNPSC_G4_2024_0133', 133, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('392b575b-3818-50e1-99d6-2f8f2d08100e', '7e505b38-ffe9-54ae-958c-43eab84e3569', 'en', 'India observed 2018 as the national year of which crop?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c6d9a2bb-6c83-5457-b029-56e2349e2c47', '7e505b38-ffe9-54ae-958c-43eab84e3569', 'ta', 'இந்தியா 2018 ஆம் ஆண்டை எந்தப் பயிரின் தேசிய ஆண்டாக கடைபிடித்தது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('32e6ec4a-c0cb-58bf-b26a-2afb348a7c9e', '7e505b38-ffe9-54ae-958c-43eab84e3569', 'A', 'Millets', 'திணை வகைகள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b2058df3-d603-5bf3-8533-b975a7617394', '7e505b38-ffe9-54ae-958c-43eab84e3569', 'B', 'Oil seeds', 'எண்ணெய் வித்துக்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7f0b247e-2ceb-5ac5-b7a5-c31bb90ead0b', '7e505b38-ffe9-54ae-958c-43eab84e3569', 'C', 'Sugarcane', 'கரும்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b3901e69-e328-5200-8e64-1a0b884fbaee', '7e505b38-ffe9-54ae-958c-43eab84e3569', 'D', 'Cotton', 'பருத்தி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7731a102-5af8-5451-90c9-02a60991ee98', '7e505b38-ffe9-54ae-958c-43eab84e3569', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('bd3b7ff9-61d6-5b61-92cb-fb851bbf30a2', '7e505b38-ffe9-54ae-958c-43eab84e3569', 'A', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7e505b38-ffe9-54ae-958c-43eab84e3569', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a9abd51a-af91-52b8-8ddd-165d96c4ea83', 'TNPSC_G4_2024_0134', 134, 'needs_manual_review', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3989d3e5-f440-5299-a153-b1c66765c833', 'a9abd51a-af91-52b8-8ddd-165d96c4ea83', 'en', 'Assertion [A] : "Thiranari Thaervu Thittam" was launched in the year 2023.
Reason [R] : To encourage the government school students to pursue higher education in premier institution.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('369a03ba-6f4d-5ba4-a2fd-f9f3006116e2', 'a9abd51a-af91-52b8-8ddd-165d96c4ea83', 'ta', 'கூற்று [A] : 2023 ஆம் ஆண்டு திறன்றித் தேர்வுத் திட்டம் தொடங்கப்பட்டது.
காரணம் [R] : அரசுப் பள்ளி மாணவர்களை முதன்மை கல்வி நிறுவனத்தில் உயர்கல்வி பயில ஊக்குவிக்க உருவாக்கப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a9f4766c-bab8-54c4-9b97-48439f0790df', 'a9abd51a-af91-52b8-8ddd-165d96c4ea83', 'A', '[A] is true, but [R] is false', '[A] சரி, ஆனால் [R] தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce67a4f5-94c9-5784-b8f3-f3a448d59ba6', 'a9abd51a-af91-52b8-8ddd-165d96c4ea83', 'B', 'Both [A] and [R] are true, [R] is the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி, [R]-என்பது [A]-வின் சரியான விளக்கம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be4b08f8-38f5-5c2e-9978-b1e5ebb791b1', 'a9abd51a-af91-52b8-8ddd-165d96c4ea83', 'C', '[A] is false, [R] is true', '[A] தவறு, [R] சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7df6ad52-75f5-5476-8158-baec1e48e30a', 'a9abd51a-af91-52b8-8ddd-165d96c4ea83', 'D', 'Both [A] and [R] are true, but [R] is not the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி, ஆனால் [R]-என்பது [A]-வின் சரியான விளக்கம் இல்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('60b797f2-cb7f-580e-9d70-a87c835bb1d4', 'a9abd51a-af91-52b8-8ddd-165d96c4ea83', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ef3c549c-485f-5549-9f2d-bbfe195ce29f', 'a9abd51a-af91-52b8-8ddd-165d96c4ea83', 'B', '', '', 'Standard 10 Current Affairs, Current Affairs, Topic: National & International Events', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a9abd51a-af91-52b8-8ddd-165d96c4ea83', id, true, 1.0
FROM topics WHERE title_en = 'National & International Events' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('498ec473-71f7-5632-81b7-49cae0d60e0d', 'TNPSC_G4_2024_0135', 135, 'needs_manual_review', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8e6cd090-1349-590e-812d-61bda0cb6bfc', '498ec473-71f7-5632-81b7-49cae0d60e0d', 'en', 'Various welfare schemes to enhance the overall development of Adi Dravidar and Scheduled Tribe people, a sum of Rs. crores has been allocated in the Budget Estimate for the year 2023-2024.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e3f7b672-1151-543e-8b05-27897ae01f5b', '498ec473-71f7-5632-81b7-49cae0d60e0d', 'ta', 'ஆதிதிராவிடர் மற்றும் பழங்குடியின மக்களின் ஒட்டு மொத்த வளர்ச்சியை மேம்படுத்த பல்வேறு நலத்திட்டங்கள், 2023-2024ஆம் ஆண்டுக்கான வரவு செலவு மதிப்பீட்டில் ரூ. கோடிகள் ஒதுக்கீடு செய்யப்பட்டுள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('57dc1aeb-cd16-54e7-9d77-29a06eefbc44', '498ec473-71f7-5632-81b7-49cae0d60e0d', 'A', 'Rs. 3012.85', 'ரூ. 3012.85', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('87624802-db53-508f-b535-55f56fe21a60', '498ec473-71f7-5632-81b7-49cae0d60e0d', 'B', 'Rs. 3212.85', 'ரூ. 3212.85', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aa491f99-a251-595e-adaa-69fb192c488b', '498ec473-71f7-5632-81b7-49cae0d60e0d', 'C', 'Rs. 3512.85', 'ரூ. 3512.85', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9fc9627c-57fa-5304-95e1-45b97efe6158', '498ec473-71f7-5632-81b7-49cae0d60e0d', 'D', 'Rs. 3552.85', 'ரூ. 3552.85', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49d7b769-4662-5201-b29c-7dee649b3c78', '498ec473-71f7-5632-81b7-49cae0d60e0d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('beea67b5-7885-56c0-a323-ffbee362c08f', '498ec473-71f7-5632-81b7-49cae0d60e0d', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '498ec473-71f7-5632-81b7-49cae0d60e0d', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b91cb272-a708-5392-a6a2-a802553b9f72', 'TNPSC_G4_2024_0136', 136, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('caf9080c-7d7e-5a0f-b2e2-b9594173d910', 'b91cb272-a708-5392-a6a2-a802553b9f72', 'en', 'The radius of a conical tent is 700 cm and the height is 24 m. Calculate the length of the canvas used to make the tent if the width of the rectangular canvas is 4 m.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0b2894f2-1c92-5e68-ae96-fcc9f655785d', 'b91cb272-a708-5392-a6a2-a802553b9f72', 'ta', 'கித்தானைக் கொண்டு 700 செ.மீ ஆரமும் 24 மீ உயரமும் உடைய ஒரு கூம்பு வடிவக் கூாரம் உருவாக்கப்படுகிறது. செவ்வக வடிவக் கித்தானின் அகலம் 4 மீ எனில் அதன் நீளம் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('48de86d8-0828-51e0-ad89-b75b65b1b916', 'b91cb272-a708-5392-a6a2-a802553b9f72', 'A', '137.5 m', '137.5 மீ', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2df1849d-96f5-5467-ba9f-364bdad719ad', 'b91cb272-a708-5392-a6a2-a802553b9f72', 'B', '13.75 m', '13.75 மீ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('60263d27-93b5-526c-b58c-b133a35a7f46', 'b91cb272-a708-5392-a6a2-a802553b9f72', 'C', '1.375 m', '1.375 மீ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3a78d18b-2cf5-58fd-be75-76ca2aa6cbb3', 'b91cb272-a708-5392-a6a2-a802553b9f72', 'D', '1.037 m', '1.037 மீ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('78c6d00b-f77b-5ede-b610-056e3b5a201d', 'b91cb272-a708-5392-a6a2-a802553b9f72', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d1b7ab86-de42-51f7-a4eb-37d850f12d39', 'b91cb272-a708-5392-a6a2-a802553b9f72', 'A', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b91cb272-a708-5392-a6a2-a802553b9f72', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d6c5b848-246a-53d6-aee3-b893ba10ebf5', 'TNPSC_G4_2024_0137', 137, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cd4fbefd-6606-5bd1-b8ff-591debee6ee2', 'd6c5b848-246a-53d6-aee3-b893ba10ebf5', 'en', 'Find the next number :
1, 2, 6, 24, 120, ?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9f95a40d-d4fd-5557-9161-94bf7920591a', 'd6c5b848-246a-53d6-aee3-b893ba10ebf5', 'ta', 'அடுத்த எண்ணைக் காண்க :
1, 2, 6, 24, 120, ?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cdadaf81-788e-5d9f-b058-a06b39d9f4c7', 'd6c5b848-246a-53d6-aee3-b893ba10ebf5', 'A', '135', '135', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0fef9eed-e271-5b6d-862b-05c5e46ce79e', 'd6c5b848-246a-53d6-aee3-b893ba10ebf5', 'B', '146', '146', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9900e7a3-87b5-56c3-ae21-0cae376fea03', 'd6c5b848-246a-53d6-aee3-b893ba10ebf5', 'C', '720', '720', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eb5de9d5-9a40-54e8-b484-b173c5c1d1bb', 'd6c5b848-246a-53d6-aee3-b893ba10ebf5', 'D', '438', '438', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f98a673e-3f6a-5069-821f-b11bd8b66173', 'd6c5b848-246a-53d6-aee3-b893ba10ebf5', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e85eff9a-5aa9-59f9-95a4-40e8df18628a', 'd6c5b848-246a-53d6-aee3-b893ba10ebf5', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd6c5b848-246a-53d6-aee3-b893ba10ebf5', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('77884e1e-b87a-5abb-a314-06e2887bf28f', 'TNPSC_G4_2024_0138', 138, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fa722e78-2d63-54d7-8189-caf85da13bf1', '77884e1e-b87a-5abb-a314-06e2887bf28f', 'en', 'If $x:y = 2:1$, then $(x^2 - y^2):(x^2 + y^2)$ is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f6c5e002-9c80-5a6b-8936-e572abcf538f', '77884e1e-b87a-5abb-a314-06e2887bf28f', 'ta', 'If $x:y = 2:1$ எனில் $(x^2 - y^2):(x^2 + y^2)$ என்பது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d6b5f7d-140c-530a-bb1c-262531104b9b', '77884e1e-b87a-5abb-a314-06e2887bf28f', 'A', '5 : 3', '5 : 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c4c45b7e-afe8-5ef6-b41b-1e2bd62e653c', '77884e1e-b87a-5abb-a314-06e2887bf28f', 'B', '1 : 3', '1 : 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7306bc4c-53ad-5dc9-bfbf-95c82f5d49d6', '77884e1e-b87a-5abb-a314-06e2887bf28f', 'C', '3 : 1', '3 : 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f0430355-e735-58ac-9208-0cec4b3a4369', '77884e1e-b87a-5abb-a314-06e2887bf28f', 'D', '3 : 5', '3 : 5', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('30f35ea6-63a9-5f7a-8a88-d37a5de7304c', '77884e1e-b87a-5abb-a314-06e2887bf28f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('509fafb4-3a98-5a3a-a28c-7bf74ad53282', '77884e1e-b87a-5abb-a314-06e2887bf28f', 'D', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '77884e1e-b87a-5abb-a314-06e2887bf28f', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fd5da43e-ffb3-5a6e-ba03-1bd488e12896', 'TNPSC_G4_2024_0139', 139, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1f66ca74-2d64-505d-b7ec-2c26ebc523b0', 'fd5da43e-ffb3-5a6e-ba03-1bd488e12896', 'en', 'Kumaran bought a raincoat and saved Rs. 25 with discount of 20%. What was the original price of the raincoat?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('93e2f062-a86d-592d-b5c4-f057cc6b3f28', 'fd5da43e-ffb3-5a6e-ba03-1bd488e12896', 'ta', 'குமரன் 20% தள்ள்படியுடன் ஒரு ரெயின் கோட்டை வாங்கி ரூ. 25 யை சேமித்தார் எனில், ரெயின் கோட்டின் அசல் விலை என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('14433beb-3e3a-599d-8180-9223b104dc74', 'fd5da43e-ffb3-5a6e-ba03-1bd488e12896', 'A', 'Rs. 125', 'ரூ. 125', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c54e1e0f-00d0-55da-8107-f4c93d603772', 'fd5da43e-ffb3-5a6e-ba03-1bd488e12896', 'B', 'Rs. 250', 'ரூ. 250', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('312056b8-46ca-56cc-926b-5834e65749f7', 'fd5da43e-ffb3-5a6e-ba03-1bd488e12896', 'C', 'Rs. 175', 'ரூ. 175', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4779099f-927b-5032-9368-3c4b4e5fba85', 'fd5da43e-ffb3-5a6e-ba03-1bd488e12896', 'D', 'Rs. 150', 'ரூ. 150', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5273ce62-9b16-579c-ae4e-905f94dc0410', 'fd5da43e-ffb3-5a6e-ba03-1bd488e12896', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5a4906bb-299b-5d6d-9aec-3dd34311546b', 'fd5da43e-ffb3-5a6e-ba03-1bd488e12896', 'A', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fd5da43e-ffb3-5a6e-ba03-1bd488e12896', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ff20e3e6-bb04-5f2f-aa42-caaf2ed0837d', 'TNPSC_G4_2024_0140', 140, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('84b0ae21-f178-5e4e-ba1f-cc1921d2b407', 'ff20e3e6-bb04-5f2f-aa42-caaf2ed0837d', 'en', 'If A = 1, B = 2, C = 3, .... Z = 26 then L.C.M. of H, C, F is not equal to')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c90a41c3-aeb3-5154-a02d-23aecad7f4ab', 'ff20e3e6-bb04-5f2f-aa42-caaf2ed0837d', 'ta', 'If A = 1, B = 2, C = 3, .... Z = 26 எனக் கொண்டால் H, C, F - ன் மீ.சி.ம எதற்குச் சமமில்லை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('accfbb91-85bf-5d79-adb7-5a93a05a0b0b', 'ff20e3e6-bb04-5f2f-aa42-caaf2ed0837d', 'A', 'X', 'X', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('90fa8d44-5a48-5e3b-9e63-8e3236fb5243', 'ff20e3e6-bb04-5f2f-aa42-caaf2ed0837d', 'B', 'E + S', 'E + S', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ac618679-0b13-521d-9102-fe90104a617f', 'ff20e3e6-bb04-5f2f-aa42-caaf2ed0837d', 'C', 'A + C + H', 'A + C + H', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('96728ee7-7788-569e-980b-b7a3026dfa61', 'ff20e3e6-bb04-5f2f-aa42-caaf2ed0837d', 'D', 'A x C x H', 'A x C x H', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('101532f0-95f3-5f49-bcdc-6918dd016c5b', 'ff20e3e6-bb04-5f2f-aa42-caaf2ed0837d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a62f7512-0833-5604-9f1e-560364b9e580', 'ff20e3e6-bb04-5f2f-aa42-caaf2ed0837d', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ff20e3e6-bb04-5f2f-aa42-caaf2ed0837d', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a1f1781e-1b71-5fbb-9c71-b1327b7fc029', 'TNPSC_G4_2024_0141', 141, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8e4c0f1c-4bf5-5b2a-aba4-967f33a9ddc7', 'a1f1781e-1b71-5fbb-9c71-b1327b7fc029', 'en', 'Find the value of \sqrt{5\sqrt{5\sqrt{5....}}}')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3a880678-54f0-5f47-b680-771cbd94f65a', 'a1f1781e-1b71-5fbb-9c71-b1327b7fc029', 'ta', 'மதிப்பு காண்க \sqrt{5\sqrt{5\sqrt{5....}}}')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e45914e6-2cf7-547b-b1cd-db700c1be9f7', 'a1f1781e-1b71-5fbb-9c71-b1327b7fc029', 'A', '5^3', '5^3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0cb371df-ba41-5d9d-b4e5-b2862570b1b0', 'a1f1781e-1b71-5fbb-9c71-b1327b7fc029', 'B', '5^0', '5^0', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('35c5c51d-6c8b-5e5c-881d-e4bba2385caf', 'a1f1781e-1b71-5fbb-9c71-b1327b7fc029', 'C', '5^2', '5^2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7c04a44-d9b4-52ff-a643-f348f904f8d7', 'a1f1781e-1b71-5fbb-9c71-b1327b7fc029', 'D', '5^1', '5^1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8ead27dd-e93e-548f-90e8-0c699e528ee8', 'a1f1781e-1b71-5fbb-9c71-b1327b7fc029', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('489f76f0-95af-50f5-b2d3-3df86b317ae8', 'a1f1781e-1b71-5fbb-9c71-b1327b7fc029', 'D', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a1f1781e-1b71-5fbb-9c71-b1327b7fc029', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7c1168d0-4a44-5339-a4a5-1913666514f4', 'TNPSC_G4_2024_0142', 142, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1e6a12e3-26a4-52d4-85ee-4dc568c576c4', '7c1168d0-4a44-5339-a4a5-1913666514f4', 'en', 'How many great circles can a hemisphere have?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b9877cfb-30d9-58d2-8337-1c6e67ce5619', '7c1168d0-4a44-5339-a4a5-1913666514f4', 'ta', 'ஒரு அரைக்கோளத்தில் காணப்படும் மீட்பெரு வட்டங்களின் எண்ணிக்கை எத்தனை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('de240e18-b97c-5065-8220-bc4be712f55c', '7c1168d0-4a44-5339-a4a5-1913666514f4', 'A', '1', '1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('997d1519-213d-50aa-9955-de5b4f99a2bc', '7c1168d0-4a44-5339-a4a5-1913666514f4', 'B', '0', '0', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ceb54081-2327-50b3-ba57-822a80eb5c11', '7c1168d0-4a44-5339-a4a5-1913666514f4', 'C', 'uncountable', 'எண்ணற்றவை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7dcb7089-2242-540e-9bbb-60eee6437e0c', '7c1168d0-4a44-5339-a4a5-1913666514f4', 'D', '2', '2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2663c4d2-b203-51a4-80c1-7ccf8f4ce624', '7c1168d0-4a44-5339-a4a5-1913666514f4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('01c4b41f-1b5c-549c-a0d3-53be27999799', '7c1168d0-4a44-5339-a4a5-1913666514f4', 'A', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7c1168d0-4a44-5339-a4a5-1913666514f4', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('cead02b1-87da-52b1-bbf5-e74023410a1a', 'TNPSC_G4_2024_0143', 143, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('49967fd3-19f9-5d27-a6a1-026a76e6f73e', 'cead02b1-87da-52b1-bbf5-e74023410a1a', 'en', 'Find the volume of a cylinder whose height is 4 m and whose base area is 500 m².')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3466e76d-6523-5fa3-822e-a015fe87365a', 'cead02b1-87da-52b1-bbf5-e74023410a1a', 'ta', 'உயரம் 4 மீ மற்றும் அடிப்பரப்பு 500 ச.மீ கொண்ட ஓர் உருளையின் கனஅளவைக் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c067a774-e7a2-5fc9-8b9a-2f8549290ed6', 'cead02b1-87da-52b1-bbf5-e74023410a1a', 'A', '2000 m³', '2000 மீ³', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('02523fca-a805-50eb-aa4a-b3b95632738f', 'cead02b1-87da-52b1-bbf5-e74023410a1a', 'B', '2500 m³', '2500 மீ³', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d37309ba-d77b-5c07-b423-d8e3451a7b16', 'cead02b1-87da-52b1-bbf5-e74023410a1a', 'C', '2100 m³', '2100 மீ³', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8f42a672-9abe-5103-b4c5-073dcacc6e61', 'cead02b1-87da-52b1-bbf5-e74023410a1a', 'D', '2700 m³', '2700 மீ³', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49fc7e79-6518-508f-8dbe-30fcf190b1dc', 'cead02b1-87da-52b1-bbf5-e74023410a1a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b60909e5-7923-591d-be50-5ec03dcc1919', 'cead02b1-87da-52b1-bbf5-e74023410a1a', 'A', '', '', 'Standard 10 Science, Atoms and Molecules, Topic: Molar Volume', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'cead02b1-87da-52b1-bbf5-e74023410a1a', id, true, 1.0
FROM topics WHERE title_en = 'Molar Volume' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4a8e8532-19ea-5f29-b2f0-031b3778eace', 'TNPSC_G4_2024_0144', 144, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('698c4135-7f2d-57c6-9613-501633675780', '4a8e8532-19ea-5f29-b2f0-031b3778eace', 'en', 'If 3x + 4y : 4x + 6y = 22 : 32 then x : y is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('62efcd54-fe60-5e96-8594-135269a42825', '4a8e8532-19ea-5f29-b2f0-031b3778eace', 'ta', '3x + 4y : 4x + 6y = 22 : 32 எனில் x : y என்பது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('95fa4363-df06-59a7-b472-c20643bb1a5a', '4a8e8532-19ea-5f29-b2f0-031b3778eace', 'A', '1 : 2', '1 : 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c8e227b8-1a2a-5931-8a7b-f05c99b25429', '4a8e8532-19ea-5f29-b2f0-031b3778eace', 'B', '1 : 4', '1 : 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('99753498-61cc-58d5-b74d-dc17b46a5f7b', '4a8e8532-19ea-5f29-b2f0-031b3778eace', 'C', '2 : 1', '2 : 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce48757b-dae5-51ab-a491-919304e837a8', '4a8e8532-19ea-5f29-b2f0-031b3778eace', 'D', '3 : 1', '3 : 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('36d95e23-a20e-5044-9494-5f194cb4d1d5', '4a8e8532-19ea-5f29-b2f0-031b3778eace', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('aa2939c1-c30e-5469-b7bc-95c39ceea2ba', '4a8e8532-19ea-5f29-b2f0-031b3778eace', 'A', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4a8e8532-19ea-5f29-b2f0-031b3778eace', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d3b85f32-33bd-5117-8b12-84c60072902b', 'TNPSC_G4_2024_0145', 145, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('156a0377-7368-53e9-aedf-54aaa2052b87', 'd3b85f32-33bd-5117-8b12-84c60072902b', 'en', 'If the two numbers a and b are in the ratio m : n. Then the LCM of a and b is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9d981e56-bac7-58bf-89fa-4a8d6ff80249', 'd3b85f32-33bd-5117-8b12-84c60072902b', 'ta', 'a மற்றும் b என்னும் இரு எண்கள் m : n என்னும் விகிதத்தில் அமைந்துள்ளன எனில் a மற்றும் b யின் மீ.பொ.ம எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5cd5b80c-215d-5ee2-a20a-54e2ac9667e2', 'd3b85f32-33bd-5117-8b12-84c60072902b', 'A', 'ma', 'ma', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9f736923-857f-569c-affe-ef6148acab1d', 'd3b85f32-33bd-5117-8b12-84c60072902b', 'B', 'nb', 'nb', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44f87355-85b1-5863-a95d-6350a78e6362', 'd3b85f32-33bd-5117-8b12-84c60072902b', 'C', 'mb', 'mb', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('57f7f05e-0b29-515c-b7f1-1d9e78eb2c99', 'd3b85f32-33bd-5117-8b12-84c60072902b', 'D', 'ab', 'ab', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('294fc83b-e0a8-5579-9562-5bdca5af1570', 'd3b85f32-33bd-5117-8b12-84c60072902b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c609f3c0-1c3d-59d2-85c5-64a556161169', 'd3b85f32-33bd-5117-8b12-84c60072902b', 'C', '', '', 'Standard 10 Aptitude and Mental Ability, Aptitude and Mental Ability, Topic: Simplification, Percentage, Ratio, LCM & HCF', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd3b85f32-33bd-5117-8b12-84c60072902b', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage, Ratio, LCM & HCF' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c41a0fc5-f304-547b-be4b-5da46ad5382c', 'TNPSC_G4_2024_0146', 146, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bb39d2ee-f25b-5104-9395-7efc2964f23d', 'c41a0fc5-f304-547b-be4b-5da46ad5382c', 'en', 'An intelligent man carries 3 sacks with 30 mangoes each. As he crosses each toll, he has to give 1 mango for each sack. He crosses 30 tolls. How many mangoes he will have at the end?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('df097535-a45b-56c0-a73a-7e570bbf7a91', 'c41a0fc5-f304-547b-be4b-5da46ad5382c', 'ta', 'ஒரு புத்திசாலி மனிதன் மூட்டைக்கு 30 மாம்பழங்கள் வீதம் 3 மூட்டைகள் எடுத்துச் செல்கிறான். ஒவ்வொரு சுங்கச் சாவடியைத் தாண்டும் பொழுதும் மூட்டைக்கு 1 மாம்பழம் தர வேண்டும். 30 சுங்கச் சாவடிகளைத் தாண்டும் பொழுது அவனிடம் எத்தனை மாம்பழங்கள் மீதம் இருக்கும்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f76522b4-bfd0-5ba6-ba16-9129a5afbb2f', 'c41a0fc5-f304-547b-be4b-5da46ad5382c', 'A', '0', '0', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bcdeb19b-56d5-54b7-9220-998da8f3b7b9', 'c41a0fc5-f304-547b-be4b-5da46ad5382c', 'B', '10', '10', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('209e2556-0538-5b69-a222-fa915ea5777e', 'c41a0fc5-f304-547b-be4b-5da46ad5382c', 'C', '20', '20', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c0f8d2d9-fc2c-5a49-8701-9d4470b2fc04', 'c41a0fc5-f304-547b-be4b-5da46ad5382c', 'D', '25', '25', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b9e6b289-33a7-522a-89b8-069a1cea120f', 'c41a0fc5-f304-547b-be4b-5da46ad5382c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('24087283-d3be-5a08-8528-13d8c28f8625', 'c41a0fc5-f304-547b-be4b-5da46ad5382c', 'D', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c41a0fc5-f304-547b-be4b-5da46ad5382c', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('00d5cb99-1616-5bee-8217-8574d1faa6ad', 'TNPSC_G4_2024_0147', 147, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('56c7a11e-95b3-5b39-a92f-ad3979e410ab', '00d5cb99-1616-5bee-8217-8574d1faa6ad', 'en', 'Find the length of the longest pole that can be placed in a room 24 m long, 18 m broad and 16 m high.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('451d174d-c3d8-5cac-8a42-2b6626dfdc8e', '00d5cb99-1616-5bee-8217-8574d1faa6ad', 'ta', '24 மீ நீளம், 18 மீ அகலம் மற்றும் 16 மீ உயரம் உள்ள ஒரு அறையினுள் வைக்க முடிந்த மிகப் பெரிய கம்பியின் நீளம் என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd0803e1-7865-5dd2-90e5-815eda3c8b47', '00d5cb99-1616-5bee-8217-8574d1faa6ad', 'A', '14 m', '14 மீ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d24f0c7-3ce7-5f74-93e4-7972934b0b13', '00d5cb99-1616-5bee-8217-8574d1faa6ad', 'B', '24 m', '24 மீ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('df26c0c3-c520-50bd-a1fd-f0e126d46d1b', '00d5cb99-1616-5bee-8217-8574d1faa6ad', 'C', '34 m', '34 மீ', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd66c60d-dd20-5e18-99fa-224d83242fc6', '00d5cb99-1616-5bee-8217-8574d1faa6ad', 'D', '44 m', '44 மீ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8040e3f2-5fa4-5748-bcc3-56296846a0b8', '00d5cb99-1616-5bee-8217-8574d1faa6ad', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('409d19f8-2bc4-52de-ae25-dd70a2f0aad3', '00d5cb99-1616-5bee-8217-8574d1faa6ad', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '00d5cb99-1616-5bee-8217-8574d1faa6ad', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fa9ed6ac-0d06-5ebd-aeaf-5314bb46d70b', 'TNPSC_G4_2024_0148', 148, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('94ac0ba5-fa6c-5256-a9ac-fa3a46792f26', 'fa9ed6ac-0d06-5ebd-aeaf-5314bb46d70b', 'en', 'Identify the teeth absent in milk dentition in mammals.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4c8a23e1-1843-54af-a113-733ea01c8693', 'fa9ed6ac-0d06-5ebd-aeaf-5314bb46d70b', 'ta', 'பாலூட்டிகளில் பால்பற்களின் அமைவில் காணப்படாதது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7bdc8022-200c-5d10-85da-1cd46d6162ff', 'fa9ed6ac-0d06-5ebd-aeaf-5314bb46d70b', 'A', 'Premolars', 'முன்கடைவாய் பற்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('100b8ad6-ac02-56f9-9c69-6d6939fba6d1', 'fa9ed6ac-0d06-5ebd-aeaf-5314bb46d70b', 'B', 'Molars', 'பின்கடைவாய் பற்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a9b7b4d-09c3-5f2d-9498-4c18b7fb80a9', 'fa9ed6ac-0d06-5ebd-aeaf-5314bb46d70b', 'C', 'Canines', 'கோரைப் பற்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('52c9afce-53bf-5351-b6f4-888c596af41c', 'fa9ed6ac-0d06-5ebd-aeaf-5314bb46d70b', 'D', 'Incisors', 'வெட்டுப் பற்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c92b42c1-9faf-5865-9ca9-d7135668cb76', 'fa9ed6ac-0d06-5ebd-aeaf-5314bb46d70b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f38714cb-4cd3-5de3-9335-4b21e4231487', 'fa9ed6ac-0d06-5ebd-aeaf-5314bb46d70b', 'B', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fa9ed6ac-0d06-5ebd-aeaf-5314bb46d70b', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b2130f43-44c8-5dd8-b198-dd4cc5c0faf4', 'TNPSC_G4_2024_0149', 149, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9850bdd0-158e-5b71-93dd-025e6159094a', 'b2130f43-44c8-5dd8-b198-dd4cc5c0faf4', 'en', 'Which of the following food material is translocated by phloem loading?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7f1b6b7e-9ef5-5f9d-bf13-e41b278e9640', 'b2130f43-44c8-5dd8-b198-dd4cc5c0faf4', 'ta', 'கீழ்க்காண்பவற்றில் எந்த வகை உணவுப் பொருள் ஃபுளோய யணவேற்றம் மூலம் கடத்தப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3b69b621-26c0-55be-93ed-8cf50c5bed26', 'b2130f43-44c8-5dd8-b198-dd4cc5c0faf4', 'A', 'Glucose', 'குளுக்கோஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('00302f9e-0292-51d4-ac55-ff3688396af3', 'b2130f43-44c8-5dd8-b198-dd4cc5c0faf4', 'B', 'Starch', 'ஸ்டார்ச்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('25cdfae4-781a-515c-a7b4-48340f358943', 'b2130f43-44c8-5dd8-b198-dd4cc5c0faf4', 'C', 'Fructose', 'ஃபிராக்டோஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('001fd799-dfc0-5c56-bc02-3a8e48a0e279', 'b2130f43-44c8-5dd8-b198-dd4cc5c0faf4', 'D', 'Sucrose', 'சுக்ரோஸ்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f0553814-e79d-54a8-80ec-e5f90d7cffd0', 'b2130f43-44c8-5dd8-b198-dd4cc5c0faf4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e36419ea-c6fc-5491-8a0b-be666de8aa04', 'b2130f43-44c8-5dd8-b198-dd4cc5c0faf4', 'D', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b2130f43-44c8-5dd8-b198-dd4cc5c0faf4', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('25042be6-3496-5149-a9ae-d4caba041ef1', 'TNPSC_G4_2024_0150', 150, 'approved', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('140a3e68-b6be-5549-bb60-78b424e66b42', '25042be6-3496-5149-a9ae-d4caba041ef1', 'en', 'Which of the following statements are false about "conditions for no Doppler effect"?
1. Listener at rest and Source moves towards the Listener
2. S and L move in such a way that distance between them remains constant
3. S and L are moving in mutually perpendicular directions
4. The Source is situated at the centre of the circle along which the Listener is moving')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9f4bc55a-a667-5a09-b77b-6f802c2873b4', '25042be6-3496-5149-a9ae-d4caba041ef1', 'ta', 'எக்கூற்று தவறானது : "டாப்ளர் விளைவு நடைபெறாமல் இருக்க நிபந்தனைகள்"
1. கேட்குநர் ஓய்வு நிலையிலும், ஒலி மூலம் கேட்குநரை நோக்கி நகர்கிறது
2. ஒலி மூலம் (S) மற்றும் கேட்குநர் (L) சம இடைவெளியில் நகரும்போது
3. ஒலி மூலம் (S) மற்றும் கேட்குநர் (L) ஒன்றுக்கொன்று செங்குத்தாக நகரும்போது
4. ஒலி மூலமானது வட்டப்பாதையின் மையப்பகுதியில் அமைந்து, கேட்குநர் வட்டப்பாதையில் நகரும்போது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d23b9f2b-38cf-5ff4-902a-69727fb5b2e2', '25042be6-3496-5149-a9ae-d4caba041ef1', 'A', '1 only', '1 மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e57c3fe4-9025-5342-8d51-4c179e61ac85', '25042be6-3496-5149-a9ae-d4caba041ef1', 'B', '1 and 2 only', '1 மற்றும் 2 மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('de095b6b-627b-5696-8738-3595f132f2f1', '25042be6-3496-5149-a9ae-d4caba041ef1', 'C', '1 and 4 only', '1 மற்றும் 4 மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c80ae4de-d2cb-55bc-bc92-c06db1854dab', '25042be6-3496-5149-a9ae-d4caba041ef1', 'D', '3 and 4 only', '3 மற்றும் 4 மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('00f9f896-4df4-5c22-8e40-b996de520821', '25042be6-3496-5149-a9ae-d4caba041ef1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9d06c111-76d2-5dbc-b7de-fc8b88ad77c8', '25042be6-3496-5149-a9ae-d4caba041ef1', 'A', '', '', 'Standard 10 Science, Acoustics, Topic: Doppler Effect', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '25042be6-3496-5149-a9ae-d4caba041ef1', id, true, 1.0
FROM topics WHERE title_en = 'Doppler Effect' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('185409e4-6568-5498-9f36-19cb676f9809', 'TNPSC_G4_2024_0151', 151, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ec6e5fa4-6957-5364-86a0-8376e787602c', '185409e4-6568-5498-9f36-19cb676f9809', 'en', 'Identify the correctly matched Fossil :')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7f1c81d5-bcba-5ceb-a732-353ccad6730f', '185409e4-6568-5498-9f36-19cb676f9809', 'ta', 'சரியாக பொருந்திய தொல்லுயிரினை தேர்ந்தெடுக்க :')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('10f52bb7-7d10-5e43-955f-decab81fb8e5', '185409e4-6568-5498-9f36-19cb676f9809', 'A', 'Alga - Furcula', 'பாசி - பர்குலா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f1506286-c25c-5e80-ae1e-34e5ef3c39e8', '185409e4-6568-5498-9f36-19cb676f9809', 'B', 'Bryophyte - Naiadita', 'பிரையோஃபைட் - நயடைட்டா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('30fa2400-3f90-522d-b098-291b19b45c4e', '185409e4-6568-5498-9f36-19cb676f9809', 'C', 'Pteridophyte - Lepidocarpon', 'டெரிடோஃபைட் - லெப்பிடோகார்பான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e64bc475-60f8-5aeb-ac2d-08aa102ef85a', '185409e4-6568-5498-9f36-19cb676f9809', 'D', 'Gymnosperm - Rhynia', 'ஜிம்னோஸ்பெர்ம் - ரைனியா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('26cf94b4-c355-5f50-9b71-1af95323076e', '185409e4-6568-5498-9f36-19cb676f9809', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5daab6a8-d88b-554b-9132-4b98899f87f6', '185409e4-6568-5498-9f36-19cb676f9809', 'B/C', '', '', 'Standard 10 Science, Environmental Management, Topic: Fossil Fuels (Coal & Petroleum)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '185409e4-6568-5498-9f36-19cb676f9809', id, true, 1.0
FROM topics WHERE title_en = 'Fossil Fuels (Coal & Petroleum)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('830d045f-ad45-54cb-96a0-fb3881f75a28', 'TNPSC_G4_2024_0152', 152, 'needs_manual_review', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('674aca42-1302-5172-9f39-73b33fe01051', '830d045f-ad45-54cb-96a0-fb3881f75a28', 'en', 'Choose the correct pairs :
1. Phenolphthalein - Colourless in acidic medium and pink in basic medium
2. Methyl orange - Pink in basic medium and yellow in acid medium
3. Red litmus paper - Turns blue in basic medium
4. Blue litmus paper - Turns red in basic medium')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2ee319eb-def8-580f-9bec-464bdc29f79c', '830d045f-ad45-54cb-96a0-fb3881f75a28', 'ta', 'சரியான இணைகளை தேர்ந்தெடு :
1. பினாப்தலீன் - அமில ஊடகத்தில் நிறமற்றது, கார ஊடகத்தில் இளஞ்சிவப்பு நிறத்தை உருவாக்கும்
2. மெத்தைல் ஆரஞ்சு - கார ஊடகத்தில் இளஞ்சிவப்பு நிறம், அமில ஊடகத்தில் மஞ்சள் நிறத்தை உருவாக்கும்
3. சிவப்பு லிட்மஸ் தாள் - கார ஊடகத்தில் நீல நிறமாக மாறும்
4. நீல லிட்மஸ் தாள் - கார ஊடகத்தில் சிவப்பு நிறமாக மாறும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c0213c80-419c-5084-94b7-9ccf570cb29c', '830d045f-ad45-54cb-96a0-fb3881f75a28', 'A', '1 and 2 are correct', '1 மற்றும் 2 சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('503ec995-3a86-567f-af9e-80f490cac909', '830d045f-ad45-54cb-96a0-fb3881f75a28', 'B', '1 and 3 are correct', '1 மற்றும் 3 சரியானது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2cc27e63-4b26-5859-82b6-781ac60ec161', '830d045f-ad45-54cb-96a0-fb3881f75a28', 'C', '2 and 3 are correct', '2 மற்றும் 3 சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f66a865d-6fdd-529e-8e20-b6c10688eacd', '830d045f-ad45-54cb-96a0-fb3881f75a28', 'D', '3 and 4 are correct', '3 மற்றும் 4 சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4f0f1ece-2ebc-5cba-bf7b-b9fbc381ac2c', '830d045f-ad45-54cb-96a0-fb3881f75a28', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3851a371-747f-5246-ad6c-14d17b61fea2', '830d045f-ad45-54cb-96a0-fb3881f75a28', 'B', '', '', 'Standard 10 Science, Carbon and its Compounds, Topic: Ethanol and Ethanoic Acid', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '830d045f-ad45-54cb-96a0-fb3881f75a28', id, true, 1.0
FROM topics WHERE title_en = 'Ethanol and Ethanoic Acid' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('95009945-43ee-5832-9c9c-5249599e3339', 'TNPSC_G4_2024_0153', 153, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('520d508b-88d8-5801-a401-8ece97bd555f', '95009945-43ee-5832-9c9c-5249599e3339', 'en', 'A fungus causing disease in plants is reported recently to cause infection in man is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('75c8abb2-bab4-5603-8caa-c53f0b1984e3', '95009945-43ee-5832-9c9c-5249599e3339', 'ta', 'அண்மையில் தாவரங்களில் நோய் ஏற்படுத்தும் பூஞ்சையானது மனிதர்களைத் தாக்கி நோய்த்தொற்று ஏற்படுத்தியதாக தெரியவந்துள்ள்து. இதற்கு காரணமான பூஞ்சை எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9727a53e-dff9-5e82-a706-2d15e6db5b18', '95009945-43ee-5832-9c9c-5249599e3339', 'A', 'Plasmodiophora brassicae', 'பிளாஸ்மோடியோபோரா பிராசிக்கே', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('05fbcd0e-2cd3-598f-97c9-169b227a5d4c', '95009945-43ee-5832-9c9c-5249599e3339', 'B', 'Chondrostereum purpureum', 'காண்ட்ரோஸ்டீரியம் பர்பூரியம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('72d41c81-6fc1-5774-8319-1a119e7e072e', '95009945-43ee-5832-9c9c-5249599e3339', 'C', 'Taphrina deformans', 'டாப்ரினா டிபார்மன்ல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0b42ef89-b0ae-5a7c-9098-511cd4996e4d', '95009945-43ee-5832-9c9c-5249599e3339', 'D', 'Puccinia graminis var-tritici', 'பக்சினியா கிராமினிஸ் வார்-டிரிட்டிசை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7dd2deba-0042-5a0e-8cea-e8ea5741e7bc', '95009945-43ee-5832-9c9c-5249599e3339', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('fda7dcf5-485c-5f71-8d72-b2f8ab58560a', '95009945-43ee-5832-9c9c-5249599e3339', 'B', '', '', 'Standard 10 Science, Reproduction in Plants and Animals, Topic: Vegetative and Sexual Reproduction in Plants', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '95009945-43ee-5832-9c9c-5249599e3339', id, true, 1.0
FROM topics WHERE title_en = 'Vegetative and Sexual Reproduction in Plants' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('efc258a0-efdc-5f89-87c9-f05c4f610f86', 'TNPSC_G4_2024_0154', 154, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8372c31c-46ad-52bb-bc51-505c08efc9f7', 'efc258a0-efdc-5f89-87c9-f05c4f610f86', 'en', 'Which one of the state has swamp deer as its state animal?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e7f87f0e-8280-54b7-a0b8-aa376881ab59', 'efc258a0-efdc-5f89-87c9-f05c4f610f86', 'ta', 'பின்வருவனவற்றில் எந்த மாநிலம் சதுப்புநில மானை மாநில விலங்காக கொண்டுள்ளது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e1eaad8d-0668-52a3-b95f-a3d16f830481', 'efc258a0-efdc-5f89-87c9-f05c4f610f86', 'A', 'Kerala', 'கேரளா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('68950bb1-5b42-5754-bcef-0292b648c990', 'efc258a0-efdc-5f89-87c9-f05c4f610f86', 'B', 'Nagaland', 'நாகலாந்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('17abc186-9d0c-560c-8f2f-c465581e2597', 'efc258a0-efdc-5f89-87c9-f05c4f610f86', 'C', 'Haryana', 'ஹரியாணா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b4c8c07-a340-5c1d-8e82-f98cd831b20d', 'efc258a0-efdc-5f89-87c9-f05c4f610f86', 'D', 'Maharashtra', 'மகாராஷ்டிரா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('045c3d11-1b1d-5e71-8e75-9acbe82ca59f', 'efc258a0-efdc-5f89-87c9-f05c4f610f86', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e7d5feeb-c2a4-5a70-bd5b-25fe9122cf1f', 'efc258a0-efdc-5f89-87c9-f05c4f610f86', 'ALL', '', '', 'Standard 10 Science, Plant and Animal Hormones, Topic: Plant Hormones (Auxins, Gibberellins, Cytokinins)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'efc258a0-efdc-5f89-87c9-f05c4f610f86', id, true, 1.0
FROM topics WHERE title_en = 'Plant Hormones (Auxins, Gibberellins, Cytokinins)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8bd62a83-05b7-5dd0-92e0-4dea6fd6b7b6', 'TNPSC_G4_2024_0155', 155, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2fc978cc-e186-5b18-9e0a-a55318ce4de9', '8bd62a83-05b7-5dd0-92e0-4dea6fd6b7b6', 'en', 'In which country the 49th G7 summit (2023) was held?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b07292ad-08cd-5074-9d87-dcbd3c4148c3', '8bd62a83-05b7-5dd0-92e0-4dea6fd6b7b6', 'ta', 'எந்த நாட்டில் (2023ஆம் ஆண்டு) 49-வது G7 உச்சி மாநாடு நடைபெற்றது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('da394960-58af-5598-9cbe-06686e44d3bd', '8bd62a83-05b7-5dd0-92e0-4dea6fd6b7b6', 'A', 'USA', 'அமெரிக்கா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a19f0481-d053-5a4f-acbc-952de17bcead', '8bd62a83-05b7-5dd0-92e0-4dea6fd6b7b6', 'B', 'South Africa', 'தென்ஆப்பிரிக்கா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b5299093-6feb-52d6-9f2a-39fbe8a47cbe', '8bd62a83-05b7-5dd0-92e0-4dea6fd6b7b6', 'C', 'Brazil', 'பிரேசில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('50bb4fbb-e851-5953-94fa-a214e3a69219', '8bd62a83-05b7-5dd0-92e0-4dea6fd6b7b6', 'D', 'Japan', 'ஜப்பான்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2e726945-9e9f-5da5-bf61-1a7ccb936c41', '8bd62a83-05b7-5dd0-92e0-4dea6fd6b7b6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('35d9fe73-b573-536e-9ddf-b091c61801bb', '8bd62a83-05b7-5dd0-92e0-4dea6fd6b7b6', 'D', '', '', 'Standard 10 Current Affairs, Current Affairs, Topic: National & International Events', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8bd62a83-05b7-5dd0-92e0-4dea6fd6b7b6', id, true, 1.0
FROM topics WHERE title_en = 'National & International Events' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('174b1c23-6812-5e4c-afa9-899213813bf0', 'TNPSC_G4_2024_0156', 156, 'needs_manual_review', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fb186ba6-fafe-572f-b6e0-211b30cc5fda', '174b1c23-6812-5e4c-afa9-899213813bf0', 'en', 'Choose the correct statements :
(i) The Government of India enacted Wildlife Protection Act in 1972.
(ii) Project Tiger was launched in April 1974.
(iii) The Indian Government has established 16 Biosphere Reserves.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e591e134-09b6-5281-8173-c7081097c9b6', '174b1c23-6812-5e4c-afa9-899213813bf0', 'ta', 'சரியான வாக்கியங்களைத் தேர்ந்தெடு :
(i) இந்திய அரசு 1972-இல் வனவிலங்கு பாதுகாப்புச் சட்டத்தை இயற்றியது.
(ii) புலிகள் பாதுகாப்பு திட்டம் ஏப்ரல் 1974-இல் தொடங்கப்பட்டது.
(iii) இந்திய அரசாங்கம் 16 உயிர்க்கோள காப்பகங்களை ஏற்படுத்தியுள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b61b66fd-7a82-5fea-8af2-cf8e0f5f5bf1', '174b1c23-6812-5e4c-afa9-899213813bf0', 'A', '(i) only', '(i) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d9a0fbae-5a63-547a-9e3d-7c6dc8132d8b', '174b1c23-6812-5e4c-afa9-899213813bf0', 'B', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aa1b9158-af40-5188-a9c0-96c3dfd3efdd', '174b1c23-6812-5e4c-afa9-899213813bf0', 'C', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('10d241cd-b86d-5032-8e6f-d6b9c81fc456', '174b1c23-6812-5e4c-afa9-899213813bf0', 'D', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eb47554d-2958-5db8-895b-7baa6343b5a9', '174b1c23-6812-5e4c-afa9-899213813bf0', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a8edba0c-c570-52ab-a039-7c42331fdd31', '174b1c23-6812-5e4c-afa9-899213813bf0', 'A', '', '', 'Standard 10 Science, Environmental Management, Topic: Conservation of Forests and Wildlife', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '174b1c23-6812-5e4c-afa9-899213813bf0', id, true, 1.0
FROM topics WHERE title_en = 'Conservation of Forests and Wildlife' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('74ca7b71-cc66-5cc2-816b-4a3eba180cae', 'TNPSC_G4_2024_0157', 157, 'needs_manual_review', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f07e4db1-3d8b-59b1-99c9-2ec0c4e557bd', '74ca7b71-cc66-5cc2-816b-4a3eba180cae', 'en', 'Indian Railways has introduced a cutting-edge AI based technology called ———— to prevent elephant accidents on railway tracks.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8b762a01-ec57-5a50-bb54-fcb44a37644e', '74ca7b71-cc66-5cc2-816b-4a3eba180cae', 'ta', 'தண்டவாளங்களில் யானை விபத்துக்களைத் தடுக்க இந்திய ரயில்வே ——— என்ற அதி நவீன AI தொழில்நுட்பத்துடன் இயங்கும் முறையை அறிமுகப்படுத்தியுள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b3ab425a-8569-5042-8749-432bdb84f15c', '74ca7b71-cc66-5cc2-816b-4a3eba180cae', 'A', 'Hatti port', 'ஹத்தி போர்ட்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8f854f60-bf18-55a9-9e79-63bd285a4f09', '74ca7b71-cc66-5cc2-816b-4a3eba180cae', 'B', 'Radio galaxy', 'ரேடியோ காலக்ஸி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('42837764-df5a-5a1d-b303-03026dbf43d2', '74ca7b71-cc66-5cc2-816b-4a3eba180cae', 'C', 'Gajraj Suraksha', 'கஜ்ராஜ் சுரக்ஷா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b914d4a8-0ba4-55eb-a7fc-464265a37773', '74ca7b71-cc66-5cc2-816b-4a3eba180cae', 'D', 'Geoglyph saver', 'ஜியோக்ளிப் சேவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('64b67227-e92c-5582-a78d-0a853d9a883f', '74ca7b71-cc66-5cc2-816b-4a3eba180cae', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3e491857-d1fe-54c5-8741-19d13f3ae0ef', '74ca7b71-cc66-5cc2-816b-4a3eba180cae', 'C', '', '', 'Standard 10 Science, Structural Organisation of Animals, Topic: Indian Cattle Leech', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '74ca7b71-cc66-5cc2-816b-4a3eba180cae', id, true, 1.0
FROM topics WHERE title_en = 'Indian Cattle Leech' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ff2295e5-360d-5eed-b9c7-c20e47009635', 'TNPSC_G4_2024_0158', 158, 'needs_manual_review', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0212efc1-ce7c-5f0c-ac6c-da273d7d08b7', 'ff2295e5-360d-5eed-b9c7-c20e47009635', 'en', 'Which one of the following is the wrong option for the rock-cut cave temple of Gupta period?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('305cc0cf-1c38-5c93-a26a-ec7096ab43a5', 'ff2295e5-360d-5eed-b9c7-c20e47009635', 'ta', 'கீழ்க்கண்டவற்றுள் எது குப்தர் காலத்துக் குடைவரைக் கோயில் இல்லை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31e9b787-f76e-5387-b8e1-008c2f2b4673', 'ff2295e5-360d-5eed-b9c7-c20e47009635', 'A', 'Udayagiri Cave (Odisha)', 'உதயகிரி குகை (ஒடிசா)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('26c5b8d0-2cf9-5dac-9314-c40476eb1704', 'ff2295e5-360d-5eed-b9c7-c20e47009635', 'B', 'Ajanta and Ellora Caves (Maharashtra)', 'அஜந்தா – எல்லோராவின் குகை (மகாராஷ்டிரா)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('726265e7-216c-5f25-a9f4-c11d6c475115', 'ff2295e5-360d-5eed-b9c7-c20e47009635', 'C', 'Elephanta Cave (Maharashtra)', 'எலிபண்டா குகை (மகாராஷ்டிரா)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('59d82868-9b88-59e5-aac5-530bf0328aa1', 'ff2295e5-360d-5eed-b9c7-c20e47009635', 'D', 'Bagh Cave (Madhya Pradesh)', 'பாக் குகை (மத்திய பிரதேசம்)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af0333af-1eab-5f1b-bdc5-5421d90cab91', 'ff2295e5-360d-5eed-b9c7-c20e47009635', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('623778e8-5c09-5f3a-b6a1-3c2608a65d1e', 'ff2295e5-360d-5eed-b9c7-c20e47009635', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ff2295e5-360d-5eed-b9c7-c20e47009635', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('08d96eb4-3de6-53a9-9faa-cb7475fe5c23', 'TNPSC_G4_2024_0159', 159, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('821d8dad-0ad6-5b35-8ba2-2bc35284cb5c', '08d96eb4-3de6-53a9-9faa-cb7475fe5c23', 'en', 'started a mass Raksha Bandan festival during Partition of Bengal.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b1b573fc-7889-50ba-af4c-59c1450f1b36', '08d96eb4-3de6-53a9-9faa-cb7475fe5c23', 'ta', 'வங்கப் பிரிவினையின் போது ரக்ஷாபந்தன் விழாவை பெருமளவில் மக்கள் பங்கேற்பை தொடக்கி வைத்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1509a31-949e-5746-b550-d05feebd02f4', '08d96eb4-3de6-53a9-9faa-cb7475fe5c23', 'A', 'M.K. Gandhi', 'M.K. காந்தி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4479f3d6-1211-59ba-a9a0-594260e02e79', '08d96eb4-3de6-53a9-9faa-cb7475fe5c23', 'B', 'Jawaharlal Nehru', 'ஜவஹர்லால் நேரு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('524d6d9a-f8c0-5a63-9414-4c4dfac16d36', '08d96eb4-3de6-53a9-9faa-cb7475fe5c23', 'C', 'Surendranath Banerjee', 'சுரேந்திரநாத் பானர்ஜி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3fdce6c8-12b8-5efb-9d20-eb904a0a658d', '08d96eb4-3de6-53a9-9faa-cb7475fe5c23', 'D', 'Rabindranath Tagore', 'ரவீந்திரநாத் தாகூர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4cd7cc64-ecbb-5540-8537-bd2fbe4f2e04', '08d96eb4-3de6-53a9-9faa-cb7475fe5c23', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d57ea728-c821-568e-b415-045b64402dd4', '08d96eb4-3de6-53a9-9faa-cb7475fe5c23', 'D', '', '', 'Standard 10 Science, Atoms and Molecules, Topic: Relative Atomic Mass', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '08d96eb4-3de6-53a9-9faa-cb7475fe5c23', id, true, 1.0
FROM topics WHERE title_en = 'Relative Atomic Mass' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('efb5723a-9b8b-5692-a888-81002ac6318b', 'TNPSC_G4_2024_0160', 160, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c60a0647-a177-5349-94ff-4f36c0c0100d', 'efb5723a-9b8b-5692-a888-81002ac6318b', 'en', 'A king who emerged victorious in all his expeditions and engraved the title Second Alexander on his coins')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4c9d6b48-9301-566d-81bb-746e9b79c46e', 'efb5723a-9b8b-5692-a888-81002ac6318b', 'ta', 'தான் பெற்ற வெற்றிகளை நினைவு கூறும் வகையில் தன் நாணயங்களில் தன்னுடைய பெயரை இரண்டாம் அலெக்சாண்டர் என்று பொறித்துக் கொண்ட அரசர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97416bcb-1c6a-56bc-8b07-86da86be82b9', 'efb5723a-9b8b-5692-a888-81002ac6318b', 'A', 'Bahman Shah', 'பாமன் ஷா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a3c57ba3-d112-5578-b7a8-c3bc0cd8b84a', 'efb5723a-9b8b-5692-a888-81002ac6318b', 'B', 'Mohammed Gawan', 'முகமது கவான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4d6ef421-548f-58ed-8f1c-c6de96a07ed2', 'efb5723a-9b8b-5692-a888-81002ac6318b', 'C', 'Krishnadevaraya', 'கிருஷ்ணதேவராயர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4d274941-f82d-5934-b407-5c0c89849afd', 'efb5723a-9b8b-5692-a888-81002ac6318b', 'D', 'Samudragupta', 'சமுத்திர குப்தர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('38495dfc-60bd-5820-9f5b-14ecb7203131', 'efb5723a-9b8b-5692-a888-81002ac6318b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('66123322-4287-51aa-a322-cb3324323faf', 'efb5723a-9b8b-5692-a888-81002ac6318b', 'A', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'efb5723a-9b8b-5692-a888-81002ac6318b', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('19ff6b91-1c49-5419-9065-0c273648476c', 'TNPSC_G4_2024_0161', 161, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6e5f2d0e-5312-57d6-9255-25e86f82ff92', '19ff6b91-1c49-5419-9065-0c273648476c', 'en', 'Which among the following inscriptions mention the trade contacts between Mesopotamia and Harappan civilisation?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('eadc767c-b128-513c-b8d4-ccd3d864ea9a', '19ff6b91-1c49-5419-9065-0c273648476c', 'ta', 'கீழே கொடுக்கப்பட்டுள்ள எந்த கல்வெட்டுக் குறிப்புகள் மெசபடோமியாவுக்கும், ஹரப்பாவுக்கும் இடையேயான வணிகத் தொடர்புகளைக் குறிப்பிடுகின்றன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc2979df-c1c9-5162-8fb2-e7bc4ec3dfc0', '19ff6b91-1c49-5419-9065-0c273648476c', 'A', 'Devanagiri', 'தேவதநாகரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88a46e5e-6e6a-53a0-8fa8-bfeadc645b12', '19ff6b91-1c49-5419-9065-0c273648476c', 'B', 'Kharoshti', 'கரோஷ்டி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fcdb556d-1da7-557f-9fab-6c1c271707a3', '19ff6b91-1c49-5419-9065-0c273648476c', 'C', 'Cuneiform', 'கியூனிபார்ம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f5c04b61-dd84-55e2-82c3-ca097c9668ed', '19ff6b91-1c49-5419-9065-0c273648476c', 'D', 'Hieroglyphics', 'ஹைரோக்ளைபிக்ஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c4e4f0be-c5bb-5d7a-8826-9ad84b69382c', '19ff6b91-1c49-5419-9065-0c273648476c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ebec1cd6-b9aa-52b0-8df8-3c4842c17fe2', '19ff6b91-1c49-5419-9065-0c273648476c', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '19ff6b91-1c49-5419-9065-0c273648476c', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('559e58e0-3030-5abf-81a5-97f89a167fac', 'TNPSC_G4_2024_0162', 162, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0650a172-821e-5ff6-b244-713f3954d9a2', '559e58e0-3030-5abf-81a5-97f89a167fac', 'en', 'Which of the following statements are true about Directive Principles of state policy?
(i) Article 36 to 51 deals with directive principles of state policy.
(ii) Dr. B.R. Ambedkar described it as "novel features" of the Indian Constitution.
(iii) These principles are enforceable by the courts.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9c3c0910-89e5-538b-a635-7c6418a57988', '559e58e0-3030-5abf-81a5-97f89a167fac', 'ta', 'கீழ்க்காணும் கூற்றுகளில் அரசு நெறிமுறைப்படுத்தும் கோட்பாடுகளை பற்றிய சரியான கூற்றை கண்டறிக :
(i) சட்டப்பிரிவு 36 - லிருந்து 51 வரை அரசு நெறிமுறைப்படுத்தும் கோட்பாடுகள் பற்றி கூறியுள்ளது.
(ii) டாக்டர் B.R. அம்பேத்கர் இதனை இந்திய அரசியலமைப்பின் புதுமையான சிறப்புட்சம் என விவரிக்கிறார்.
(iii) இந்த கொள்கைகளை நீதிமன்றத்தால் வலுக்கட்டாயமாக செயல்படுத்த முடியும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af7260f7-b71e-5edc-9431-5d6a18371ff3', '559e58e0-3030-5abf-81a5-97f89a167fac', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7885c8fd-c099-5007-b974-9b25b79dde0f', '559e58e0-3030-5abf-81a5-97f89a167fac', 'B', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('372177c1-6a39-53b0-a4be-4b081dbca594', '559e58e0-3030-5abf-81a5-97f89a167fac', 'C', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7e7e904a-5df4-5a84-bbe6-2de7d318134b', '559e58e0-3030-5abf-81a5-97f89a167fac', 'D', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bb8ca541-72ec-5838-8c3b-a316a8a492d4', '559e58e0-3030-5abf-81a5-97f89a167fac', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5d6c4a7b-f250-508b-8269-8b5beb2d37b1', '559e58e0-3030-5abf-81a5-97f89a167fac', 'C', '', '', 'Standard 10 Science, Structural Organisation of Animals, Topic: Indian Cattle Leech', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '559e58e0-3030-5abf-81a5-97f89a167fac', id, true, 1.0
FROM topics WHERE title_en = 'Indian Cattle Leech' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0685e25a-df81-591c-9dc1-8ca393d5bb2e', 'TNPSC_G4_2024_0163', 163, 'needs_manual_review', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('56e238cf-6665-5885-90c0-1dd77c99b375', '0685e25a-df81-591c-9dc1-8ca393d5bb2e', 'en', 'Arrange the three tier Panchayat Raj system as per the constitutional provisions.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1b814290-724b-5859-a4ad-a0c5b2588bb1', '0685e25a-df81-591c-9dc1-8ca393d5bb2e', 'ta', 'அரசமைப்புச் சட்டத்தின் படி மூன்று அடுக்குகளை கொண்ட பஞ்சாயத்து ராஜ் அமைப்பினை பொருத்துக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c61e9839-9b46-52ce-be46-f43096105382', '0685e25a-df81-591c-9dc1-8ca393d5bb2e', 'A', 'Village Panchayat – Intermediate Panchayat – District Panchayat', 'கிராமப் பஞ்சாயத்து - இடைநிலைப் பஞ்சாயத்து - மாவட்டப் பஞ்சாயத்து', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c0f94600-5847-52b9-bfa4-981d77a82c6f', '0685e25a-df81-591c-9dc1-8ca393d5bb2e', 'B', 'Panchayat Union – District Panchayat – Village Panchayat', 'ஊராட்சி ஒன்றியம் - மாவட்டப் பஞ்சாயத்து - கிராமப் பஞ்சாயத்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a87bcf95-6ebc-5318-a7ba-3c871f113682', '0685e25a-df81-591c-9dc1-8ca393d5bb2e', 'C', 'District Panchayat – Village Panchayat – Intermediate Panchayat', 'மாவட்டப் பஞ்சாயத்து - கிராமப் பஞ்சாயத்து - இடைநிலைப் பஞ்சாயத்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ff291bdd-0376-595f-8185-1d717cca24f5', '0685e25a-df81-591c-9dc1-8ca393d5bb2e', 'D', 'Village Panchayat – Town Panchayat – District Panchayat', 'கிராமப் பஞ்சாயத்து - நகர்ப் பஞ்சாயத்து - மாவட்டப் பஞ்சாயத்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('db3617e1-cda1-566b-b168-e7c4262950f0', '0685e25a-df81-591c-9dc1-8ca393d5bb2e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0c12dd0f-cc31-593f-9fb4-e0b403bb4a19', '0685e25a-df81-591c-9dc1-8ca393d5bb2e', 'A', '', '', 'Standard 10 Science, Nervous System, Topic: Structure of Neuron', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0685e25a-df81-591c-9dc1-8ca393d5bb2e', id, true, 1.0
FROM topics WHERE title_en = 'Structure of Neuron' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('aa9dba7d-4e81-5dca-9e6b-88f22e25fbd8', 'TNPSC_G4_2024_0164', 164, 'needs_manual_review', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2b4a0fda-501f-558a-848f-bea1757abd6b', 'aa9dba7d-4e81-5dca-9e6b-88f22e25fbd8', 'en', 'Assertion [A] : Article 249 of the constitution enables the Parliament to transfer a subject from the state list to the union list.
Reason [R] : It is for the purpose of legislation by parliament on grounds of national interest')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('514d5f2a-916a-5f9a-ae6f-d24a6ff8ec31', 'aa9dba7d-4e81-5dca-9e6b-88f22e25fbd8', 'ta', 'கூற்று [A] : அரசமைப்பின் 249-வது உறுப்பின்படி ஒரு அதிகாரத்தை மாநில பட்டியலிலிருந்து மத்திய பட்டியலுக்கு நாடாளுமன்றத்தால் மாற்ற முடியும்.
காரணம் [R] : தேசிய நலன் கருதி நாடாளுமன்றம் இம்மாற்றத்தை செய்யலாம்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('71f1adf9-5726-50af-a562-420025da8c29', 'aa9dba7d-4e81-5dca-9e6b-88f22e25fbd8', 'A', '[A] is true, but [R] is false', '[A] சரி, ஆனால் [R] தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4c3aae11-9730-586b-9f91-fc5004fe2cb1', 'aa9dba7d-4e81-5dca-9e6b-88f22e25fbd8', 'B', 'Both [A] and [R] are true; and [R] is the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி; மேலும் [R] என்பது [A]விற்கு சரியான விளக்கமாகும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('73c8d602-ffa1-5bae-9687-44581325221e', 'aa9dba7d-4e81-5dca-9e6b-88f22e25fbd8', 'C', '[A] is false, but [R] is true', '[A] தவறு, ஆனால் [R] சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e9880c2e-76aa-56ce-ad5f-7aae324d7e3a', 'aa9dba7d-4e81-5dca-9e6b-88f22e25fbd8', 'D', 'Both [A] and [R] are true; but [R] is not the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி; ஆனால் [R] என்பது [A]விற்கு சரியான விளக்கமல்ல', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('487fd83b-9122-5815-8dcb-d841ff1d8c46', 'aa9dba7d-4e81-5dca-9e6b-88f22e25fbd8', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('27886dc0-3d69-5b31-adea-c65a5d43157c', 'aa9dba7d-4e81-5dca-9e6b-88f22e25fbd8', 'B', '', '', 'Standard 10 Aptitude and Mental Ability, Aptitude and Mental Ability, Topic: Simplification, Percentage, Ratio, LCM & HCF', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'aa9dba7d-4e81-5dca-9e6b-88f22e25fbd8', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage, Ratio, LCM & HCF' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('de439fe0-f087-5b08-889a-f495999ea684', 'TNPSC_G4_2024_0165', 165, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('032b8c3b-a9de-59ff-b5ea-c565a57ec905', 'de439fe0-f087-5b08-889a-f495999ea684', 'en', 'Which day is celebrated as overseas Indian''s day?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ae3b284b-9661-5990-9699-16d9ea42e4f2', 'de439fe0-f087-5b08-889a-f495999ea684', 'ta', 'வெளிநாடு வாழ் இந்தியர்கள் தினம்'' எந்த நாளில் கொண்டாடப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7525dab4-2675-558c-9b6f-0902e2451ac6', 'de439fe0-f087-5b08-889a-f495999ea684', 'A', 'November-9', 'நவம்பர்-9', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('226cd84e-1ba8-5400-942a-4ecc5649c203', 'de439fe0-f087-5b08-889a-f495999ea684', 'B', 'December-9', 'டிசம்பர்-9', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('946c84a6-a5cd-51c4-8e09-41e104594abc', 'de439fe0-f087-5b08-889a-f495999ea684', 'C', 'January-9', 'ஜனவரி-9', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3d9e2d00-d30d-583e-b55a-7c1486bd0c48', 'de439fe0-f087-5b08-889a-f495999ea684', 'D', 'February-9', 'பிப்ரவரி-9', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('52ebb8ea-a524-51c5-a515-d1c390555ceb', 'de439fe0-f087-5b08-889a-f495999ea684', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2ec02daa-3633-5dd8-aeec-f86ca66cbbf4', 'de439fe0-f087-5b08-889a-f495999ea684', 'C', '', '', 'Standard 10 Science, Structural Organisation of Animals, Topic: Indian Cattle Leech', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'de439fe0-f087-5b08-889a-f495999ea684', id, true, 1.0
FROM topics WHERE title_en = 'Indian Cattle Leech' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3e9c63dc-d0de-55b8-bdb5-444d0c8f923d', 'TNPSC_G4_2024_0166', 166, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f8d3cc42-0853-5f2c-8c98-7198f5a3b848', '3e9c63dc-d0de-55b8-bdb5-444d0c8f923d', 'en', 'Who is considered to be the Architect of the Constitution of India?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dfe2898b-2b00-59ee-a9ff-717ed9cf8606', '3e9c63dc-d0de-55b8-bdb5-444d0c8f923d', 'ta', 'யார் இந்திய அரசியலமைப்பின் சிற்பி எனக் கருதப்படுகிறார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a20cfac7-ce3c-5583-b5f1-81ef44225aa6', '3e9c63dc-d0de-55b8-bdb5-444d0c8f923d', 'A', 'Dr. B.R. Ambedkar', 'டாக்டர். பி.ஆர். அம்பேத்கர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a8d96a77-b909-5283-83e3-687f5d2ee5e0', '3e9c63dc-d0de-55b8-bdb5-444d0c8f923d', 'B', 'Dr. Rajendra Prasad', 'டாக்டர். இராஜேந்திர பிரசாத்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0b2eb3a8-e3be-5196-8409-82b857b17ee5', '3e9c63dc-d0de-55b8-bdb5-444d0c8f923d', 'C', 'H.C. Mukherjee', 'எச்.சி. முகர்ஜி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('25e7f54d-eae0-54af-838e-c5ef62e6ae40', '3e9c63dc-d0de-55b8-bdb5-444d0c8f923d', 'D', 'V.T. Krishnamachari', 'வி.டி. கிருஷ்மாச்சாரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6a154bac-f616-5af9-81f3-0a2239bfb722', '3e9c63dc-d0de-55b8-bdb5-444d0c8f923d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('19f904db-cb64-5a10-9113-c5e645d7d3f9', '3e9c63dc-d0de-55b8-bdb5-444d0c8f923d', 'A', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3e9c63dc-d0de-55b8-bdb5-444d0c8f923d', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7b182cd7-7650-50e8-9cf5-554eaec05377', 'TNPSC_G4_2024_0167', 167, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('85f84851-592b-5717-9dae-80e3d4536d01', '7b182cd7-7650-50e8-9cf5-554eaec05377', 'en', 'The first modernised Jute Industrial Unit was established at ________ in West Bengal in 1855.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d9430f3a-65d5-5cbe-9d02-6a66da34674b', '7b182cd7-7650-50e8-9cf5-554eaec05377', 'ta', '1855-ல் மேற்கு வங்க மாநிலத்தில்ள்ள ________ என்னும் ஊரில் நவீனமயமாக்கப்பட்ட சணல் தொழிற்சாலை முதல் முறையாக உருவாக்கப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('268ba3c2-39f7-5b07-95ea-8a1c1941ad77', '7b182cd7-7650-50e8-9cf5-554eaec05377', 'A', 'Burnpur', 'பார்ன்பூர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6e862ccb-5ae0-59ed-8b48-acdf32ced96e', '7b182cd7-7650-50e8-9cf5-554eaec05377', 'B', 'Serampur', 'செராம்பூர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('03b89e05-058f-52df-ba90-d3250ac701a9', '7b182cd7-7650-50e8-9cf5-554eaec05377', 'C', 'Cloaster', 'குளோஸ்ட்டர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('58fdbf0c-46ea-5dfd-9aa7-1f319ae71d26', '7b182cd7-7650-50e8-9cf5-554eaec05377', 'D', 'Rishra', 'ரிஷ்ரா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7f54ed42-68d5-5977-bad4-b369a335a2d6', '7b182cd7-7650-50e8-9cf5-554eaec05377', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c4a21629-00b7-51e9-9ed0-56c6c9007b85', '7b182cd7-7650-50e8-9cf5-554eaec05377', 'D', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7b182cd7-7650-50e8-9cf5-554eaec05377', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f1f0caaf-717c-5c75-969b-6018ad484a29', 'TNPSC_G4_2024_0168', 168, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a6aa9ff8-45f8-5e3c-9762-340d52781cdd', 'f1f0caaf-717c-5c75-969b-6018ad484a29', 'en', 'Arrange the chronological order. Following countries got highest point in the human development index in descending order (As on 2016)
1. Norway
2. Switzerland
3. India
4. Australia')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4b15b1b2-0df8-55da-a2a4-660508d71f83', 'f1f0caaf-717c-5c75-969b-6018ad484a29', 'ta', 'மனித மேம்பாட்டுக் குறியீட்டில் அதிக புள்ளிகள் பெற்ற நாடுகளை மேலிருந்து கீழாக வரிசைப்படுத்துக. (2016 ஆம் ஆண்டின் படி)
1. நார்வே
2. ஸ்விட்சர்லாந்து
3. இந்தியா
4. ஆஸ்திரேலியா')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('70dc54e8-3f17-5e43-8591-d863fc06c462', 'f1f0caaf-717c-5c75-969b-6018ad484a29', 'A', '1 4 2 3', '1 4 2 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7d5d5efb-bee5-5092-ac3f-154b93d67d04', 'f1f0caaf-717c-5c75-969b-6018ad484a29', 'B', '4 2 1 3', '4 2 1 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b9d3adf6-366c-56db-a574-53a47f865673', 'f1f0caaf-717c-5c75-969b-6018ad484a29', 'C', '2 1 4 3', '2 1 4 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6973cfe8-e4b3-5991-8313-12ed001b94a1', 'f1f0caaf-717c-5c75-969b-6018ad484a29', 'D', '2 1 3 4', '2 1 3 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6246d075-b628-5268-8ae5-a6fd1bd94646', 'f1f0caaf-717c-5c75-969b-6018ad484a29', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2db09167-caf4-52b6-a745-27760e5ad37d', 'f1f0caaf-717c-5c75-969b-6018ad484a29', 'A', '', '', 'Standard 10 Science, Optics, Topic: Human Eye & Optical Instruments', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f1f0caaf-717c-5c75-969b-6018ad484a29', id, true, 1.0
FROM topics WHERE title_en = 'Human Eye & Optical Instruments' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b277a6a2-d384-5bba-8dda-0cf109746bde', 'TNPSC_G4_2024_0169', 169, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3ed6936a-75d5-50e5-97ec-a9dfdc4675ef', 'b277a6a2-d384-5bba-8dda-0cf109746bde', 'en', 'Which of the following is incorrectly paired?:
(i) Taxes on Agricultural income - State
(ii) Taxes on land and buildings - State
(iii) Taxes on the consumption or sale of Electricity - Centre
(iv) Land Revenue - Centre')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('15ab79be-1cc0-5e8d-a253-a3935e01a044', 'b277a6a2-d384-5bba-8dda-0cf109746bde', 'ta', 'தவறான இணையைக் கண்டுபிடி:
(i) வேளாண் வருமான வரி - மாநிலம்
(ii) நிலம் மற்றும் கட்டிடங்கள் மீதான வரி - மாநிலம்
(iii) மின்சார நுகர்வு அல்லது விற்பனைக்கான வரி - ஒன்றிய அரசு
(iv) நில வருவாய் - ஒன்றிய அரசு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7286093b-1871-5706-bf8f-bc3eefbac677', 'b277a6a2-d384-5bba-8dda-0cf109746bde', 'A', '(i) and (ii)', '(i) மற்றும் (ii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f5cd8497-c35b-50c7-a80f-375fa1839609', 'b277a6a2-d384-5bba-8dda-0cf109746bde', 'B', '(ii) and (iii)', '(ii) மற்றும் (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('faa38336-3d43-563b-af48-686915b3a61e', 'b277a6a2-d384-5bba-8dda-0cf109746bde', 'C', '(iii) and (iv)', '(iii) மற்றும் (iv)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1760ea9c-54e6-5944-8947-96a09a962b73', 'b277a6a2-d384-5bba-8dda-0cf109746bde', 'D', '(i) and (iv)', '(i) மற்றும் (iv)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b89f2c26-24c1-5786-a935-4df5e83a3912', 'b277a6a2-d384-5bba-8dda-0cf109746bde', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('85b1aeb9-ecf6-584e-822d-fa53463789f0', 'b277a6a2-d384-5bba-8dda-0cf109746bde', 'C', '', '', 'Standard 10 Science, Electricity, Topic: Electric Power', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b277a6a2-d384-5bba-8dda-0cf109746bde', id, true, 1.0
FROM topics WHERE title_en = 'Electric Power' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e7c6b5fa-9896-5b8f-906c-8d1e34aabee5', 'TNPSC_G4_2024_0170', 170, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('12739626-37c4-5ce7-83b4-efcfaafa46fb', 'e7c6b5fa-9896-5b8f-906c-8d1e34aabee5', 'en', 'The functional head of NITI Aayog')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('739d9945-bd6f-5f13-bafb-f9461e742a13', 'e7c6b5fa-9896-5b8f-906c-8d1e34aabee5', 'ta', 'நிதி ஆயோக்கின் நிர்வாக தலைவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('697a3735-63cc-543a-8621-a3fc6bba05f4', 'e7c6b5fa-9896-5b8f-906c-8d1e34aabee5', 'A', 'Chairman', 'தலைவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('317f777b-4819-57c2-9d39-11efd2165ca0', 'e7c6b5fa-9896-5b8f-906c-8d1e34aabee5', 'B', 'Ex-officio members', 'அதிகாரப்பூர்வ உறுப்பினர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('45512bc6-b78c-5d2c-804b-df2895ed1d90', 'e7c6b5fa-9896-5b8f-906c-8d1e34aabee5', 'C', 'Vice-Chairman', 'துணைத் தலைவர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a36b28eb-482a-5f3e-9191-d513f33e7487', 'e7c6b5fa-9896-5b8f-906c-8d1e34aabee5', 'D', 'President of India', 'இந்திய ஜனாதிபதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cd9f35c0-8ed9-5b6f-8bf6-54bbc1f34484', 'e7c6b5fa-9896-5b8f-906c-8d1e34aabee5', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2160214c-892c-576f-a389-d67a8d00ae09', 'e7c6b5fa-9896-5b8f-906c-8d1e34aabee5', 'C', '', '', 'Standard 10 Science, Carbon and its Compounds, Topic: Functional Groups', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e7c6b5fa-9896-5b8f-906c-8d1e34aabee5', id, true, 1.0
FROM topics WHERE title_en = 'Functional Groups' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ae155cd4-4d94-5dcc-928e-2a4016097e02', 'TNPSC_G4_2024_0171', 171, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6c3a301c-c64e-5954-83ea-9649cc5d6928', 'ae155cd4-4d94-5dcc-928e-2a4016097e02', 'en', 'A woman reformer who was instrumental in Dr. Muthulakshmi''s introduction of the Devadasi Abolition Act')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ea9ff551-845d-5701-9ec0-d3568beaf139', 'ae155cd4-4d94-5dcc-928e-2a4016097e02', 'ta', 'தேவதாசி முறை ஒழிப்பு சட்டம் கொண்டு வர டாக்டர். முத்துலட்சுமி அம்மையாருக்கு ஆணிவேராக இருந்த பெண் சீர்திருத்தவாதி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('588ae2c9-e686-5cf4-bde6-2851e08e03c2', 'ae155cd4-4d94-5dcc-928e-2a4016097e02', 'A', 'Moovalur Ramamirtham Ammaiyar', 'மூவலூர் இராமாமிர்தம் அம்மையார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5f51e955-4e70-5689-b8a4-179cc3c99136', 'ae155cd4-4d94-5dcc-928e-2a4016097e02', 'B', 'Annie Besant Ammaiyar', 'அன்னிபெசன்ட் அம்மையார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a26ec1c-86d3-5ffc-bb06-e013b632c108', 'ae155cd4-4d94-5dcc-928e-2a4016097e02', 'C', 'Dr. Dharmambal Ammaiyar', 'டாக்டர். தர்மாம்பாள் அம்மையார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e43c672-925e-59f3-81b9-c39fa48f1cad', 'ae155cd4-4d94-5dcc-928e-2a4016097e02', 'D', 'Nagammaiyar', 'நாகம்மையார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1fe0a44e-a724-5ec6-ada0-f079794eee1a', 'ae155cd4-4d94-5dcc-928e-2a4016097e02', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c2a3fd9e-868c-5abe-9125-1e25af35a430', 'ae155cd4-4d94-5dcc-928e-2a4016097e02', 'A', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ae155cd4-4d94-5dcc-928e-2a4016097e02', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bd8b9042-c4db-588f-8350-10d27b5c918b', 'TNPSC_G4_2024_0172', 172, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bdd29309-115d-551f-98ca-950a256a52f0', 'bd8b9042-c4db-588f-8350-10d27b5c918b', 'en', 'The author of the book "Why I am an Atheist"?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b836c601-3a62-5ee0-9196-5ab9935c3a54', 'bd8b9042-c4db-588f-8350-10d27b5c918b', 'ta', '"நான் ஏன் நாத்திகனாக இருக்கிறேன்"? என்ற புத்தகத்தின் ஆசிரியர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('15cbd059-a064-57b4-aa2e-e531e179f592', 'bd8b9042-c4db-588f-8350-10d27b5c918b', 'A', 'E.V.R. Periyar', 'ஈ.வே.ரா. பெரியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a152bdd0-67ea-5417-b259-bd8001c53cac', 'bd8b9042-c4db-588f-8350-10d27b5c918b', 'B', 'C.N. Annadurai', 'சி.என். அண்ணாதுரை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('559f4d83-822c-55bd-80e2-b5186af964d1', 'bd8b9042-c4db-588f-8350-10d27b5c918b', 'C', 'Bhagat Singh', 'பகத்சிங்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f0298181-32dc-54df-9ec3-8e52ec8352bb', 'bd8b9042-c4db-588f-8350-10d27b5c918b', 'D', 'Rajaguru', 'ராஜகுரு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('77eb0b4b-02bf-5224-9335-2afc808740c5', 'bd8b9042-c4db-588f-8350-10d27b5c918b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1564867d-35c8-563d-8ea4-572cbbe8d0a7', 'bd8b9042-c4db-588f-8350-10d27b5c918b', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bd8b9042-c4db-588f-8350-10d27b5c918b', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('188ec976-0927-5a02-8b70-3077f797f144', 'TNPSC_G4_2024_0173', 173, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3a2da091-fc66-519e-94c5-8bc89c942fa7', '188ec976-0927-5a02-8b70-3077f797f144', 'en', 'Name the author of book "Poverty and Un-British Rule in India".')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('091aa9be-c4cb-5089-996d-8d1d5c181d10', '188ec976-0927-5a02-8b70-3077f797f144', 'ta', '"இந்தியாவில் வறுமையும் பிரிட்டிஷ் தன்மையற்ற ஆட்சியும்" என்ற நூலின் ஆசிரியர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4b8663f5-8745-5922-aea1-a52c932ccdb4', '188ec976-0927-5a02-8b70-3077f797f144', 'A', 'Bala Gangadhar Tilak', 'பால கங்காதர திலகர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('70304c9b-02e7-5e69-8e80-9b96e9eb966f', '188ec976-0927-5a02-8b70-3077f797f144', 'B', 'Gopala Krishna Gokhale', 'கோபால கிருஷ்ண கோகலே', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d782022-ede1-55e5-9dbe-8afd40781d84', '188ec976-0927-5a02-8b70-3077f797f144', 'C', 'Dadabhai Naoroji', 'தாத்தாபாய் நௌரோஜி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('927c9fac-6683-55c0-bba4-0fa12d36f202', '188ec976-0927-5a02-8b70-3077f797f144', 'D', 'M.G. Ranade', 'எம்.ஜி. ரானடே', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bb1cd321-6f08-5018-8052-73d0b806c538', '188ec976-0927-5a02-8b70-3077f797f144', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('598e6628-4170-529a-bedb-9faa6a97b419', '188ec976-0927-5a02-8b70-3077f797f144', 'C', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '188ec976-0927-5a02-8b70-3077f797f144', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7364b6f6-9b8d-5484-a8dd-ab68e3fb939b', 'TNPSC_G4_2024_0174', 174, 'needs_manual_review', true, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3f8c073b-558b-5b6c-a2ba-3568e2b7fb4b', '7364b6f6-9b8d-5484-a8dd-ab68e3fb939b', 'en', 'Which of the following statements are true about Theeran Chinnamalai?
(i) Theeran Chinnamalai was a Palayakkarar of Kongu country who fought against the British East India Company.
(ii) He was trained by the French and Tipu.
(iii) From 1800 to July 31, 1805 (ie) the day of his hanging, Theeran Chinnamalai ceaselessly fought against the French.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('174fdaf9-8917-56df-beb5-562e4615254d', '7364b6f6-9b8d-5484-a8dd-ab68e3fb939b', 'ta', 'பின்வரும் கூற்றுகளில் தீரன் சின்னமலைப் பற்றிய சரியான கூற்று எது?
(i) தீரன் சின்னமலை ஆங்கிலேயக் கிழக்கிந்தியக் கம்பெனியை எதிர்த்துப் போரிட்ட கொங்கு நாட்டு பாளையக்காரர் ஆவார்.
(ii) இவர் பிரெஞ்சுக்காரர்களாலும், திப்புவாலும் பயிற்சி அளிக்கப்பட்ட பாளையக்காரர் ஆவார்.
(iii) 1800 லிருந்து அவர் தூக்கிலிடப்பட்ட 1805 ஜூலை 31 வரை பிரெஞ்சுக்காரர்களுக்கு எதிராகப் போராடினார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c05efd6d-42c1-56e8-a707-72d2cd46fff8', '7364b6f6-9b8d-5484-a8dd-ab68e3fb939b', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b17fc60-028c-5c6a-9c00-2cec004e43d4', '7364b6f6-9b8d-5484-a8dd-ab68e3fb939b', 'B', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f4260f90-55fd-5748-bba0-6126951507a9', '7364b6f6-9b8d-5484-a8dd-ab68e3fb939b', 'C', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('47be633d-db42-5b06-a87c-867e3f3c4a37', '7364b6f6-9b8d-5484-a8dd-ab68e3fb939b', 'D', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd2d11e3-ae55-5249-bc0c-2ec5dd9895cb', '7364b6f6-9b8d-5484-a8dd-ab68e3fb939b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d3b70da8-cac9-50b4-9c5d-61319f78cf18', '7364b6f6-9b8d-5484-a8dd-ab68e3fb939b', 'C', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7364b6f6-9b8d-5484-a8dd-ab68e3fb939b', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a56fabdb-0170-5cf8-8d98-491815140b8c', 'TNPSC_G4_2024_0175', 175, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('841dd9b8-b550-5199-8abe-949b8c94551c', 'a56fabdb-0170-5cf8-8d98-491815140b8c', 'en', 'Who published the Tamil newspaper Thozhilalan (worker)?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5a01105a-a17c-56af-adb9-0eaa1ac8fcf9', 'a56fabdb-0170-5cf8-8d98-491815140b8c', 'ta', 'தொழிலாளன் (worker) என்ற தமிழ் பத்திரிக்கையை வெளியிட்டவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('11351ccd-8c5b-5a11-9ba7-e625b2e393ca', 'a56fabdb-0170-5cf8-8d98-491815140b8c', 'A', 'M. Singaravelar', 'ம. சிங்காரவேலர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f9fb995f-d8ab-5330-bd04-73beaee793e6', 'a56fabdb-0170-5cf8-8d98-491815140b8c', 'B', 'M.C. Rajah', 'எம்.சி. ராஜா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('96320e92-a1be-5b1b-a8d6-bf42256d0293', 'a56fabdb-0170-5cf8-8d98-491815140b8c', 'C', 'Rettaimalai Srinivasan', 'இரட்டைமலை சீனிவாசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2f7ca6cd-a661-5237-9191-7205ef05d8d3', 'a56fabdb-0170-5cf8-8d98-491815140b8c', 'D', 'Moovalur Ramamirtham', 'மூவலூர் இராமாமிர்தம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0a899f0e-49b6-5cda-96cf-a2dd5fbab61e', 'a56fabdb-0170-5cf8-8d98-491815140b8c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f14ecab0-25f7-5777-a54b-002b317f13c0', 'a56fabdb-0170-5cf8-8d98-491815140b8c', 'A', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a56fabdb-0170-5cf8-8d98-491815140b8c', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('71657a60-c296-5883-ab5c-79596fa7a039', 'TNPSC_G4_2024_0176', 176, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5eba6fbf-f16e-56ee-8955-94bb8fbca774', '71657a60-c296-5883-ab5c-79596fa7a039', 'en', 'The LCM of two numbers is 6 times their HCF. If the HCF is 12 and one of the numbers is 36, then find the other number.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('be4f3d57-ad7b-5703-9604-f468889f80c8', '71657a60-c296-5883-ab5c-79596fa7a039', 'ta', 'இரு எண்களின் மீ.சி.ம ஆனது மீ.பெ.கா-வின் 6 மடங்காகும். மீ.பெ.கா 12 மற்றும் ஓர் எண் 36 எனில், மற்றோர் எண்ணைக் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d2f5a6d5-2a46-5419-aa8e-c6ce2f9b0612', '71657a60-c296-5883-ab5c-79596fa7a039', 'A', '24', '24', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f8fd609a-e6c9-5ce1-b419-a6c005e704aa', '71657a60-c296-5883-ab5c-79596fa7a039', 'B', '34', '34', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8426668b-8c58-512b-917f-e766a9d13d68', '71657a60-c296-5883-ab5c-79596fa7a039', 'C', '12', '12', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0c96cc20-368d-5389-a328-a91268664450', '71657a60-c296-5883-ab5c-79596fa7a039', 'D', '6', '6', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ddbcf170-3239-5903-8815-a59d11d6ca6f', '71657a60-c296-5883-ab5c-79596fa7a039', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c98b67a5-8fdd-5eed-81b7-f04ee1d09258', '71657a60-c296-5883-ab5c-79596fa7a039', 'A', '', '', 'Standard 10 Aptitude and Mental Ability, Aptitude and Mental Ability, Topic: Simplification, Percentage, Ratio, LCM & HCF', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '71657a60-c296-5883-ab5c-79596fa7a039', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage, Ratio, LCM & HCF' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3f636766-de47-5faa-b7ce-f0b8dba874dd', 'TNPSC_G4_2024_0177', 177, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e463a781-32e4-54e1-b8b5-ec5f7de2c6be', '3f636766-de47-5faa-b7ce-f0b8dba874dd', 'en', 'Pagoda was a _________ coin of Vijayanagar descent.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c2d011a5-096b-5219-b872-0280085d32b1', '3f636766-de47-5faa-b7ce-f0b8dba874dd', 'ta', 'விஜய நகரப் பேரரசில் அறிமுகமான __________ நாணயம் பகோடா எனப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('edc9992a-eb89-5ae8-9439-270f7541aa4b', '3f636766-de47-5faa-b7ce-f0b8dba874dd', 'A', 'Silver', 'வெள்ளி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a57549b3-cf90-5577-aaf2-2f52699d01b3', '3f636766-de47-5faa-b7ce-f0b8dba874dd', 'B', 'Copper', 'செம்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bbe86ddc-3e86-57d7-8b54-f4e96a7f90e8', '3f636766-de47-5faa-b7ce-f0b8dba874dd', 'C', 'Bronze', 'வெண்கலம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7e8eba7e-5c85-556d-ae67-d36d3660bcf2', '3f636766-de47-5faa-b7ce-f0b8dba874dd', 'D', 'Gold', 'தங்கம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2135d30f-a702-53bc-aa0c-e4e4b718f4bf', '3f636766-de47-5faa-b7ce-f0b8dba874dd', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a1f71411-85cc-5735-924a-15d02e9e2bc3', '3f636766-de47-5faa-b7ce-f0b8dba874dd', 'D', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3f636766-de47-5faa-b7ce-f0b8dba874dd', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1ae86110-9417-5a87-ae38-62c47af9846f', 'TNPSC_G4_2024_0178', 178, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('01dc3161-abb7-5451-8118-a910e69a230f', '1ae86110-9417-5a87-ae38-62c47af9846f', 'en', 'Which of the following statements are true about V.O. Chidambaram Pillai?
(i) He was a follower of Gopalakrishna Gokhale.
(ii) He was known as Chekkiluththa Chemmal.
(iii) He founded the servants of India Society.
(iv) He was a lawyer.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a645ad79-8a64-5fc1-bf12-db057011bda2', '1ae86110-9417-5a87-ae38-62c47af9846f', 'ta', 'கீழ்கண்ட கூற்றுகளில் வ.உ. சிதம்பரம் பிள்ளையைப் பற்றிய சரியான வாக்கியங்கள் எவை?
(i) கோபாலகிருஷ்ண கோகலேவின் சீடர் ஆவார்.
(ii) இவர் செக்கிழுத்த செம்மல் என்று அழைக்கப்பட்டார்.
(iii) இந்திய பணியாளர் சங்கத்தை தோற்றுவித்தார்.
(iv) வழக்கறிஞர் ஆவார்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b9eff981-b10b-5cb1-9552-dfa196d1fdba', '1ae86110-9417-5a87-ae38-62c47af9846f', 'A', '(iii) and (iv) only', '(iii) மற்றும் (iv) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4bd74376-a42f-50a0-8031-9a08151abd02', '1ae86110-9417-5a87-ae38-62c47af9846f', 'B', '(ii), (iii) and (iv) only', '(ii), (iii) மற்றும் (iv) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('faa959e9-d50c-5795-8edb-a4a03dec1cdd', '1ae86110-9417-5a87-ae38-62c47af9846f', 'C', '(ii) and (iv) only', '(ii) மற்றும் (iv) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('76c70159-a8e9-5596-b574-11ef55c3fa71', '1ae86110-9417-5a87-ae38-62c47af9846f', 'D', '(i), (ii) and (iv) only', '(i), (ii) மற்றும் (iv) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('78892255-41b6-5d0c-86b5-1f31518b909c', '1ae86110-9417-5a87-ae38-62c47af9846f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b2856135-4e89-52af-9810-e76d9e933fbd', '1ae86110-9417-5a87-ae38-62c47af9846f', 'C', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1ae86110-9417-5a87-ae38-62c47af9846f', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b4231cf5-4d89-5fe6-a4e6-7859ccdb28e5', 'TNPSC_G4_2024_0179', 179, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2a754f7a-c2e4-5f27-9cd5-c7ae397c7b50', 'b4231cf5-4d89-5fe6-a4e6-7859ccdb28e5', 'en', 'The term "Satyaputra" found in the Ashokan Inscription refers to')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('89ddc61e-5fdf-50b1-bbf8-666c8b65713b', 'b4231cf5-4d89-5fe6-a4e6-7859ccdb28e5', 'ta', 'அசோகர் கல்வெட்டில் குறிப்பிடப்படும் "சத்யபுத்ரர்"')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b60d1a5f-58a6-5fef-80f4-64031bad843f', 'b4231cf5-4d89-5fe6-a4e6-7859ccdb28e5', 'A', 'Adiyaman', 'அதியமான்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4a706ddf-356c-5362-adc2-b6803b4d9788', 'b4231cf5-4d89-5fe6-a4e6-7859ccdb28e5', 'B', 'Karikalan', 'கரிகாலன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a716aaef-045a-5817-b3c1-aef776f4381d', 'b4231cf5-4d89-5fe6-a4e6-7859ccdb28e5', 'C', 'Pari', 'பாரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f1488f49-f0e2-5160-b8d2-47241a2c99a2', 'b4231cf5-4d89-5fe6-a4e6-7859ccdb28e5', 'D', 'Neduncheralathan', 'நெடுஞ்சேரலாதன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6da19979-0e0d-55b8-96dc-97a64e1427b9', 'b4231cf5-4d89-5fe6-a4e6-7859ccdb28e5', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6f7d2706-72e5-5f75-8fdc-27c1753d4ba2', 'b4231cf5-4d89-5fe6-a4e6-7859ccdb28e5', 'A', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b4231cf5-4d89-5fe6-a4e6-7859ccdb28e5', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('cdd38239-ef1f-5c33-8b74-359496145053', 'TNPSC_G4_2024_0180', 180, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4f58aa76-c691-5ff2-90b3-8f63abfb2f80', 'cdd38239-ef1f-5c33-8b74-359496145053', 'en', 'What is the meaning of the word "Extinguish" when Valluvar tries to compare lust to "Pouring Ghee to Fire"?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c8c36912-f19a-5507-b006-20abd8d5dbcd', 'cdd38239-ef1f-5c33-8b74-359496145053', 'ta', '"நெய்யால் எரிநுதுப்பேம் என்றற்றால் கௌவையால்
காமம் நுதுப்பேம் எனல்"
என்னும் குறளில் நுதுப்பேம் என்பதன் பொருள் என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2319855d-490d-5a69-a6a2-57af330a7189', 'cdd38239-ef1f-5c33-8b74-359496145053', 'A', 'Put out', 'அவித்தல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9a3f6bb8-cb37-570d-95d3-286233ba5de7', 'cdd38239-ef1f-5c33-8b74-359496145053', 'B', 'System', 'முறைமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('76a079a4-d188-5b18-9359-0eb5008e2e67', 'cdd38239-ef1f-5c33-8b74-359496145053', 'C', 'Life', 'ஆயுள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dbf3810c-4754-517b-829d-3954eeb0d8b3', 'cdd38239-ef1f-5c33-8b74-359496145053', 'D', 'Expertise', 'பயில்வுடைமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7fe6aeb2-d32a-5db9-9f32-c5cdecf8ebf1', 'cdd38239-ef1f-5c33-8b74-359496145053', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c419fad5-a3dc-5c44-915c-d857c171869c', 'cdd38239-ef1f-5c33-8b74-359496145053', 'A', '', '', 'Standard 10 Science, Nervous System, Topic: Structure of Neuron', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'cdd38239-ef1f-5c33-8b74-359496145053', id, true, 1.0
FROM topics WHERE title_en = 'Structure of Neuron' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9c10d79d-4e09-599d-a8c7-7958326a7864', 'TNPSC_G4_2024_0181', 181, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0811193b-f6a9-59ba-9156-90a25f07876a', '9c10d79d-4e09-599d-a8c7-7958326a7864', 'en', 'Which of the traits differentiates all living things from human beings as according to Thiruvalluvar?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1fcd48b9-25d6-5c10-8b80-262cd71f25ee', '9c10d79d-4e09-599d-a8c7-7958326a7864', 'ta', 'பிறப்பினால் எல்லா உயிர்களும் சமம் எனக் கருதும் வள்ளுவர் எதன் வழி அவற்றை வேறுபடுத்துகிறார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('00055d97-4284-5577-be1d-3b94887c6d10', '9c10d79d-4e09-599d-a8c7-7958326a7864', 'A', 'Actions', 'தொழில்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2bbcfaf5-d5fa-5167-8409-802c9a6d1dbf', '9c10d79d-4e09-599d-a8c7-7958326a7864', 'B', 'Foods', 'உணவு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f94351fd-12cf-57e9-9a0a-6e1b241d140d', '9c10d79d-4e09-599d-a8c7-7958326a7864', 'C', 'Dress', 'உடை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cf384c5e-3c60-531b-9e8d-5e54f0143b28', '9c10d79d-4e09-599d-a8c7-7958326a7864', 'D', 'Place', 'இடம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c6eed8c8-d3ed-5159-8588-5c16aff821fa', '9c10d79d-4e09-599d-a8c7-7958326a7864', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a093c638-06f1-556a-b8c9-94367121feb0', '9c10d79d-4e09-599d-a8c7-7958326a7864', 'A', '', '', 'Standard 10 Science, Optics, Topic: Human Eye & Optical Instruments', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9c10d79d-4e09-599d-a8c7-7958326a7864', id, true, 1.0
FROM topics WHERE title_en = 'Human Eye & Optical Instruments' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7bab9e1b-ad24-581d-89d7-fd20351a17a1', 'TNPSC_G4_2024_0182', 182, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('73b90a12-8558-51a1-a44f-a534bf885176', '7bab9e1b-ad24-581d-89d7-fd20351a17a1', 'en', 'Aksai Chin remains a disputed area between China and ___________.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ab2adffe-3f46-5eff-a16e-45bd667eae85', '7bab9e1b-ad24-581d-89d7-fd20351a17a1', 'ta', 'அக்சாய் சின் ___________ மற்றும் சீனாவிற்கு இடையே சர்ச்சைக்குரிய பகுதியாக உள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f1369dc4-3117-5b9a-9f71-0e41463273f2', '7bab9e1b-ad24-581d-89d7-fd20351a17a1', 'A', 'Bangladesh', 'வங்கதேசம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('753eea60-7f9c-5133-a184-5ed5031b6c98', '7bab9e1b-ad24-581d-89d7-fd20351a17a1', 'B', 'India', 'இந்தியா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5cec5bf7-2783-553f-844b-3b73bd15e613', '7bab9e1b-ad24-581d-89d7-fd20351a17a1', 'C', 'Nepal', 'நேபாளம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9994d7d7-05dd-5ce3-aed8-dfd22430d3a8', '7bab9e1b-ad24-581d-89d7-fd20351a17a1', 'D', 'Japan', 'ஜப்பான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('46180212-8bd4-514a-8ee9-39f6fc7fbb50', '7bab9e1b-ad24-581d-89d7-fd20351a17a1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('db484867-ec1c-5578-b02d-7fd03543efc8', '7bab9e1b-ad24-581d-89d7-fd20351a17a1', 'B', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7bab9e1b-ad24-581d-89d7-fd20351a17a1', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2acd9390-3a8b-5ac4-bec9-be9ecf0d0e39', 'TNPSC_G4_2024_0183', 183, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ae9fbe2d-51e6-549c-be96-59d45d711619', '2acd9390-3a8b-5ac4-bec9-be9ecf0d0e39', 'en', 'Assertion [A] : Cement production and consumption continue to grow despite the general recession in the economy.
Reason [R] : India is one of the largest cement producers and ranked first in the world.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ee3ee63e-d87b-5075-a841-c38feabda7d7', '2acd9390-3a8b-5ac4-bec9-be9ecf0d0e39', 'ta', 'கூற்று [A] : பொருளாதாரத்தில் பொதுவான மந்தநிலை இருந்த போதிலும் சிமெண்ட் உற்பத்தி மற்றும் நுகர்வு தொடர்ந்து வளர்ந்து வருகிறது.
காரணம் [R] : இந்தியா மிகப்பெரிய சிமெண்ட் உற்பத்தியாளர்களில் ஒன்றாகும் மற்றும் உலகில் முதல் இடத்தில் உள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('117c6c30-3b51-530c-b942-c1782b17d7c1', '2acd9390-3a8b-5ac4-bec9-be9ecf0d0e39', 'A', '[A] is true but [R] is false', '[A] சரி ஆனால் [R] தவறு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4b5424d-34b6-5b5e-a464-dd3f06ceb788', '2acd9390-3a8b-5ac4-bec9-be9ecf0d0e39', 'B', 'Both [A] and [R] are true; and [R] is the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி; மேலும் [R]-ஆனது [A]-க்கான சரியான விளக்கம் ஆகும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dcbb54f5-3e86-5172-9018-68408b586c7e', '2acd9390-3a8b-5ac4-bec9-be9ecf0d0e39', 'C', '[A] is false, [R] is true', '[A] தவறு, [R] சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('29befba9-b2a9-5e28-9a98-6bc5fb9a9578', '2acd9390-3a8b-5ac4-bec9-be9ecf0d0e39', 'D', 'Both [A] and [R] are true, but [R] is not the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி, ஆனால் [R]-ஆனது [A]-க்கான சரியான விளக்கம் அல்ல', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d258af11-9dde-50f1-bdf1-40a876090693', '2acd9390-3a8b-5ac4-bec9-be9ecf0d0e39', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ea581cf9-4d45-558d-904c-b1c573e0b160', '2acd9390-3a8b-5ac4-bec9-be9ecf0d0e39', 'A', '', '', 'Standard 10 General Knowledge, General Knowledge, Topic: Static GK', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2acd9390-3a8b-5ac4-bec9-be9ecf0d0e39', id, true, 1.0
FROM topics WHERE title_en = 'Static GK' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4e198b11-41bd-5e5e-8608-4a7f565dbe0b', 'TNPSC_G4_2024_0184', 184, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f0cf1dc1-a13d-572f-800f-cd057fb8b6b4', '4e198b11-41bd-5e5e-8608-4a7f565dbe0b', 'en', 'Tamil Nadu Government declares ________ as Education Development Day.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('175840c6-af74-5cbc-8a19-88a2fbff67c9', '4e198b11-41bd-5e5e-8608-4a7f565dbe0b', 'ta', 'தமிழக அரசு ________ ஆம் தேதியைப் கல்வி வளர்ச்சி நாளாக அறிவித்துள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('15e5f546-f8f3-5c76-a61e-095121929ee2', '4e198b11-41bd-5e5e-8608-4a7f565dbe0b', 'A', '15th February', '15 பிப்ரவரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7f490c0f-f9ca-5db5-8e6f-6efadceceee3', '4e198b11-41bd-5e5e-8608-4a7f565dbe0b', 'B', '15th June', '15 ஜூன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0089fef2-c362-5963-8080-b41e78502636', '4e198b11-41bd-5e5e-8608-4a7f565dbe0b', 'C', '15th July', '15 ஜூலை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6f8c076-3c3c-5813-8335-b1414a05854d', '4e198b11-41bd-5e5e-8608-4a7f565dbe0b', 'D', '15th November', '15 நவம்பர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a793f9ce-cabb-58b4-b302-78f9e0b36989', '4e198b11-41bd-5e5e-8608-4a7f565dbe0b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('19dd2fb4-2069-5f8b-9182-b2bbb3213856', '4e198b11-41bd-5e5e-8608-4a7f565dbe0b', 'C', '', '', 'Standard 10 Current Affairs, Current Affairs, Topic: National & International Events', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4e198b11-41bd-5e5e-8608-4a7f565dbe0b', id, true, 1.0
FROM topics WHERE title_en = 'National & International Events' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('14f9fef0-7b50-57b8-90a0-6d83cec7bd88', 'TNPSC_G4_2024_0185', 185, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3dde979c-a392-5214-ab24-87f6c23425ff', '14f9fef0-7b50-57b8-90a0-6d83cec7bd88', 'en', 'Tamil Nadu Gross State Domestic Product (GSDP) has grown at the rate of _________% for the year 2022-2023 as against India''s GDP growth rate of 7.24% during the same period.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0d93b5b1-0a55-57d8-aaf0-12e589b9743f', '14f9fef0-7b50-57b8-90a0-6d83cec7bd88', 'ta', '2022-2023 ஆம் ஆண்டிற்கான தமிழ்நாட்டின் மொத்த மாநில உள்நாட்டு உற்பத்தி (GSDP) அதே கால கட்டத்தில் இந்தியாவின் GDP வளர்ச்சி விகிதமாக 7.24%க்கு எதிராக _________% வளர்ச்சிையடைந்தது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9602c829-93b5-5ee3-9606-49d370fc9484', '14f9fef0-7b50-57b8-90a0-6d83cec7bd88', 'A', '8.10', '8.10', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('89cdcdf9-352e-5c56-8b5a-31c4a97ed44a', '14f9fef0-7b50-57b8-90a0-6d83cec7bd88', 'B', '8.12', '8.12', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('26957ec5-e148-584d-af8b-ef95fc664ad9', '14f9fef0-7b50-57b8-90a0-6d83cec7bd88', 'C', '8.15', '8.15', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e0d46d1a-a231-5cef-a3e6-ea35fa8fb763', '14f9fef0-7b50-57b8-90a0-6d83cec7bd88', 'D', '8.19', '8.19', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('278b736e-658e-54a6-9955-0b69a74b4077', '14f9fef0-7b50-57b8-90a0-6d83cec7bd88', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c4bff470-34df-5529-a62d-25d4aeb18cf0', '14f9fef0-7b50-57b8-90a0-6d83cec7bd88', 'D', '', '', 'Standard 10 Science, Types of Chemical Reactions, Topic: Rate of Reaction', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '14f9fef0-7b50-57b8-90a0-6d83cec7bd88', id, true, 1.0
FROM topics WHERE title_en = 'Rate of Reaction' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('06295c5a-8cd4-5859-82ee-34e1980433d9', 'TNPSC_G4_2024_0186', 186, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2feb4ccb-184e-5b4b-8807-bd4deff7a048', '06295c5a-8cd4-5859-82ee-34e1980433d9', 'en', 'Assertion [A] : "Mangala Malai" scheme was introduced during 2012-2013.
Reason [R] : To facilitate the orphan girls to get a suitable bridegroom.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('57b596fd-5778-5a4f-b3e9-462619f93785', '06295c5a-8cd4-5859-82ee-34e1980433d9', 'ta', 'கூற்று [A] : "மங்கள மாலை திட்டம்" 2012-2013இல் அறிமுகப்படுத்தப்பட்டது.
காரணம் [R] : அனாதை பெண்களுக்கு தகுந்த மணமகன் கிடைக்க வழிவகை செய்கிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c5da4bbb-cd05-5a90-9892-af015fcdd43f', '06295c5a-8cd4-5859-82ee-34e1980433d9', 'A', '[A] is true, [R] is false', '[A] சரி, [R] தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1c0ef77d-d07e-500e-928c-80e0fbcb3b02', '06295c5a-8cd4-5859-82ee-34e1980433d9', 'B', 'Both [A] and [R] are true, [R] is the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி, [R]-என்பது [A]-வின் சரியான விளக்கம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c57b8bb1-b477-59f1-83c6-1b9eed173829', '06295c5a-8cd4-5859-82ee-34e1980433d9', 'C', '[A] is false, [R] is true', '[A] தவறு, [R] சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7f1a8df-6b2a-50f9-9242-60157f5967af', '06295c5a-8cd4-5859-82ee-34e1980433d9', 'D', 'Both [A] and [R] are true, [R] is not the correct explanation of [A]', '[A] மற்றும் [R] இரண்டும் சரி, [R]-என்பது [A]-வின் சரியான விளக்கம் இல்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('75065c35-b215-5bfd-9b11-0c4a538239c2', '06295c5a-8cd4-5859-82ee-34e1980433d9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('78519315-731a-502b-99bd-f8e53bea0483', '06295c5a-8cd4-5859-82ee-34e1980433d9', 'B', '', '', 'Standard 10 Current Affairs, Current Affairs, Topic: National & International Events', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '06295c5a-8cd4-5859-82ee-34e1980433d9', id, true, 1.0
FROM topics WHERE title_en = 'National & International Events' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4df12ff0-0614-5e32-b3f3-2d4a1fc0be79', 'TNPSC_G4_2024_0187', 187, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0e5218d4-e5ff-5351-9c7c-95979252b82c', '4df12ff0-0614-5e32-b3f3-2d4a1fc0be79', 'en', 'Who said "Better Bullock carts and freedom than a train deluxe with subjection"?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('901565dc-260e-595d-860c-483b9ac077cb', '4df12ff0-0614-5e32-b3f3-2d4a1fc0be79', 'ta', 'அதிநவீன வசதிகளுடன் கூடிய ரயிலில் அடிமைகளாக இருப்பதை விட சுதந்திரத்துடன் கூடிய மாட்டு வண்டியே சிறந்தது எனக் கூறியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('34d6b75b-fb61-5fe3-9262-028795192ad9', '4df12ff0-0614-5e32-b3f3-2d4a1fc0be79', 'A', 'M. Veeraraghavachari', 'M. வீரராகவாச்சாரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b191d25f-8726-5207-a31b-20382fdac4e8', '4df12ff0-0614-5e32-b3f3-2d4a1fc0be79', 'B', 'B.P. Wadia', 'B.P. வாடியா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d5cd3746-5a2f-5b3f-8c03-d84395037034', '4df12ff0-0614-5e32-b3f3-2d4a1fc0be79', 'C', 'G.S. Arundale', 'G.S. அருண்டேல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e1670bd1-2f59-51c2-865d-7c45d22021a6', '4df12ff0-0614-5e32-b3f3-2d4a1fc0be79', 'D', 'Annie Besant', 'அன்னிபெசன்ட்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('383e79c3-6c6e-5835-85f7-493ff1b9157a', '4df12ff0-0614-5e32-b3f3-2d4a1fc0be79', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('66a68049-46a6-545b-9e48-0894d82fcfa2', '4df12ff0-0614-5e32-b3f3-2d4a1fc0be79', 'D', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4df12ff0-0614-5e32-b3f3-2d4a1fc0be79', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b6ee8605-2cf2-5671-a3ec-35abe7b607e3', 'TNPSC_G4_2024_0188', 188, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b283023b-cec4-5ae2-84f7-936083527f0c', 'b6ee8605-2cf2-5671-a3ec-35abe7b607e3', 'en', 'The H.C.F. of two numbers is 11 and their L.C.M is 693. If one of the number is 77, find the other')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7e1cd53f-6184-588d-86d3-41e1c0a2d7b2', 'b6ee8605-2cf2-5671-a3ec-35abe7b607e3', 'ta', 'இரு எண்களின் மீ.பொ.வ 11 மற்றும் அவற்றின் மீ.சி.ம. 693. ஓர் எண் 77 எனில் மற்றொரு எண் என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('00270dd1-81e3-515a-929a-45161cd3e125', 'b6ee8605-2cf2-5671-a3ec-35abe7b607e3', 'A', '79', '79', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c45bb5cf-64b6-5b51-8faa-a1979d248316', 'b6ee8605-2cf2-5671-a3ec-35abe7b607e3', 'B', '88', '88', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8ae6733a-8ea7-5be3-9cd4-6ff931bc886f', 'b6ee8605-2cf2-5671-a3ec-35abe7b607e3', 'C', '99', '99', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1effd924-1b46-576f-8bc5-b595db417801', 'b6ee8605-2cf2-5671-a3ec-35abe7b607e3', 'D', '77', '77', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5f0ec38d-db29-5771-b98a-6b5941e0f861', 'b6ee8605-2cf2-5671-a3ec-35abe7b607e3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('764f071f-16c2-5db5-91e8-fac493a6fa13', 'b6ee8605-2cf2-5671-a3ec-35abe7b607e3', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b6ee8605-2cf2-5671-a3ec-35abe7b607e3', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1fc285a1-b8c3-51aa-8a77-49a225b8dd62', 'TNPSC_G4_2024_0189', 189, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1c21737c-1094-5ff0-8ffc-6910402ef9e1', '1fc285a1-b8c3-51aa-8a77-49a225b8dd62', 'en', 'A merchant has 120 ltrs and 180 ltrs of two kinds of oil. He wants to sell oil by filling the two kinds of oil in tins of equal volumes. What is the greatest capacity of such a tin?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b95f6bd9-1ca4-5d80-9e15-8f3a3efd58d6', '1fc285a1-b8c3-51aa-8a77-49a225b8dd62', 'ta', 'வியாபாரி ஒருவர் இரண்டு வகையான எண்ணெய்களை முறையே 120 லி, 180 லி என இரு கலங்களில் வைத்துள்ளார். சம அளவு கொண்ட கலனில் அந்த இரண்டு எண்ணெய்களை நிரப்பி விற்க விரும்பினார். கலன் கொள்ளும் அதிகபட்ச கொள்ளளவு என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c9bab617-2d25-577c-a6d1-048406d2edb0', '1fc285a1-b8c3-51aa-8a77-49a225b8dd62', 'A', '10 ltrs', '10 லி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c5f0e245-84d9-5ffc-a7ce-9e9ea578e215', '1fc285a1-b8c3-51aa-8a77-49a225b8dd62', 'B', '30 ltrs', '30 லி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82393c47-428e-5b3a-a6c9-d4e413dd3169', '1fc285a1-b8c3-51aa-8a77-49a225b8dd62', 'C', '60 ltrs', '60 லி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6ac1219-e140-5400-b313-9e6edc23268b', '1fc285a1-b8c3-51aa-8a77-49a225b8dd62', 'D', '90 ltrs', '90 லி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8b75861a-5f85-5243-a27d-9b7ab85af61e', '1fc285a1-b8c3-51aa-8a77-49a225b8dd62', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1daf9b8f-8e25-5e60-80fa-c152df98da05', '1fc285a1-b8c3-51aa-8a77-49a225b8dd62', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1fc285a1-b8c3-51aa-8a77-49a225b8dd62', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('33689b86-94d7-54b0-be10-e06735cfbddf', 'TNPSC_G4_2024_0190', 190, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b9d80279-660e-56c0-a7c2-91c2d48cee63', '33689b86-94d7-54b0-be10-e06735cfbddf', 'en', 'If 1³ + 2³ + 3³ + ... + K³ = 72900 then find 1 + 2 + 3 + ... + K.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c95cffe4-ef3d-59f0-bc19-d24852247e2d', '33689b86-94d7-54b0-be10-e06735cfbddf', 'ta', '1³ + 2³ + 3³ + ... + K³ = 72900 எனில், 1 + 2 + 3 + ... + K யின் மதிப்பு காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a31515bc-635b-5d39-9a9e-c5bc28f7304d', '33689b86-94d7-54b0-be10-e06735cfbddf', 'A', '220', '220', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('701fcdbd-c89b-5ad3-9e0b-2da2434fdca9', '33689b86-94d7-54b0-be10-e06735cfbddf', 'B', '370', '370', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('945786f9-687f-5d33-9f52-54426d237ab3', '33689b86-94d7-54b0-be10-e06735cfbddf', 'C', '270', '270', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a029e454-60b5-5056-8ddd-bf09f11445c4', '33689b86-94d7-54b0-be10-e06735cfbddf', 'D', '170', '170', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('670a090e-b090-5f32-ba5f-3a453d395438', '33689b86-94d7-54b0-be10-e06735cfbddf', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2746f6bc-d8cf-5149-a11c-b8b116f25cfa', '33689b86-94d7-54b0-be10-e06735cfbddf', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '33689b86-94d7-54b0-be10-e06735cfbddf', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ad2d6931-99f3-5b9c-a9fc-70ddf24a9729', 'TNPSC_G4_2024_0191', 191, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('efa51be4-8774-5d62-8b18-3e0e6b8cd2d0', 'ad2d6931-99f3-5b9c-a9fc-70ddf24a9729', 'en', 'In the series 2, 3, 5, 9, x, 33, y, ..... what is the value of x + y?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f987f822-4131-576c-8a5a-730a7db45e59', 'ad2d6931-99f3-5b9c-a9fc-70ddf24a9729', 'ta', '2, 3, 5, 9, x, 33, y, ..... என்ற தொடரில் x + y ன் மதிப்பு என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('db5ff8c2-b078-51bf-8d93-748622bcba11', 'ad2d6931-99f3-5b9c-a9fc-70ddf24a9729', 'A', '65', '65', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1a9a1a9c-b9ce-53cd-a46c-48bd900fb0cc', 'ad2d6931-99f3-5b9c-a9fc-70ddf24a9729', 'B', '72', '72', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2f12f28c-96f8-53c3-a1dd-9d6620a37e46', 'ad2d6931-99f3-5b9c-a9fc-70ddf24a9729', 'C', '75', '75', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2ea2eaa6-0da8-571a-a502-d34fc42f0af5', 'ad2d6931-99f3-5b9c-a9fc-70ddf24a9729', 'D', '82', '82', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('edb05890-85ac-58be-ae05-fd9eddbde57e', 'ad2d6931-99f3-5b9c-a9fc-70ddf24a9729', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('78d19b3d-5037-5535-a143-2661c1b822aa', 'ad2d6931-99f3-5b9c-a9fc-70ddf24a9729', 'D', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ad2d6931-99f3-5b9c-a9fc-70ddf24a9729', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('37806792-04be-5fbf-be5d-461e52989320', 'TNPSC_G4_2024_0192', 192, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b9cfc0c7-d41b-5477-9e94-148aeca86742', '37806792-04be-5fbf-be5d-461e52989320', 'en', 'When we write AZBYCX ..... YBZA how many consonants will appear to the left of the vowels?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a69225bc-5494-555a-b0bd-d4bcac4fb142', '37806792-04be-5fbf-be5d-461e52989320', 'ta', 'AZBYCX ..... YBZA என்றவாறு எழுதும் போது ஆங்கில உயிரெழுத்திற்கு இடது புறம் அருகில் வரக்கூடிய உயிரெழுத்து அல்லாத எழுத்துக்கள் எத்தனை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bf32c72e-66fc-5eda-b77c-bb6ff6cae3ee', '37806792-04be-5fbf-be5d-461e52989320', 'A', '7', '7', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ef45495e-81ee-51fa-ae50-f312eb2c80e8', '37806792-04be-5fbf-be5d-461e52989320', 'B', '8', '8', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e48b747e-7799-5e78-98e8-1d3c8daf3e5d', '37806792-04be-5fbf-be5d-461e52989320', 'C', '9', '9', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4ab7852c-6488-53e7-938a-ae44e66b6e60', '37806792-04be-5fbf-be5d-461e52989320', 'D', '10', '10', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7a4b7c87-431c-5b86-90b2-24b2598a827a', '37806792-04be-5fbf-be5d-461e52989320', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('449f7b44-4a87-5725-b2f3-77fec4764a75', '37806792-04be-5fbf-be5d-461e52989320', 'C', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '37806792-04be-5fbf-be5d-461e52989320', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('055334fa-a557-5b69-9641-4ccd30bee93b', 'TNPSC_G4_2024_0193', 193, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c47f0251-507f-51d5-afbf-d9336c9e7f21', '055334fa-a557-5b69-9641-4ccd30bee93b', 'en', 'If Rameela says, "Ragavi''s father Raman is the only son of my father-in-law Ramanathan", then how is Ramani, who is the sister of Ragavi, related to Ramanathan?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('435081bb-e279-5ef4-9c65-a5993f6f3056', '055334fa-a557-5b69-9641-4ccd30bee93b', 'ta', 'ரமீலா கூறுகையில், "எனது மாமனாரான ராமநாதனின் ஒரே மகனான ராமன் ராகவியின் தந்தை", ராமனி, ராகவியின் சகோதரி என்றால் ராமனி ராமநாதனுக்கு என்ன உறவு?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('18a5b8ff-26f1-51da-bfae-33f6924d36a0', '055334fa-a557-5b69-9641-4ccd30bee93b', 'A', 'Wife', 'மனைவி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('16d77573-2e02-594e-a19e-94b5fc2924a4', '055334fa-a557-5b69-9641-4ccd30bee93b', 'B', 'Sister', 'சகோதரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('79d536ff-bde5-562f-a267-f4f081598325', '055334fa-a557-5b69-9641-4ccd30bee93b', 'C', 'Daughter', 'மகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('913a7717-bb77-5b89-8a77-ca16982542fc', '055334fa-a557-5b69-9641-4ccd30bee93b', 'D', 'Grand Daughter', 'பேத்தி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c91bb792-7fff-5b91-909a-0fdcc8826a82', '055334fa-a557-5b69-9641-4ccd30bee93b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('62b368f1-b307-5a75-a7c9-d7ebb794f6df', '055334fa-a557-5b69-9641-4ccd30bee93b', 'D', '', '', 'Standard 10 Science, Electricity, Topic: Ohm''s Law', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '055334fa-a557-5b69-9641-4ccd30bee93b', id, true, 1.0
FROM topics WHERE title_en = 'Ohm''s Law' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a0e28ace-746f-5329-91ce-9232bbc5c5bf', 'TNPSC_G4_2024_0194', 194, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a103a498-6e17-55fe-a369-67cc17d66b4e', 'a0e28ace-746f-5329-91ce-9232bbc5c5bf', 'en', '3 men and 4 women can earn Rs. 3,780 in 7 days. 11 men and 13 women earn Rs. 15,040 in 8 days. In what time will 7 men and 9 women earn Rs. 12,400?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cf179473-03f0-5b88-8be5-27da18e83977', 'a0e28ace-746f-5329-91ce-9232bbc5c5bf', 'ta', '3 ஆண்கள் மற்றும் 4 பெண்கள் 7 நாட்களில் ரூ.3,780 சம்பாதிக்கின்றனர். 11 ஆண்கள் மற்றும் 13 பெண்கள் சேர்ந்து 8 நாட்களில் ரூ.15,040 சம்பாதிக்கின்றனர் எனில் 7 ஆண்கள் மற்றும் 9 பெண்கள் சேர்ந்து எவ்வளவு நாட்களில் ரூ.12,400 சம்பாதிப்பர்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('53dab67b-e666-50d3-bf40-077045e7edbc', 'a0e28ace-746f-5329-91ce-9232bbc5c5bf', 'A', '9 days', '9 நாள்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a0d49e2c-c904-55fd-8d0f-cec941a90d9d', 'a0e28ace-746f-5329-91ce-9232bbc5c5bf', 'B', '12 days', '12 நாள்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('73d7d9d5-6f1f-5076-b610-6069fa1025a0', 'a0e28ace-746f-5329-91ce-9232bbc5c5bf', 'C', '10 days', '10 நாள்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9f771901-9268-5de6-b1d4-a7866d53310f', 'a0e28ace-746f-5329-91ce-9232bbc5c5bf', 'D', '11 days', '11 நாள்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dd529e5e-e861-577b-a4da-05b690eea421', 'a0e28ace-746f-5329-91ce-9232bbc5c5bf', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e81f2f1f-2495-51af-bccc-a093fc5a6109', 'a0e28ace-746f-5329-91ce-9232bbc5c5bf', 'C', '', '', 'Standard 10 Aptitude and Mental Ability, Aptitude and Mental Ability, Topic: Simplification, Percentage, Ratio, LCM & HCF', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a0e28ace-746f-5329-91ce-9232bbc5c5bf', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage, Ratio, LCM & HCF' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('843db767-2ddf-5a42-aed2-bff499598654', 'TNPSC_G4_2024_0195', 195, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d984514a-fdbe-5fc3-bc09-410bb19a68fb', '843db767-2ddf-5a42-aed2-bff499598654', 'en', 'For the principal Rs.10,000 the rate of interest is 15 p.a. for 3 years. Find the difference between C.I and S.I.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('59b3b073-7c34-5356-9ddf-eb2ba79783b4', '843db767-2ddf-5a42-aed2-bff499598654', 'ta', 'அசல் தொகை ரூ. 10,000 ஆனது 15% ஆண்டு வட்டியில் 3 ஆண்டுகளுக்கு கிடைக்கும் கூட்டு வட்டிக்கும், தனி வட்டிக்கும் இடையேயான வித்தியாசம் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8e654f17-0022-5218-9ef7-fa902eca828e', '843db767-2ddf-5a42-aed2-bff499598654', 'A', '70.86', 'ரூ. 70.86', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f7e32bca-6fb7-56bd-a9f9-5a66d20f7194', '843db767-2ddf-5a42-aed2-bff499598654', 'B', '708', 'ரூ. 708', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e1f6255d-480e-5a51-ad49-25420a87db9c', '843db767-2ddf-5a42-aed2-bff499598654', 'C', '708.75', 'ரூ. 708.75', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fcc451ea-8dbc-57f5-ab61-913f14f48ae1', '843db767-2ddf-5a42-aed2-bff499598654', 'D', '775', 'ரூ. 775', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('86bd49b1-439e-506c-bea8-6e9dffc20933', '843db767-2ddf-5a42-aed2-bff499598654', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e4b9d777-201f-5c8d-85fd-59ac2de0cda3', '843db767-2ddf-5a42-aed2-bff499598654', 'C', '', '', 'Standard 10 Science, Electricity, Topic: Electric Potential and Potential Difference', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '843db767-2ddf-5a42-aed2-bff499598654', id, true, 1.0
FROM topics WHERE title_en = 'Electric Potential and Potential Difference' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c1f2ba1f-e775-5356-b674-29025798b9d9', 'TNPSC_G4_2024_0196', 196, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c3f0a323-c351-5996-b928-ebe16391fef8', 'c1f2ba1f-e775-5356-b674-29025798b9d9', 'en', 'A person takes a loan of Rs.2,000 at 6% simple interest. He returns Rs.1,000 at the end of one year. In order to clear his dues at the end of 2 years how much he would pay?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('571babb1-9cce-5136-b57c-d4ffea1fac96', 'c1f2ba1f-e775-5356-b674-29025798b9d9', 'ta', 'ஒருவர் ரூ. 2,000 ஐ 6% தனிவட்டிக்கு கடன் வாங்குகிறார். ஓர் ஆண்டு முடிவில் ரூ. 1,000 ஐ திருப்பி செலுத்துகிறார் எனில் அவர் அக்காடனை இரண்டாம் ஆண்டு முடிவில் முழுவதுமாக முடிக்க எவ்வளவு தொகை செலுத்த வேண்டும்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4d5aa31-cb92-5b28-895f-2535d51a88ba', 'c1f2ba1f-e775-5356-b674-29025798b9d9', 'A', 'Rs. 1,240', 'ரூ. 1,240', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc877b36-83c7-5ce4-a543-9188465b1f51', 'c1f2ba1f-e775-5356-b674-29025798b9d9', 'B', 'Rs. 1,180', 'ரூ. 1,180', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e44abfe3-ef14-59fb-b922-9e20c89f6653', 'c1f2ba1f-e775-5356-b674-29025798b9d9', 'C', 'Rs. 1,120', 'ரூ. 1,120', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cdd2aa57-3acb-5b48-98d4-b9c30e134172', 'c1f2ba1f-e775-5356-b674-29025798b9d9', 'D', 'Rs. 1,200', 'ரூ. 1,200', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('09c627b7-89fb-5f0d-9b25-f38672fd76c8', 'c1f2ba1f-e775-5356-b674-29025798b9d9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c570e9c3-cd8e-51df-ac3d-bf7439c30fce', 'c1f2ba1f-e775-5356-b674-29025798b9d9', 'B', '', '', 'Standard 10 Aptitude and Mental Ability, Aptitude and Mental Ability, Topic: Simplification, Percentage, Ratio, LCM & HCF', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c1f2ba1f-e775-5356-b674-29025798b9d9', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage, Ratio, LCM & HCF' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('de17c6bf-22b4-5466-bfcb-c5e760f4e26a', 'TNPSC_G4_2024_0197', 197, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('866fa69d-ca44-5875-92d4-ec817f9bf189', 'de17c6bf-22b4-5466-bfcb-c5e760f4e26a', 'en', 'Vignesh borrows Rs. 10,000 for 2 years at 4% p.a. simple interest. He lends it to Sanjay at 6% p.a. for 2 years. Find his gain in this transaction per year.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('24fd8b5d-f9d6-57ea-a39c-453eab7947d4', 'de17c6bf-22b4-5466-bfcb-c5e760f4e26a', 'ta', 'விக்னேஷ் 2 ஆண்டுகளுக்கு 4% வட்டிவீதத்தில் ரூ. 10,000 கடனாகப் பெற்றார். இந்தப் பணத்தை சஞ்சையிடம் 2 ஆண்டுகளுக்கு 6% வட்டிவீதத்தில் கடனாகக் கொடுத்தார். இந்தப் பரிமாற்றத்தில் அவருக்குக் கிடைத்த ஓர் ஆண்டின் லாபம் என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('08f6fd88-d68c-5dfb-863d-cef4ae5625bc', 'de17c6bf-22b4-5466-bfcb-c5e760f4e26a', 'A', '200', '200', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5cb80e2a-f543-531f-b733-afecd21739bb', 'de17c6bf-22b4-5466-bfcb-c5e760f4e26a', 'B', '400', '400', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('efc2f689-d154-5da1-aa6b-d97f415e5125', 'de17c6bf-22b4-5466-bfcb-c5e760f4e26a', 'C', '600', '600', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6f90014a-c30b-5765-98b9-253e5774f2bc', 'de17c6bf-22b4-5466-bfcb-c5e760f4e26a', 'D', '800', '800', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('118433bb-d88d-5410-b9c4-30999a4da698', 'de17c6bf-22b4-5466-bfcb-c5e760f4e26a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8ac14f5f-5b48-5b67-9ba4-c425105ee29f', 'de17c6bf-22b4-5466-bfcb-c5e760f4e26a', 'A', '', '', 'Standard 10 Aptitude and Mental Ability, Aptitude and Mental Ability, Topic: Simplification, Percentage, Ratio, LCM & HCF', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'de17c6bf-22b4-5466-bfcb-c5e760f4e26a', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage, Ratio, LCM & HCF' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8c5ad0cf-3f50-57d1-a4e1-9b42dfcc61a8', 'TNPSC_G4_2024_0198', 198, 'approved', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c62cfb86-53de-5608-b0b4-da69fff505da', '8c5ad0cf-3f50-57d1-a4e1-9b42dfcc61a8', 'en', 'Find the ratio between HCF and LCM of the numbers 7 and 13.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c748bd66-7a8d-56f6-a110-5525e58ff0e7', '8c5ad0cf-3f50-57d1-a4e1-9b42dfcc61a8', 'ta', '7 மற்றும் 13 ஆகிய எண்களின் மீ.பொ.வ மற்றும் மீ.சி.ம வின் விகிதத்தைக் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2f566ce2-4b39-51a2-bae0-4f325cf70405', '8c5ad0cf-3f50-57d1-a4e1-9b42dfcc61a8', 'A', '1:91', '1:91', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8ff7a9ef-9116-5065-988f-f0a9f2bb0ace', '8c5ad0cf-3f50-57d1-a4e1-9b42dfcc61a8', 'B', '13:7', '13:7', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3b39ea07-a00f-542a-934d-88b39198da49', '8c5ad0cf-3f50-57d1-a4e1-9b42dfcc61a8', 'C', '91:10', '91:10', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2825cc9d-4b63-5d0e-b54a-0cb58e881ae9', '8c5ad0cf-3f50-57d1-a4e1-9b42dfcc61a8', 'D', '7:13', '7:13', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d22a336-be24-5c8c-b559-8470a2431ba4', '8c5ad0cf-3f50-57d1-a4e1-9b42dfcc61a8', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e4f2eb2f-8735-59e4-8ae6-19d462920092', '8c5ad0cf-3f50-57d1-a4e1-9b42dfcc61a8', 'A', '', '', 'Standard 10 Aptitude and Mental Ability, Aptitude and Mental Ability, Topic: Simplification, Percentage, Ratio, LCM & HCF', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8c5ad0cf-3f50-57d1-a4e1-9b42dfcc61a8', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage, Ratio, LCM & HCF' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e2c17c9e-18e1-5660-bae8-652f9e4cea7f', 'TNPSC_G4_2024_0199', 199, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cd3e555b-49ba-5984-97b3-5c6e02770f8d', 'e2c17c9e-18e1-5660-bae8-652f9e4cea7f', 'en', 'Kayal bought 5 dozen eggs. Out of that 45 eggs are good eggs. Express the number of rotten eggs in percentage.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b4c3a8bf-1a77-5905-91f5-0935759af77f', 'e2c17c9e-18e1-5660-bae8-652f9e4cea7f', 'ta', 'கயல் 5 டசன் முட்டைகளை வாங்கினார். அதில் 45 முட்டைகள் நல்ல முட்டைகள், எனில் கெட்டுவிட்ட முட்டைகளின் சதவீதத்தைக் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('13af6cae-cb7e-5419-9ca2-193004cde571', 'e2c17c9e-18e1-5660-bae8-652f9e4cea7f', 'A', '45%', '45%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('72eead5e-2fea-5daa-81e2-56f30812b89e', 'e2c17c9e-18e1-5660-bae8-652f9e4cea7f', 'B', '35%', '35%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('beebe70e-6031-565b-81cc-26955b539d93', 'e2c17c9e-18e1-5660-bae8-652f9e4cea7f', 'C', '25%', '25%', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b0a3c543-2951-58bb-8ca9-bad1aa24cc4f', 'e2c17c9e-18e1-5660-bae8-652f9e4cea7f', 'D', '15%', '15%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2be1edc9-cc4a-5da9-bf08-b22440ad659b', 'e2c17c9e-18e1-5660-bae8-652f9e4cea7f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1f52e76b-f97b-575c-a2f7-28d24b425e78', 'e2c17c9e-18e1-5660-bae8-652f9e4cea7f', 'C', '', '', 'Standard 10 Aptitude and Mental Ability, Aptitude and Mental Ability, Topic: Simplification, Percentage, Ratio, LCM & HCF', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e2c17c9e-18e1-5660-bae8-652f9e4cea7f', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage, Ratio, LCM & HCF' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('864a1804-bdd9-57f1-82fc-23f11a1f9c79', 'TNPSC_G4_2024_0200', 200, 'needs_manual_review', false, NULL, 1, '{}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c23d3c6e-90dc-56e2-a4ec-1931cc2a8a66', '864a1804-bdd9-57f1-82fc-23f11a1f9c79', 'en', 'If Sunday = 2, Tuesday = 3, Thursday = 2. What is the value of Monday?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1ce06d8d-d97e-5b49-ba4c-5ec898d9c6bc', '864a1804-bdd9-57f1-82fc-23f11a1f9c79', 'ta', 'Sunday = 2, Tuesday = 3, Thursday = 2 எனில் Monday வின் மதிப்பு என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eb79d30e-3290-57dd-9ea2-43e4b969932c', '864a1804-bdd9-57f1-82fc-23f11a1f9c79', 'A', '1', '1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e4463b44-6e67-5ced-8a31-c5f2591f26c9', '864a1804-bdd9-57f1-82fc-23f11a1f9c79', 'B', '2', '2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ba5a669c-c20f-53b9-972f-01943520026f', '864a1804-bdd9-57f1-82fc-23f11a1f9c79', 'C', '3', '3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f4f0b5b7-6709-5c60-b224-b087fa5df40f', '864a1804-bdd9-57f1-82fc-23f11a1f9c79', 'D', '4', '4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('50c99f97-0cec-5fe8-b3c8-d97f04df4359', '864a1804-bdd9-57f1-82fc-23f11a1f9c79', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('67f67df5-25db-5eb4-bb40-8640d7d95530', '864a1804-bdd9-57f1-82fc-23f11a1f9c79', 'B', '', '', 'Standard 10 General Knowledge, General Studies, Topic: Unclassified', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '864a1804-bdd9-57f1-82fc-23f11a1f9c79', id, true, 1.0
FROM topics WHERE title_en = 'Unclassified' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;

COMMIT;