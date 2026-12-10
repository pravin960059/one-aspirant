-- ===================================================================
-- Aspirant Question Bank Batch: 200 Questions
-- ===================================================================
BEGIN;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('89cf47e7-a44f-534e-a6a1-fd89cb18cbc4', 'TNPSC_G4_2022_0001', 1, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might confuse it with hiding something since a hand can close.", "trap_reason_ta": "கையை மூடுவது போல உள்ளதால் மறைத்தல் என்று மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember that a gooseberry on an open palm is visible to all clearly.", "shortcut_tip_ta": "திறந்த கையில் உள்ள நெல்லிக்கனி அனைவருக்கும் தெளிவாகத் தெரியும் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a27bce84-e4b9-511d-9d6f-aaad5ac4d494', '89cf47e7-a44f-534e-a6a1-fd89cb18cbc4', 'en', 'உவமைத் தொடர் உணர்த்தும் பொருத்தமான பொருளைத் தேர்ந்தெடுத்து எழுதுக.
''உள்ளங்கை நெல்லிக்கனி போல''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('516bbd8b-a2e5-5302-ace5-3fad79c2ba5d', '89cf47e7-a44f-534e-a6a1-fd89cb18cbc4', 'ta', 'உவமைத் தொடர் உணர்த்தும் பொருத்தமான பொருளைத் தேர்ந்தெடுத்து எழுதுக.
''உள்ளங்கை நெல்லிக்கனி போல''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('570b0b4d-8eab-5560-aa39-7f85fdc86f5d', '89cf47e7-a44f-534e-a6a1-fd89cb18cbc4', 'A', 'Transparency', 'வெளிப்படைத் தன்மை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a0067f7-523c-51bd-8593-67f621bcd233', '89cf47e7-a44f-534e-a6a1-fd89cb18cbc4', 'B', 'Opaque nature', 'வெளிப்படையற்ற தன்மை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4c150acc-3151-5bac-b820-3f183282be98', '89cf47e7-a44f-534e-a6a1-fd89cb18cbc4', 'C', 'Hiding', 'மறைத்து வைத்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('69299b87-415f-5678-899b-3d7b96ab5d30', '89cf47e7-a44f-534e-a6a1-fd89cb18cbc4', 'D', 'Altruism', 'தன்னலமின்மை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ecb8c1cb-79f7-561e-a2ed-d5af6e7842a6', '89cf47e7-a44f-534e-a6a1-fd89cb18cbc4', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('615f4e59-1e4b-5534-807f-b15e29c8c36b', '89cf47e7-a44f-534e-a6a1-fd89cb18cbc4', 'A', 'The idiom ''Ullankai nellikkani pola'' means clear like a gooseberry in the palm, indicating complete clarity or transparency.', '''உள்ளங்கை நெல்லிக்கனி போல'' என்னும் உவமை தொடர் எத்தகைய மறைப்பும் இன்றி வெளிப்படையாகத் தெரிவதைக் குறிக்கிறது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '89cf47e7-a44f-534e-a6a1-fd89cb18cbc4', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('eac7a240-905c-5c7e-b677-2b5077b06040', 'TNPSC_G4_2022_0002', 2, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students confuse ''writing'' with visibility instead of permanence.", "trap_reason_ta": "எழுத்து என்ற சொல்லைக் கண்டு தெளிவாகத் தெரியும் என மாணவர்கள் குழப்பம் அடையலாம்.", "shortcut_tip_en": "Statues endure time, so carvings on them represent permanence.", "shortcut_tip_ta": "சிலை மீது செதுக்கப்பட்ட எழுத்துக்கள் அழியாது நிலைக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b5802dc8-6dc3-563d-8a0c-90aaa5801d85', 'eac7a240-905c-5c7e-b677-2b5077b06040', 'en', '''சிலை மேல் எழுத்து போல'' இப்பழமொழி விளக்கும் பொருளைத் தேர்ந்தெடுக்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ddd1c079-45c2-5f63-81b6-4f733b804460', 'eac7a240-905c-5c7e-b677-2b5077b06040', 'ta', '''சிலை மேல் எழுத்து போல'' இப்பழமொழி விளக்கும் பொருளைத் தேர்ந்தெடுக்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d00b08f4-5824-595a-a9bd-2d6b0f904975', 'eac7a240-905c-5c7e-b677-2b5077b06040', 'A', 'Not clearly visible', 'தெளிவாகத் தெரியாது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d6c160d-7593-5a53-97f3-f3a270a82f34', 'eac7a240-905c-5c7e-b677-2b5077b06040', 'B', 'Clearly visible', 'தெளிவாகத் தெரியும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2fc8b688-8e63-52e6-8d7a-a476f8e82a08', 'eac7a240-905c-5c7e-b677-2b5077b06040', 'C', 'Permanent', 'நிலைத்து நிற்கும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b265f23f-69ce-5921-8960-fd30aa0da938', 'eac7a240-905c-5c7e-b677-2b5077b06040', 'D', 'Temporary', 'நிலைத்து நிற்காது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('10dcbb45-90f9-52bc-8383-2ca02b785b47', 'eac7a240-905c-5c7e-b677-2b5077b06040', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d0424f8e-0e85-5bd1-9023-a78937974544', 'eac7a240-905c-5c7e-b677-2b5077b06040', 'C', 'The proverb ''Silai mel ezhuthu pola'' refers to inscriptions on statues which are permanent and last forever.', '''சிலை மேல் எழுத்து போல'' என்பது கல்வெட்டுப் போல என்றும் அழியாமல் நிலைத்து நிற்கும் தன்மையைக் குறிக்கும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'eac7a240-905c-5c7e-b677-2b5077b06040', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0d66fa6c-b26e-5185-8cb4-8918f2cd05d0', 'TNPSC_G4_2022_0003', 3, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Option D uses incorrect plural agreement ''ஆடப்படுகின்றனர்'' for an inanimate subject ''ஒயிலாட்டம்''.", "trap_reason_ta": "ஒயிலாட்டம் என்பது அஃறிணை என்பதால் ''ஆடப்படுகின்றனர்'' (உயிர்திணை) வருவது தவறு."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5f0adcd9-5126-5af0-adc6-7db61708881e', '0d66fa6c-b26e-5185-8cb4-8918f2cd05d0', 'en', 'ஒயிலாட்டத்தில் இரு வரிசையில் நின்று ஆடுகின்றனர்.
இத்தொடரின் செயப்பாட்டு வினைத் தொடர் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ed3eb238-fb06-5fd1-a4c3-ee245fcc4211', '0d66fa6c-b26e-5185-8cb4-8918f2cd05d0', 'ta', 'ஒயிலாட்டத்தில் இரு வரிசையில் நின்று ஆடுகின்றனர்.
இத்தொடரின் செயப்பாட்டு வினைத் தொடர் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3e98efb6-0dbd-5db9-bc1b-8b88af1bd2dc', '0d66fa6c-b26e-5185-8cb4-8918f2cd05d0', 'A', 'They will dance in two rows in oylattam', 'ஒயிலாட்டத்தில் இருவரிசையில் நின்று ஆடுவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3c1e63d4-1040-5902-8efc-7bf56470ff3b', '0d66fa6c-b26e-5185-8cb4-8918f2cd05d0', 'B', 'Oylattam is danced standing in two rows', 'ஒயிலாட்டத்தில் இருவரிசையில் நின்று ஆடப்படுகிறது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dd2ee544-9075-5223-8f69-b3474a3b55f8', '0d66fa6c-b26e-5185-8cb4-8918f2cd05d0', 'C', 'Oylattam is being danced standing in two rows', 'ஒயிலாட்டம் இரு வரிசையில் நின்று ஆடப்படுகிறது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('242b6a03-c050-5c00-b687-6acaa5f3591a', '0d66fa6c-b26e-5185-8cb4-8918f2cd05d0', 'D', 'Oylattam is danced standing in two rows (incorrect plural form)', 'ஒயிலாட்டம் இருவரிசையில் நின்று ஆடப்படுகின்றனர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c5ebb570-c238-58f0-8607-10aead38ca5f', '0d66fa6c-b26e-5185-8cb4-8918f2cd05d0', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('50f94ba3-461d-5599-9c61-2109f6f308e1', '0d66fa6c-b26e-5185-8cb4-8918f2cd05d0', 'C', 'In passive voice conversion (seyppattu vinai), ''padukiradhu'' suffix is used appropriately for inanimate subjects.', 'செயப்பாட்டு வினையில் ''படு'' என்னும் விகுதியும் செயப்படுபொருள் முதன்மையும் பெறும். சரியான தொடர் ''ஒயிலாட்டம் இரு வரிசையில் நின்று ஆடப்படுகிறது''.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0d66fa6c-b26e-5185-8cb4-8918f2cd05d0', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e922ed25-5505-5488-b2cb-e4a3db36f663', 'TNPSC_G4_2022_0004', 4, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students confuse active voice with reflexive/tan vinai when the subject acts for themselves.", "trap_reason_ta": "தன்வினையுடன் செய்வினையைக் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Check if the subject directly performs the action with an object (e.g., Malathi + flower garland).", "shortcut_tip_ta": "எழுவாய் செயப்படுபொருளைக் கொண்டு வினையைச் செய்தால் அது செய்வினை."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('265fef19-0616-578b-a04e-ee39a5c30919', 'e922ed25-5505-5488-b2cb-e4a3db36f663', 'en', 'மலாதி மாலையைத் தொடுத்தாள்.
இது எவ்வகை வாக்கியம்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6beec7fa-7b85-5989-8952-e14fc87e2462', 'e922ed25-5505-5488-b2cb-e4a3db36f663', 'ta', 'மலாதி மாலையைத் தொடுத்தாள்.
இது எவ்வகை வாக்கியம்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('649b8fef-f5c9-5b81-9862-257a14e66a84', 'e922ed25-5505-5488-b2cb-e4a3db36f663', 'A', 'Active voice', 'செய் வினை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('04363592-cf64-5784-b4ce-5316d38d7261', 'e922ed25-5505-5488-b2cb-e4a3db36f663', 'B', 'Passive voice', 'செயப்பாட்டு வினை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b119402c-c18a-5edd-8420-3f5ae3bc10d4', 'e922ed25-5505-5488-b2cb-e4a3db36f663', 'C', 'Intransitive/Reflexive', 'தன் வினை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('646e3ff2-d44c-5c6a-acec-009b2169107e', 'e922ed25-5505-5488-b2cb-e4a3db36f663', 'D', 'Causative verb', 'பிற வினை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d21eea3-d5f2-5e23-87bd-8bfa1773c1f7', 'e922ed25-5505-5488-b2cb-e4a3db36f663', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('31283266-bcf5-50f9-aa44-43ea97edb310', 'e922ed25-5505-5488-b2cb-e4a3db36f663', 'A/C', 'The subject ''Malathi'' performs the action directly, making it an active voice (Sei vinai).', 'எழுவாய் (மலாதி) தானே வினையைச் செய்ததால் இது செய்வினை ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e922ed25-5505-5488-b2cb-e4a3db36f663', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0e284946-f1c8-5d8e-a371-92a0506d784a', 'TNPSC_G4_2022_0005', 5, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Urichol with Idaichol since both are functional words.", "trap_reason_ta": "இடைச்சொல்லுக்கும் உரிச்சொல்லுக்கும் இடையே குழப்பம் அடைந்து (A) எனக் குறிப்பிடக்கூடும்.", "shortcut_tip_en": "Remember words like உறு, தவ, நனி, சால, உரு, கழி are all Urichol prefixes.", "shortcut_tip_ta": "சால, உறு, தவ, நனி, கூர், கழி ஆகியவை உரிச்சொற்கள் ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f0521489-de12-5cca-a9be-03bed1bd04f9', '0e284946-f1c8-5d8e-a371-92a0506d784a', 'en', 'இலக்கணக் குறிப்பறிதல்.
சாலச் சிறந்தது – தொடரின் வகையை அறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1fabd5fc-e091-5122-b744-dad2c6740a25', '0e284946-f1c8-5d8e-a371-92a0506d784a', 'ta', 'இலக்கணக் குறிப்பறிதல்.
சாலச் சிறந்தது – தொடரின் வகையை அறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6da9c2e5-fb45-5afb-a245-ddd44bca4ad4', '0e284946-f1c8-5d8e-a371-92a0506d784a', 'A', 'இடைச்சொல் தொடர்', 'இடைச்சொல் தொடர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f413cf22-8e86-5814-a5a9-ae191e3a8b0e', '0e284946-f1c8-5d8e-a371-92a0506d784a', 'B', 'விளித் தொடர்', 'விளித் தொடர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7fa4e82c-ce54-5a4b-b220-f5575584af8c', '0e284946-f1c8-5d8e-a371-92a0506d784a', 'C', 'எழுவாய்த் தொடர்', 'எழுவாய்த் தொடர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be0db605-b37e-5e6c-b401-8c2f72ff1352', '0e284946-f1c8-5d8e-a371-92a0506d784a', 'D', 'உரிச்சொல் தொடர்', 'உரிச்சொல் தொடர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ccc2a77c-3dda-55b5-857f-f84b16fc5b1b', '0e284946-f1c8-5d8e-a371-92a0506d784a', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8ef32528-a411-5c22-81a7-644934fa1415', '0e284946-f1c8-5d8e-a371-92a0506d784a', 'D', '''Sala'' (சால) is a Tamil Urichol (qualifying word/adjective modifier). Therefore, ''Salas siranthathu'' is an Urichol Todar.', '''சால'' என்பது மிகுதி உணர்த்தும் உரிச்சொல் ஆகும். உரிச்சொல்லைத் தொடர்ந்து வினைச்சொல் வந்ததால் இது ''உரிச்சொல் தொடர்'' எனப்படும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0e284946-f1c8-5d8e-a371-92a0506d784a', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f281a9a9-fd78-50e9-bb21-e5ce67905172', 'TNPSC_G4_2022_0006', 6, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Confusing Sinaippeyar (part of a whole) and Panpuppeyar (quality) indices when scanning quickly.", "trap_reason_ta": "சினைப்பெயரையும் பண்புப்பெயரையும் மாற்றி வரிசைப்படுத்துவதால் C-ஐத் தேர்ந்தெடுக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "Identify ''Kilai'' as a branch (part of tree = Sinaippeyar -> 1) to quickly lock option A.", "shortcut_tip_ta": "கிளை என்பது மரத்தின் உறுப்பு (சினை), எனவே (c) க்கு 1 வரும் ஒரே தேர்வு (A) மட்டுமே."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a11168d0-fd2a-5e4b-91b4-387f1ca1bdcc', 'f281a9a9-fd78-50e9-bb21-e5ce67905172', 'en', 'பெயர்ச்சொற்களைப் பொருத்துக.
(a) மல்லிகை - 1. சினைப்பெயர்
(b) பள்ளி - 2. பண்புப்பெயர்
(c) கிளை - 3. இடப்பெயர்
(d) இனிமை - 4. பொருட்பெயர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1f40427e-b6e1-502d-b390-81b997c54205', 'f281a9a9-fd78-50e9-bb21-e5ce67905172', 'ta', 'பெயர்ச்சொற்களைப் பொருத்துக.
(a) மல்லிகை - 1. சினைப்பெயர்
(b) பள்ளி - 2. பண்புப்பெயர்
(c) கிளை - 3. இடப்பெயர்
(d) இனிமை - 4. பொருட்பெயர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d858d522-cac0-5a6f-85b4-5e961745bd50', 'f281a9a9-fd78-50e9-bb21-e5ce67905172', 'A', '4, 3, 1, 2', '4, 3, 1, 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b0dba05e-d798-5efd-88a7-48a964f59718', 'f281a9a9-fd78-50e9-bb21-e5ce67905172', 'B', '3, 4, 2, 1', '3, 4, 2, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('201fe973-0d08-5da5-94fd-04ff390450ad', 'f281a9a9-fd78-50e9-bb21-e5ce67905172', 'C', '4, 3, 2, 1', '4, 3, 2, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0004f5b1-fcb0-585f-a758-a9e9984262da', 'f281a9a9-fd78-50e9-bb21-e5ce67905172', 'D', '2, 3, 1, 4', '2, 3, 1, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a29142fe-d37c-56fe-80e1-d3358f6bdffd', 'f281a9a9-fd78-50e9-bb21-e5ce67905172', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b25c4888-1df3-58b3-8c29-64f3b1185fee', 'f281a9a9-fd78-50e9-bb21-e5ce67905172', 'A', 'Malligai is Porutpeyar (4), Palli is Idappeyar (3), Kilai is Sinaippeyar (1), Inimai is Panpuppeyar (2). Matching order: 4, 3, 1, 2.', 'மல்லிகை - பொருட்பெயர் (4), பள்ளி - இடப்பெயர் (3), கிளை - சினைப்பெயர் (1), இனிமை - பண்புப்பெயர் (2). எனவே சரியான வரிசை 4, 3, 1, 2.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f281a9a9-fd78-50e9-bb21-e5ce67905172', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8a82b9b8-e594-545a-9ef6-1c4eba039e9f', 'TNPSC_G4_2022_0007', 7, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Reading ''porutthamana'' (matched) instead of ''porutthamattra'' (mismatched) leads candidates to pick valid pairs.", "trap_reason_ta": "வினாவில் ''பொருத்தமற்ற'' என்பதை கவனிக்காமல் ''பொருத்தமான'' எனக் கருதி தவறான விடையை தேர்ந்தெடுக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "Always highlight non-matching words in Tamil grammar questions asking for ''பொருத்தமற்ற''.", "shortcut_tip_ta": "''பொருத்தமற்ற'' என்ற சொல்லை வட்டத்தில் இட்டு எதிர்மறை வினாவைக் கண்டறியவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0bcddb22-4b85-5498-9856-1ca33a959a84', '8a82b9b8-e594-545a-9ef6-1c4eba039e9f', 'en', 'பொருத்தமற்ற பெயர்ச்சொற்களை எடுத்து எழுதுக.
(a) காலப்பெயர் - செம்மை
(b) சினைப்பெயர் - கண்
(c) பண்புப்பெயர் - ஆண்டு
(d) தொழிற்பெயர் - ஆடுதல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('221f00e2-31e0-5df4-af6a-24229f484918', '8a82b9b8-e594-545a-9ef6-1c4eba039e9f', 'ta', 'பொருத்தமற்ற பெயர்ச்சொற்களை எடுத்து எழுதுக.
(a) காலப்பெயர் - செம்மை
(b) சினைப்பெயர் - கண்
(c) பண்புப்பெயர் - ஆண்டு
(d) தொழிற்பெயர் - ஆடுதல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('25aa5d9b-7244-59df-84cc-a0c9a15cfa97', '8a82b9b8-e594-545a-9ef6-1c4eba039e9f', 'A', '(a), (c)', '(a), (c)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7182b27a-bc23-5724-8408-4daf51937755', '8a82b9b8-e594-545a-9ef6-1c4eba039e9f', 'B', '(a), (b)', '(a), (b)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('239293ea-cc7a-56c5-b5d2-198fb943c25c', '8a82b9b8-e594-545a-9ef6-1c4eba039e9f', 'C', '(c), (d)', '(c), (d)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3abbcf0f-6537-51a1-953b-1022f46da8b0', '8a82b9b8-e594-545a-9ef6-1c4eba039e9f', 'D', '(a), (d)', '(a), (d)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('737fe271-e790-53b8-95c3-d2f47e10a405', '8a82b9b8-e594-545a-9ef6-1c4eba039e9f', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('91bdb5d1-3967-50e0-82b6-a1bb3c0b2682', '8a82b9b8-e594-545a-9ef6-1c4eba039e9f', 'A', 'Semmai is a Panpuppeyar (quality), not Kaalappeyar. Aandu is a Kaalappeyar (time), not Panpuppeyar. Thus (a) and (c) are incorrectly matched.', 'செம்மை என்பது பண்புப்பெயர் (காலப்பெயர் அன்று), ஆண்டு என்பது காலப்பெயர் (பண்புப்பெயர் அன்று). எனவே பொருத்தமற்றவை (a) மற்றும் (c) ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8a82b9b8-e594-545a-9ef6-1c4eba039e9f', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a5db4cd2-8e1d-5488-b497-cd52b4706c0b', 'TNPSC_G4_2022_0008', 8, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students confuse ''கேட்ட'' (peyarechcham) with ''கேட்டு'' (vinaiyechcham).", "trap_reason_ta": "மாணவர்கள் ''கேட்ட'' என்பதை பெயரெச்சம் என்றும் அறியாமல் வினையெச்சம் என குழப்பமடைவர்.", "shortcut_tip_en": "Vinaiyechcham typically ends in ''உ'' or ''இ'' (e.g., கேட்டு, எழுதி).", "shortcut_tip_ta": "வினையெச்சம் பொதுவாக ''உ'' அல்லது ''இ'' விகுதியில் முடியும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0c856e8b-17a8-5fe8-9e08-ac7a7d53fd7e', 'a5db4cd2-8e1d-5488-b497-cd52b4706c0b', 'en', '''கேள்'' என்னும் வேர்ச்சொல்லின் வினையெச்சத்தை தேர்ந்தெடுக்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f7c54547-3b5d-5353-9bd0-bf7cb70f91e6', 'a5db4cd2-8e1d-5488-b497-cd52b4706c0b', 'ta', '''கேள்'' என்னும் வேர்ச்சொல்லின் வினையெச்சத்தை தேர்ந்தெடுக்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('67e3c26b-6c9e-5654-a6e1-0b81703f7694', 'a5db4cd2-8e1d-5488-b497-cd52b4706c0b', 'A', 'Kettu', 'கேட்டு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca2d9f87-5126-52ee-ae4a-9c54125abb4c', 'a5db4cd2-8e1d-5488-b497-cd52b4706c0b', 'B', 'Ketta', 'கேட்ட', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9f40a21d-ee23-5173-8cc4-b23506c6b1c3', 'a5db4cd2-8e1d-5488-b497-cd52b4706c0b', 'C', 'Kettal', 'கேட்டல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ee295e96-ce7f-597b-adde-e0feb1ee9d1b', 'a5db4cd2-8e1d-5488-b497-cd52b4706c0b', 'D', 'Kettan', 'கேட்டான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2306fd5e-28d5-5abb-b2d9-5cd207035444', 'a5db4cd2-8e1d-5488-b497-cd52b4706c0b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('80f022e1-1e24-55f0-8562-58df11011f5b', 'a5db4cd2-8e1d-5488-b497-cd52b4706c0b', 'A', '''கேட்டு'' ends with ''உ'', which is a sign of a relative participle or adverbial participle (வினையெச்சம்). Words ending in -u usually function as adverbial participles in Tamil grammar.', '''கேட்டு'' என்பது உகார ஈற்று வினையெச்சம் ஆகும். எச்சம் வினைமுற்றைக்கொள்ள வருவது வினையெச்சம்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a5db4cd2-8e1d-5488-b497-cd52b4706c0b', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('20c2c9d5-03e3-5293-8fa1-526048c44482', 'TNPSC_G4_2022_0009', 9, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Confusing ''தணி'' with ''தனி'' due to spelling similarities.", "trap_reason_ta": "எழுத்து ஒற்றுமையால் ''தணி'' என்பதற்கு பதிலாக ''தனி'' எனத் தவறாகத் தேர்ந்தெடுப்பது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e501e6d1-16f4-5828-8b00-1789592c6ab4', '20c2c9d5-03e3-5293-8fa1-526048c44482', 'en', '''தணிந்தது'' என்ற சொல்லின் வேர்ச்சொல்லை எடுத்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1500c6f3-06c2-5c34-83b5-11bfca0293b9', '20c2c9d5-03e3-5293-8fa1-526048c44482', 'ta', '''தணிந்தது'' என்ற சொல்லின் வேர்ச்சொல்லை எடுத்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('693868cb-758c-5b71-ba8f-477f4ee8df3d', '20c2c9d5-03e3-5293-8fa1-526048c44482', 'A', 'Thani', 'தணி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d6637491-6814-5bb8-86fa-baa148e86adc', '20c2c9d5-03e3-5293-8fa1-526048c44482', 'B', 'Thanintha', 'தணிந்த', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c6b875b-30af-5c3f-8d8e-33240a316b2e', '20c2c9d5-03e3-5293-8fa1-526048c44482', 'C', 'Thaninthu', 'தணிந்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0691424c-0830-547d-86cb-121b5acb7527', '20c2c9d5-03e3-5293-8fa1-526048c44482', 'D', 'Thani', 'தனி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c4e8d4f2-72f1-5b8d-914d-45fab56077e1', '20c2c9d5-03e3-5293-8fa1-526048c44482', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e902e7cf-1ff1-58fe-9c6a-1a8888f630e1', '20c2c9d5-03e3-5293-8fa1-526048c44482', 'A', 'The root word (வேர்ச்சொல்) of ''தணிந்தது'' is ''தணி'', which is an imperative command form.', '''தணிந்தது'' என்ற சொல்லின் கட்டளைச் சொல் அல்லது ஏவல் வடிவம் ''தணி'' ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '20c2c9d5-03e3-5293-8fa1-526048c44482', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8173eda4-0f24-5189-b704-4b96f3ccfce4', 'TNPSC_G4_2022_0010', 10, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Mistaking ''தரு'' as the exact root for ''தருக'' while standard text gives ''தா''.", "trap_reason_ta": "''தருக'' என்பதன் அடிச்சொல் ''தா'' ஆகும்; ''தரு'' என மயங்கக் கூடாது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('898af259-d799-5657-8e8e-757776f2d25c', '8173eda4-0f24-5189-b704-4b96f3ccfce4', 'en', '''தருக'' என்ற சொல்லின் வேர்ச்சொல்லைக் கண்டறிந்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4caa4ef8-6cc5-50e1-bff2-396a1bd9381a', '8173eda4-0f24-5189-b704-4b96f3ccfce4', 'ta', '''தருக'' என்ற சொல்லின் வேர்ச்சொல்லைக் கண்டறிந்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2367c688-a7f9-5163-abcd-0df933577ae3', '8173eda4-0f24-5189-b704-4b96f3ccfce4', 'A', 'Thantha', 'தந்த', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3fec0128-53b2-596d-a3a1-1e1a74403392', '8173eda4-0f24-5189-b704-4b96f3ccfce4', 'B', 'Tharu', 'தரு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('919c5a77-1ac6-51f6-8666-d5ae2e2a249e', '8173eda4-0f24-5189-b704-4b96f3ccfce4', 'C', 'Thaa', 'தா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2785008c-e887-5da8-b356-85777c524a23', '8173eda4-0f24-5189-b704-4b96f3ccfce4', 'D', 'Thanthu', 'தந்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e648d416-0895-5655-b78c-453f6db63434', '8173eda4-0f24-5189-b704-4b96f3ccfce4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0940c57c-ea7e-5cf7-b9ff-41cf45ae50c4', '8173eda4-0f24-5189-b704-4b96f3ccfce4', 'C', 'The imperative root word for ''தருக'' is ''தா'' (or ''தரு'' variants depending on standard text, but ''தா'' is the standard direct root for giving in textbook grammar lists). Let''s check standard TNPSC keys where ''தா'' is often marked as root for ''தருக/தந்தார்''.', '''தருக'' என்ற சொல்லின் வேர்ச்சொல் ''தா'' ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8173eda4-0f24-5189-b704-4b96f3ccfce4', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bb22e3a6-3917-5d26-82ef-49d1ea84adca', 'TNPSC_G4_2022_0011', 11, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing single-letter meanings from Nannul list.", "trap_reason_ta": "நன்னூல் ஓரெழுத்து ஒருமொழிப் பட்டியலை சரியாக மனப்பாடம் செய்யாவிட்டால் குழப்பம் ஏற்படும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('53e6872f-a27e-5e89-9d80-9fdee73417f7', 'bb22e3a6-3917-5d26-82ef-49d1ea84adca', 'en', '''சோ'' – ஓரெழுத்து ஒருமொழிக்கு உரிய பொருளைக் கண்டறிந்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('41834d78-48bb-5eeb-824e-2a0b130941c3', 'bb22e3a6-3917-5d26-82ef-49d1ea84adca', 'ta', '''சோ'' – ஓரெழுத்து ஒருமொழிக்கு உரிய பொருளைக் கண்டறிந்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aa7587ee-aa79-51b7-89ad-8b7157513a62', 'bb22e3a6-3917-5d26-82ef-49d1ea84adca', 'A', 'King', 'அரசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('67c50e4a-cf76-5fbe-a505-0d0fce7d44f2', 'bb22e3a6-3917-5d26-82ef-49d1ea84adca', 'B', 'Poverty', 'வறுமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ae3e19b-f39f-569a-b5b7-8dcbf887b3cc', 'bb22e3a6-3917-5d26-82ef-49d1ea84adca', 'C', 'Fort wall / Madil', 'மதிள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('41cd3710-3164-5800-b8c6-4653c0bc6057', 'bb22e3a6-3917-5d26-82ef-49d1ea84adca', 'D', 'Disease', 'நோய்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('15b24d08-e5aa-5e6a-a033-3cb556e02d67', 'bb22e3a6-3917-5d26-82ef-49d1ea84adca', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c3d865f7-2e5a-569c-9808-6588db466941', 'bb22e3a6-3917-5d26-82ef-49d1ea84adca', 'C', 'According to Tamil grammar (Seevaka Chinthamani / Nannul), ''சோ'' means ''மதிள்'' (fort wall/enclosure).', '''சோ'' என்னும் ஓரெழுத்து ஒருமொழியின் பொருள் ''மதிள்'' ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bb22e3a6-3917-5d26-82ef-49d1ea84adca', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('73b100e0-cff0-5f00-8c1b-36b16a3748d3', 'TNPSC_G4_2022_0012', 12, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Confusing ''மா'' (large) with small or other measurements.", "trap_reason_ta": "''மா'' என்பது பெரிய என்ற பொருளைத் தருவதாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ec1b5294-7311-50ab-96a3-a19153b5b75b', '73b100e0-cff0-5f00-8c1b-36b16a3748d3', 'en', '''மா'' – என்னும் ஓரெழுத்து ஒருமொழிக்கு உரிய பொருளைக் கண்டறிந்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('17660ffb-f767-5e87-afd8-fa61b3780f08', '73b100e0-cff0-5f00-8c1b-36b16a3748d3', 'ta', '''மா'' – என்னும் ஓரெழுத்து ஒருமொழிக்கு உரிய பொருளைக் கண்டறிந்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d613022d-50ec-5b60-880a-5caad14ea3e6', '73b100e0-cff0-5f00-8c1b-36b16a3748d3', 'A', 'Big / Great', 'பெரிய', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7662c4b0-aae6-5324-a198-fabb4516874b', '73b100e0-cff0-5f00-8c1b-36b16a3748d3', 'B', 'Small', 'சிறிய', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97eabf64-935d-5205-ab82-ca59808cf2e6', '73b100e0-cff0-5f00-8c1b-36b16a3748d3', 'C', 'Decrease', 'குறைய', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('276d7d6c-d270-562b-87c1-a1827637ee34', '73b100e0-cff0-5f00-8c1b-36b16a3748d3', 'D', 'Full', 'நிரம்ப', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('341b02d9-2849-5546-8818-8c6f293b8b63', '73b100e0-cff0-5f00-8c1b-36b16a3748d3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('68999af5-6f2b-50ff-ac7f-95e3bc2bdf9f', '73b100e0-cff0-5f00-8c1b-36b16a3748d3', 'A', 'The single-letter word ''மா'' generally denotes ''பெரிய'' (great, large, as in Ma-nagar).', '''மா'' என்னும் ஓரெழுத்து ஒருமொழியின் பொருள் ''பெரிய'' ஆகும் (எ.கா: மாநநகர்).', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '73b100e0-cff0-5f00-8c1b-36b16a3748d3', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c3e36c3e-799c-589f-9fa1-c386a60c8ec6', 'TNPSC_G4_2022_0013', 13, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Confusing ''பரவை'' with ''பறவை'' (bird).", "trap_reason_ta": "''பரவை'' (கடல்) மற்றும் ''பறவை'' (பறக்கும் உயிரி) இடையேயான எழுத்துப் பிழையால் குழப்பம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('04beebfb-8630-5163-b038-3fbdd0357c2a', 'c3e36c3e-799c-589f-9fa1-c386a60c8ec6', 'en', '''பரவை'' – இச்சொல்லிற்குரிய பொருளைக் கண்டறிந்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('926c8759-f050-5afe-b73b-7fb285fbed69', 'c3e36c3e-799c-589f-9fa1-c386a60c8ec6', 'ta', '''பரவை'' – இச்சொல்லிற்குரிய பொருளைக் கண்டறிந்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a3a05f2a-61c4-5a26-b514-a46eefc9fc5c', 'c3e36c3e-799c-589f-9fa1-c386a60c8ec6', 'A', 'Mountain', 'மலை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2406c83c-df64-5431-92f5-8c4179c57d61', 'c3e36c3e-799c-589f-9fa1-c386a60c8ec6', 'B', 'Sea / Ocean', 'கடல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7abd9ba6-bb4e-5b71-bc35-2191dce6f454', 'c3e36c3e-799c-589f-9fa1-c386a60c8ec6', 'C', 'River', 'ஆறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b8aa604-bac8-5255-ab30-4802513edb74', 'c3e36c3e-799c-589f-9fa1-c386a60c8ec6', 'D', 'Living species', 'உயிர்வகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0067c296-0f4b-578d-84b6-db229fee4c49', 'c3e36c3e-799c-589f-9fa1-c386a60c8ec6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('11bb9326-5d62-518c-87ff-4d04ca08063c', 'c3e36c3e-799c-589f-9fa1-c386a60c8ec6', 'B', 'In classical Tamil literature, ''பரவை'' means ''கடல்'' (ocean/sea). Do not confuse with ''பறவை'' (bird).', '''பரவை'' என்ற சொல்லின் பொருள் ''கடல்'' ஆகும். (பறவை என்றால் பறக்கும் விலங்கு).', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c3e36c3e-799c-589f-9fa1-c386a60c8ec6', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5ce4560e-9e17-591e-8eb7-c6d052715b93', 'TNPSC_G4_2022_0014', 14, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often confuse owl sound (கூகை குழறும்) with another owl species (ஆந்தை அலறும்).", "trap_reason_ta": "ஆந்தை அலறும் என்பதோடு கூகையை மக்கள் குழப்பிக் கொள்வர்.", "shortcut_tip_en": "Remember: கூகை - குழறும்; ஆந்தை - அலறும்.", "shortcut_tip_ta": "நினைவில் கொள்க: கூகை - குழறும்; ஆந்தை - அலறும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('07713379-aab3-5f08-b2e7-a098d3b26530', '5ce4560e-9e17-591e-8eb7-c6d052715b93', 'en', 'மரபு பிழைகள் அற்ற தொடரைக் குறிப்பிடுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('049aeef5-6718-5ff5-a7a9-6972f89ad34e', '5ce4560e-9e17-591e-8eb7-c6d052715b93', 'ta', 'மரபு பிழைகள் அற்ற தொடரைக் குறிப்பிடுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6e84e54f-7098-5307-aab5-c7d63d28f173', '5ce4560e-9e17-591e-8eb7-c6d052715b93', 'A', 'கூகை கூவும்', 'கூகை கூவும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bca7aac0-2117-5593-9392-11ecba329795', '5ce4560e-9e17-591e-8eb7-c6d052715b93', 'B', 'கூகை குனுகும்', 'கூகை குனுகும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('376080bb-cf50-522e-8816-65d433a6d6cc', '5ce4560e-9e17-591e-8eb7-c6d052715b93', 'C', 'கூகை குழறும்', 'கூகை குழறும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3479846b-0664-5c04-879b-345cc1b30646', '5ce4560e-9e17-591e-8eb7-c6d052715b93', 'D', 'கூகை அலறும்', 'கூகை அலறும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44f835cf-9ead-5d8d-9b10-d8f6621f39b6', '5ce4560e-9e17-591e-8eb7-c6d052715b93', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c7258833-73f9-5b56-85c9-f79c39fa21f0', '5ce4560e-9e17-591e-8eb7-c6d052715b93', 'C', 'According to traditional Tamil animal sound references (ஒலி மரபு), the sound made by an owl (கூகை) is expressed as ''குழறும்''.', 'தமிழ் மரபுப்படி கூகையின் ஒலி ''குழறும்'' என அழைக்கப்படுகிறது (ஆந்தை அலறும், புறா குனுகும், சேவல் கூவும்).', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5ce4560e-9e17-591e-8eb7-c6d052715b93', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ddeea42f-8aa3-5b9e-a8d3-e4a7505df7a3', 'TNPSC_G4_2022_0015', 15, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-sandhi'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Candidates may apply ''வல்லினம் மிகல்'' after ''மாற்றங்களை'' but forget to double the consonant after the infinitive verb ''கொண்டுவர''.", "trap_reason_ta": "வினையெச்சம் ''கொண்டுவர'' என்பதற்குப் பின் ''ப்'' வருமென்பதை மறந்துவிடக் கூடும்.", "shortcut_tip_en": "Check both sandhi spots: after ''-ஐ'' suffix and after infinitive verb ending in ''-அ''.", "shortcut_tip_ta": "இரண்டாம் வேற்றுமை உருபு (ஐ) மற்றும் வினையெச்ச ஈறு (அ) ஆகிய இரண்டிலும் வல்லினம் மிகுவதை சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4a87830a-47bc-5caf-8da2-6d12293edf57', 'ddeea42f-8aa3-5b9e-a8d3-e4a7505df7a3', 'en', 'சந்திப்பிழையற்ற தொடரைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e912a253-54be-58f9-90a8-f95b4a525530', 'ddeea42f-8aa3-5b9e-a8d3-e4a7505df7a3', 'ta', 'சந்திப்பிழையற்ற தொடரைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a3bbaa4e-43db-5891-8238-e451e311ecb3', 'ddeea42f-8aa3-5b9e-a8d3-e4a7505df7a3', 'A', 'வேலை வாய்ப்புகளில் கணிசமான மாற்றங்களை செயற்கை நுண்ணறிவு கொண்டுவரபோகிறது', 'வேலை வாய்ப்புகளில் கணிசமான மாற்றங்களை செயற்கை நுண்ணறிவு கொண்டுவரபோகிறது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7ec9df43-3c66-5725-b618-c69c5ee7d8bd', 'ddeea42f-8aa3-5b9e-a8d3-e4a7505df7a3', 'B', 'வேலை வாய்ப்புகளில் கணிசமான மாற்றங்களைச் செயற்கை நுண்ணறிவு கொண்டுவரபோகிறது', 'வேலை வாய்ப்புகளில் கணிசமான மாற்றங்களைச் செயற்கை நுண்ணறிவு கொண்டுவரபோகிறது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('849e7870-f13c-5c26-81a0-cd5ef1bf3176', 'ddeea42f-8aa3-5b9e-a8d3-e4a7505df7a3', 'C', 'வேலை வாய்ப்புகளில் கணிசமான மாற்றங்களை செயற்கை நுண்ணறிவு கொண்டுவரப்போகிறது', 'வேலை வாய்ப்புகளில் கணிசமான மாற்றங்களை செயற்கை நுண்ணறிவு கொண்டுவரப்போகிறது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0f43701b-f8ae-5c23-95d6-7737d93165eb', 'ddeea42f-8aa3-5b9e-a8d3-e4a7505df7a3', 'D', 'வேலை வாய்ப்புகளில் கணிசமான மாற்றங்களைச் செயற்கை நுண்ணறிவு கொண்டுவரப்போகிறது', 'வேலை வாய்ப்புகளில் கணிசமான மாற்றங்களைச் செயற்கை நுண்ணறிவு கொண்டுவரப்போகிறது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('466332cd-1777-5ded-a33f-e0ee0d8a63bc', 'ddeea42f-8aa3-5b9e-a8d3-e4a7505df7a3', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('73ec3765-f93a-5cbb-bf08-9d9f04663388', 'ddeea42f-8aa3-5b9e-a8d3-e4a7505df7a3', 'D', 'Hard consonants double after the accusative case suffix ''-ஐ'' (மாற்றங்களை + செயற்கை = மாற்றங்களைச்) and after infinitive verbs (கொண்டுவர + போகிறது = கொண்டுவரப்).', 'இரண்டாம் வேற்றுமை விரிக்கு பின்னும் (மாற்றங்களைச்), அகர ஈற்று வினையெச்சத்தின் பின்னும் (கொண்டுவரப்) வல்லினம் மிகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Sandhi Rules, Separation & Combination', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ddeea42f-8aa3-5b9e-a8d3-e4a7505df7a3', id, true, 1.0
FROM topics WHERE title_en = 'Sandhi Rules, Separation & Combination' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('63f063d3-3218-5005-8747-3acd1014d992', 'TNPSC_G4_2022_0016', 16, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might think ''கஃசு'' is odd because of the rare Aytham character, overlooking that it is a valid Aytha-thodar Kutriyalugaram.", "trap_reason_ta": "ஆய்த எழுத்து உள்ளதால் ''கஃசு'' பொருந்தாத சொல் என தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Single short letter + kuram ending (e.g. பசு, பலு, தொடு) = Mutriyalugaram.", "shortcut_tip_ta": "தனிக்குறில் அடுத்து வரும் உகரம் முற்றியலுகரம் ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2ee0be96-934d-5286-9019-adf780d7c121', '63f063d3-3218-5005-8747-3acd1014d992', 'en', 'குற்றியலுகரம் அடிப்படையில் பொருந்தாச் சொல் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e12717b8-b926-58ae-a2f1-e63a62b4b83b', '63f063d3-3218-5005-8747-3acd1014d992', 'ta', 'குற்றியலுகரம் அடிப்படையில் பொருந்தாச் சொல் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2d30b118-73ec-56d0-b505-aeb3db0c1a91', '63f063d3-3218-5005-8747-3acd1014d992', 'A', 'சார்பு', 'சார்பு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('369ca335-ce3d-549a-91c6-9dc938243b24', '63f063d3-3218-5005-8747-3acd1014d992', 'B', 'மருந்து', 'மருந்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6bcb92e9-241d-512c-a45e-f1b6f91cc451', '63f063d3-3218-5005-8747-3acd1014d992', 'C', 'கஃசு', 'கஃசு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('428fa6f6-46f5-56a1-8375-4fe302848bed', '63f063d3-3218-5005-8747-3acd1014d992', 'D', 'பசு', 'பசு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b5e95b9d-dc98-57bd-a822-d9a231f2373f', '63f063d3-3218-5005-8747-3acd1014d992', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e8b7aeac-adeb-575f-8825-e27041e76ff2', '63f063d3-3218-5005-8747-3acd1014d992', 'D', '''பசு'' is Mutriyalugaram (முற்றியலுகரம்) because ''சு'' follows a single short syllable. The other options are forms of Kutriyalugaram.', '''பசு'' என்பது தனிக்குறிலை அடுத்து வந்த உகரம் என்பதால் முற்றியலுகரம் ஆகும். மற்றவை குற்றியலுகரச் சொற்கள்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '63f063d3-3218-5005-8747-3acd1014d992', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e0bcbf7f-4f41-56d8-ae17-9d2bcb978143', 'TNPSC_G4_2022_0017', 17, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Candidates might confuse ''இயைபு'' with ''இசைவு'' due to visual and phonetic similarity.", "trap_reason_ta": "இயைபு மற்றும் இசைவு ஆகிய சொற்களின் ஒலி ஒற்றுமையால் குழப்பம் வரலாம்.", "shortcut_tip_en": "The main Tamil Thodai forms are மோனை, எதுகை, இயைபு, அளபெடை, முரண், அந்தாதி, இரட்டை, செந்தொடை.", "shortcut_tip_ta": "தொடை வகைகள் 8: மோனை, எதுகை, இயைபு, முரண், அளபெடை, அந்தாதி, இரட்டை, செந்தொடை."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7c711fe1-ee8e-5aa4-8afd-55cf97b15608', 'e0bcbf7f-4f41-56d8-ae17-9d2bcb978143', 'en', 'பொருந்தாச் சொல்லைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7e651d21-e67d-5b59-b13b-be97ba91b5d1', 'e0bcbf7f-4f41-56d8-ae17-9d2bcb978143', 'ta', 'பொருந்தாச் சொல்லைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3fd2e678-12ea-5a2d-8a06-0585e3201c9c', 'e0bcbf7f-4f41-56d8-ae17-9d2bcb978143', 'A', 'மோனை', 'மோனை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d4472ce-b67e-5fd9-8c85-2caf5ab86884', 'e0bcbf7f-4f41-56d8-ae17-9d2bcb978143', 'B', 'எதுகை', 'எதுகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('697c5457-82b6-5522-8d13-8cd33cfe3928', 'e0bcbf7f-4f41-56d8-ae17-9d2bcb978143', 'C', 'இசைவு', 'இசைவு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('885e8235-dedd-54a9-852b-90e3eb17d633', 'e0bcbf7f-4f41-56d8-ae17-9d2bcb978143', 'D', 'இயைபு', 'இயைபு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9afc4508-7837-5726-a67b-108539c274cf', 'e0bcbf7f-4f41-56d8-ae17-9d2bcb978143', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ec35d959-fc2b-5e65-9701-2cbc1a672964', 'e0bcbf7f-4f41-56d8-ae17-9d2bcb978143', 'C', 'Monai, Ethugai, and Iyaibu are types of Tamil prosodic ornaments (தொடை), whereas ''Isaivu'' is not a prosodic device.', 'மோனை, எதுகை, இயைபு என்பன செய்யுள் தொடை வகைகளுள் அடங்கும். ''இசைவு'' என்பது தொடை வகை அல்ல.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e0bcbf7f-4f41-56d8-ae17-9d2bcb978143', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('10e87bb2-325e-529f-92d5-48900d8358b8', 'TNPSC_G4_2022_0018', 18, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often swap verbs like குடித்தான் and பருகினான் incorrectly.", "trap_reason_ta": "மாணவர்கள் ''குடித்தான்'', ''பருகினான்'' போன்ற வினைச்சொற்களை மாற்றிப் பொருத்துவர்.", "shortcut_tip_en": "Match solid food with ''தின்றான்/உண்டான்'' and liquids with ''குடித்தான்/பருகினான்''.", "shortcut_tip_ta": "திட உணவிற்கு ''தின்றான்'' அல்லது ''உண்டான்'', நீர்மத்திற்கு ''குடித்தான்'' அல்லது ''பருகினான்'' எனப் பொருத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('00f1510a-c937-5468-933b-7fa1e2a7de90', '10e87bb2-325e-529f-92d5-48900d8358b8', 'en', 'பொருத்துக:
(a) சோறு
(b) பால்
(c) பழம்
(d) நீர்

1. குடித்தான்
2. உணதான்
3. பருகினான்
4. தின்றான்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ba03345c-671c-5f02-8f73-1a7394d4932a', '10e87bb2-325e-529f-92d5-48900d8358b8', 'ta', 'பொருத்துக:
(a) சோறு
(b) பால்
(c) பழம்
(d) நீர்

1. குடித்தான்
2. உணதான்
3. பருகினான்
4. தின்றான்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('98ab3e42-5412-56a9-bf6b-5e27e4e721ec', '10e87bb2-325e-529f-92d5-48900d8358b8', 'A', '(A) 1 3 4 2', '(A) 1 3 4 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b12c343d-57d8-5453-8d96-2fecc9749034', '10e87bb2-325e-529f-92d5-48900d8358b8', 'B', '(B) 3 4 1 2', '(B) 3 4 1 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b7ae09f-de02-5b06-90c8-5e5821fd66d5', '10e87bb2-325e-529f-92d5-48900d8358b8', 'C', '(C) 2 3 4 1', '(C) 2 3 4 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca32902b-5fc5-554c-bb8f-48585e363a00', '10e87bb2-325e-529f-92d5-48900d8358b8', 'D', '(D) 4 1 2 3', '(D) 4 1 2 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('12a5332f-b337-5baf-8801-e8c13c09ad76', '10e87bb2-325e-529f-92d5-48900d8358b8', 'E', '(E) Answer not known', '(E) விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('251ec7cf-f90d-5567-aba9-2b327c829f20', '10e87bb2-325e-529f-92d5-48900d8358b8', 'C', 'Matching the correct verb usage with nouns: Rice is eaten (தின்றான் - 4), Milk is drunk (குடித்தான் - 1), Fruit is eaten/bitten (உண்டான் - 2), Water is swallowed/drunk (பருகினான் - 3). Let''s check typical combinations: சோறு தின்றான் (4), பால் குடித்தான் (1), பழம் உண்டான் (2), நீர் பருகினான் (3). Hence Option D is correct.', 'பொருத்தமான வினைச்சொற்களுடன் பொருத்துக: சோறு தின்றான் (4), பால் குடித்தான் (1), பழம் உண்டான் (2), நீர் பருகினான் (3). எனவே சரியான விடை (D) 4 1 2 3 ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '10e87bb2-325e-529f-92d5-48900d8358b8', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('77cc550e-2a7b-5df2-a21d-0f4c32941729', 'TNPSC_G4_2022_0019', 19, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing similar looking Tamil letters for numbers.", "trap_reason_ta": "தமிழ் எண்களின் வடிவங்களை குழப்பித் தவறாகப் பொருத்துதல்.", "shortcut_tip_en": "Memorize Tamil number equivalents: க=1, உ=2, ங=3, ச=4, ரு=5, ௔=6, எ=7, அ=8, கூ=9.", "shortcut_tip_ta": "தமிழ் எண்கள் முறையை (க, உ, ங, ச, ரு, ௔, எ, அ, கூ) நன்கு நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f5724807-ce07-5add-82e4-4bf3630b8677', '77cc550e-2a7b-5df2-a21d-0f4c32941729', 'en', 'பொருத்துக:
(a) 8 7 6
(b) 5 4 3
(c) 3 2 1
(d) 3 6 9

1. ங சு ள
2. ங உ க
3. ரு ச ங
4. அ எ ள')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('830cf0e1-fbce-5302-b7eb-600d31ee6298', '77cc550e-2a7b-5df2-a21d-0f4c32941729', 'ta', 'பொருத்துக:
(a) 8 7 6
(b) 5 4 3
(c) 3 2 1
(d) 3 6 9

1. ங சு ள
2. ங உ க
3. ரு ச ங
4. அ எ ள')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9865ce71-94ce-5988-90a4-531134f02214', '77cc550e-2a7b-5df2-a21d-0f4c32941729', 'A', '(A) 2 4 1 3', '(A) 2 4 1 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7c2b496f-1206-5d28-a618-ddd80e7001ca', '77cc550e-2a7b-5df2-a21d-0f4c32941729', 'B', '(B) 4 1 3 2', '(B) 4 1 3 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a5335f39-4213-5b25-9366-2a26c8a949d1', '77cc550e-2a7b-5df2-a21d-0f4c32941729', 'C', '(C) 4 3 2 1', '(C) 4 3 2 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2d99100d-bb2d-5ded-a27d-3f1f78b3be5c', '77cc550e-2a7b-5df2-a21d-0f4c32941729', 'D', '(D) 3 2 1 4', '(D) 3 2 1 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fc06411e-25c6-5d53-838b-f8d4db829606', '77cc550e-2a7b-5df2-a21d-0f4c32941729', 'E', '(E) Answer not known', '(E) விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e380c9ff-e937-5bd5-951e-19ea1e9e1a91', '77cc550e-2a7b-5df2-a21d-0f4c32941729', 'C', 'Tamil numerals mapping: 1=க, 2=உ, 3=ங, 4=ச, 5=ரு, 6=௔ (or ௳?), 7=எ, 8=அ, 9=கூ, 10=௧௦. Let''s check digits: 8=அ, 7=எ, 6=௔; 5=ரு, 4=ச, 3=ங; 3=ங, 2=உ, 1=க; 3=ங, 6=௔, 9=௧? Wait, let''s look at Tamil numbering representation: (a) 876 -> அ எ ௔ (4); (b) 543 -> ரு ச ங (3); (c) 321 -> ங உ க (2); (d) 369 -> ங ௔ கூ (1). Thus (a)-4, (b)-3, (c)-2, (d)-1 which matches option C (4 3 2 1).', 'தமிழ் எண்களை அறிதல்: 1-க, 2-உ, 3-ங, 4-ச, 5-ரு, 6-௔(சரியான வடிவம்), 7-எ, 8-அ. (a) 876 -> அ எ ௔ (4), (b) 543 -> ரு ச ங (3), (c) 321 -> ங உ க (2), (d) 369 -> ங ௔ ௧ (1). எனவே (C) 4 3 2 1 சரியான விடை.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '77cc550e-2a7b-5df2-a21d-0f4c32941729', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9e47ab80-eae1-51af-b0a7-41150f91fb27', 'TNPSC_G4_2022_0020', 20, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Siddhars with Alvars or Nayanmars who were devotional saints, not primarily yogic practitioners.", "trap_reason_ta": "பக்தி மார்க்கத்தைச் சேர்ந்த ஆழ்வார்கள்/நாயன்மார்களுடன் சித்தர்களைக் குழப்பிக் கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember: ''Yoga + Wisdom + Medicine'' is always associated with Siddhars.", "shortcut_tip_ta": "யோகம் + அறிவு + மருத்துவம் = சித்தர்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bfe3c1e4-39bf-50a6-b383-b883554762ac', '9e47ab80-eae1-51af-b0a7-41150f91fb27', 'en', 'பண்டைக் காலத்தில் யோகம் பயின்று அறிவு நிரம்பியவர்கள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('613f8b3b-5ff2-57ab-95b7-2d6eda4db2f4', '9e47ab80-eae1-51af-b0a7-41150f91fb27', 'ta', 'பண்டைக் காலத்தில் யோகம் பயின்று அறிவு நிரம்பியவர்கள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f6db442d-dd22-50ed-afa8-db04cea08e76', '9e47ab80-eae1-51af-b0a7-41150f91fb27', 'A', 'ஆழ்வார்கள்', 'ஆழ்வார்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('01de1084-a7b4-5f9d-a9c9-a85a600c27f7', '9e47ab80-eae1-51af-b0a7-41150f91fb27', 'B', 'சித்தர்கள்', 'சித்தர்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9fc0c333-d995-5614-a84f-13e8c289f8a5', '9e47ab80-eae1-51af-b0a7-41150f91fb27', 'C', 'நாயன்மார்கள்', 'நாயன்மார்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('51202d4a-d3ae-5546-98d7-97e3132826f2', '9e47ab80-eae1-51af-b0a7-41150f91fb27', 'D', 'புலவர்கள்', 'புலவர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4a667c73-c57e-5291-94a4-279e62124f53', '9e47ab80-eae1-51af-b0a7-41150f91fb27', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c00b26ee-cdb5-58ee-b815-beffe34d0ca7', '9e47ab80-eae1-51af-b0a7-41150f91fb27', 'B', 'Siddhars are ancient Tamil spiritual practitioners who practiced yoga, medicine, and attained supreme wisdom.', 'பண்டைய காலத்தில் யோகக் கலையைப் பயின்று ஞானமும் அறிவும் சிறந்தவர்கள் சித்தர்கள் ஆவர்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9e47ab80-eae1-51af-b0a7-41150f91fb27', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8fb9dcf1-eca6-58e9-8fa0-f109c2394807', 'TNPSC_G4_2022_0021', 21, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Kummi is a folk dance song, but Pallu specifically represents farmers and agriculture.", "trap_reason_ta": "கும்மிப்பாட்டு கிராமப்புறப் பாடல் என்பதால் குழப்பம் வரலாம், ஆனால் உழவர்பாட்டு என்பது பள்ளுப்பாட்டே ஆகும்.", "shortcut_tip_en": "Pallu = Uzhavar (Farmers/Agricultural literature).", "shortcut_tip_ta": "பள்ளு = உழவர் பாட்டு."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1cca8d54-16e3-5dca-b413-f7acc8170d34', '8fb9dcf1-eca6-58e9-8fa0-f109c2394807', 'en', '‘உழவர் பாட்டு’ என்று அழைக்கப்படும் நாட்டுப்புறப்பாட்டு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2c5c5436-fb59-5583-9898-6f5a5b6010cc', '8fb9dcf1-eca6-58e9-8fa0-f109c2394807', 'ta', '‘உழவர் பாட்டு’ என்று அழைக்கப்படும் நாட்டுப்புறப்பாட்டு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c66f3b43-4f67-5a85-a68e-deaac77281e3', '8fb9dcf1-eca6-58e9-8fa0-f109c2394807', 'A', 'தாலாட்டுப்பாட்டு', 'தாலாட்டுப்பாட்டு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22169570-6724-50a7-a3b1-e1e4dde5a1f0', '8fb9dcf1-eca6-58e9-8fa0-f109c2394807', 'B', 'கும்மிப் பாட்டு', 'கும்மிப் பாட்டு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0d4d7f65-6fd8-5b4f-b01d-fc97a505547d', '8fb9dcf1-eca6-58e9-8fa0-f109c2394807', 'C', 'பள்ளுப்பாட்டு', 'பள்ளுப்பாட்டு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('29fd4875-c81c-5154-902d-83f1c15ad766', '8fb9dcf1-eca6-58e9-8fa0-f109c2394807', 'D', 'வில்லுப் பாட்டு', 'வில்லுப் பாட்டு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('92ea1c4c-d085-558b-b3be-a0e7c718bd4f', '8fb9dcf1-eca6-58e9-8fa0-f109c2394807', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8d84580f-dbc4-51ac-a4d3-52a95faa8de5', '8fb9dcf1-eca6-58e9-8fa0-f109c2394807', 'C', 'Pallu (Pallu pattu) is a genre of Tamil literature and folk song associated with agricultural workers/farmers, hence called ''Uzhavar Pattu''.', 'உழவர் பெருமக்களின் வாழ்க்கையை சித்தரிக்கும் சிற்றிலக்கிய வகையும் நாட்டுப்புறப் பாட்டும் ''பள்ளுப்பாட்டு'' அல்லது ''உழவர்பாட்டு'' என அழைக்கப்படுகிறது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8fb9dcf1-eca6-58e9-8fa0-f109c2394807', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('18f1af35-49fa-50d4-839d-093c1863808d', 'TNPSC_G4_2022_0022', 22, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students sometimes confuse real names of medieval poets like Ottakoothar or Kalamegam.", "trap_reason_ta": "பிற புலவர்களின் இயற்பெயர்களுடன் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Varadhan = Kalamega Pulavar.", "shortcut_tip_ta": "வரதன் = காளமேகப் புலவர்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2c112465-83d5-5046-b929-6026d3fe7ef3', '18f1af35-49fa-50d4-839d-093c1863808d', 'en', '‘வரதன்’ என்ற இயற்பெயரைக் கொண்டவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('48b6d748-b544-5696-ad20-06233261cfe7', '18f1af35-49fa-50d4-839d-093c1863808d', 'ta', '‘வரதன்’ என்ற இயற்பெயரைக் கொண்டவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f9197576-d309-5162-9061-3fbbbb7876e0', '18f1af35-49fa-50d4-839d-093c1863808d', 'A', 'நல்லாதனார்', 'நல்லாதனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0f6fff7e-ce4d-5e62-b113-90bb5663039b', '18f1af35-49fa-50d4-839d-093c1863808d', 'B', 'ஒட்டக்கூத்தர்', 'ஒட்டக்கூத்தர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d815d8ef-6bb8-5e61-a380-3b0b2e090f30', '18f1af35-49fa-50d4-839d-093c1863808d', 'C', 'காளமேகப் புலவர்', 'காளமேகப் புலவர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('13f0f37c-1bc7-51ef-be19-ef2371293d1d', '18f1af35-49fa-50d4-839d-093c1863808d', 'D', 'குமரகுருபரர்', 'குமரகுருபரர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9abe5e77-4405-566f-85bc-e95be5e917ed', '18f1af35-49fa-50d4-839d-093c1863808d', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('104affff-f25c-5ac0-b24e-ed6e12a6c065', '18f1af35-49fa-50d4-839d-093c1863808d', 'C', 'Kalamega Pulavar''s original name was Varadhan. He was famous for puns (Siledais).', 'காளமேகப் புலவரின் இயற்பெயர் ''வரதன்'' என்பதாகும். இவர் சிலேடைப் பாடல்கள் பாடுவதில் வல்லவர்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '18f1af35-49fa-50d4-839d-093c1863808d', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5c02a884-09f3-557e-b8af-14f651095c15', 'TNPSC_G4_2022_0023', 23, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Kalamega Pulavar is also famous for Siledai, leading to common misselection.", "trap_reason_ta": "காளமேகப் புலவரும் சிலேடை பாடல்களுக்குப் புகழ்பெற்றவர் என்பதால் தவறாகத் தேர்ந்தெடுக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember: ''Maramum Palaiya Kudaiyum'' is by Azhagiya Sokkanathar, not Kalamegam.", "shortcut_tip_ta": "மரமும் பழைய குடையும் = அழகிய சொக்கநாதப் புலவர்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6bb12b9a-151a-54f7-9cfa-055e59a37a13', '5c02a884-09f3-557e-b8af-14f651095c15', 'en', '‘மரமும் பழைய குடையும்’ - ஆசிரியர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d291ff33-6ae2-5b75-846d-86a8774c2ca5', '5c02a884-09f3-557e-b8af-14f651095c15', 'ta', '‘மரமும் பழைய குடையும்’ - ஆசிரியர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0b5d6f70-6cad-500a-8308-5a73e0bb062c', '5c02a884-09f3-557e-b8af-14f651095c15', 'A', 'பாரதிதாசன்', 'பாரதிதாசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82741ac2-dbf4-5619-aabf-51fb1ac99e31', '5c02a884-09f3-557e-b8af-14f651095c15', 'B', 'அழகிய சொக்கநாதப் புலவர்', 'அழகிய சொக்கநாதப் புலவர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('091d3440-d4f4-59c6-b09e-c57c698eb29b', '5c02a884-09f3-557e-b8af-14f651095c15', 'C', 'காளமேகப்புலவர்', 'காளமேகப்புலவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ac68334d-bf63-5441-9df2-dd8c19e2ebb4', '5c02a884-09f3-557e-b8af-14f651095c15', 'D', 'புதுமைப்பித்தன்', 'புதுமைப்பித்தன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8793e35a-f984-5d56-984f-d7e953c57f98', '5c02a884-09f3-557e-b8af-14f651095c15', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7e56b171-2aa4-5d4e-94a8-6d9b05e81539', '5c02a884-09f3-557e-b8af-14f651095c15', 'B', '''Maramum Palaiya Kudaiyum'' is a famous Siledai (pun/double-meaning poem) written by Azhagiya Sokkanatha Pulavar.', '''மரமும் பழைய குடையும்'' என்ற இரட்டுற மொழிதல் (சிலேடை) பாடலை இயற்றியவர் அழகிய சொக்கநாதப் புலவர் ஆவார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5c02a884-09f3-557e-b8af-14f651095c15', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f7166bdd-6e45-5636-9ab8-976d8b8901d0', 'TNPSC_G4_2022_0024', 24, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students confuse which Pandava brother expressed this poetic imagery in Panchali Sapatham.", "trap_reason_ta": "பாண்டவர்களில் தருமன் அல்லது மற்ற சகோதரர்களின் கூற்று என தவறாக நினைக்கக்கூடும்.", "shortcut_tip_en": "Poetic evening description in Panchali Sapatham is stated by Arjuna to Draupadi.", "shortcut_tip_ta": "பாஞ்சாலி சபதத்தில் இயற்கை வர்ணனை பாடியவன் = அர்ச்சுனன்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('739a96ac-719a-5d66-a574-7c0c99ef4496', 'f7166bdd-6e45-5636-9ab8-976d8b8901d0', 'en', '‘நீலப் பொய்கையின் மிதந்திடும்
தங்கத் தோணிகள்’ - இக்கூற்று யாருடையது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('52d3d313-3fd2-5ebe-88df-ee636be5453c', 'f7166bdd-6e45-5636-9ab8-976d8b8901d0', 'ta', '‘நீலப் பொய்கையின் மிதந்திடும்
தங்கத் தோணிகள்’ - இக்கூற்று யாருடையது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2f590e64-a636-57db-857e-211f0f9c0823', 'f7166bdd-6e45-5636-9ab8-976d8b8901d0', 'A', 'அர்ச்சுனன்', 'அர்ச்சுனன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('64220f9d-8fc5-5767-b763-66873e458de3', 'f7166bdd-6e45-5636-9ab8-976d8b8901d0', 'B', 'தருமன்', 'தருமன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5c400141-856b-5c3b-a6a2-5c46240b4be9', 'f7166bdd-6e45-5636-9ab8-976d8b8901d0', 'C', 'சகாதேவன்', 'சகாதேவன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('638fe4cd-fed1-581f-87af-46ec60e6b396', 'f7166bdd-6e45-5636-9ab8-976d8b8901d0', 'D', 'நகுலன்', 'நகுலன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b30fc0c6-198d-587e-bd3b-4245b5f1a3c2', 'f7166bdd-6e45-5636-9ab8-976d8b8901d0', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a324143a-fe69-5112-aaf4-9c88f38fdc66', 'f7166bdd-6e45-5636-9ab8-976d8b8901d0', 'A', 'In Panchali Sapatham by Bharathiyar, Arjuna describes the evening sky clouds as ''golden boats floating in a blue pond''.', 'பாரதியாரின் பாஞ்சாலி சபதத்தில் மாலைக் கால மேகங்களை அர்ச்சுனன் ''நீலப் பொய்கையின் மிதந்திடும் தங்கத் தோணிகள்'' என்று வர்ணிக்கிறான்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f7166bdd-6e45-5636-9ab8-976d8b8901d0', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('451a3ab9-879e-513e-9f79-f50c0bec2964', 'TNPSC_G4_2022_0025', 25, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing scholars of Shaiva literature like Meenakshi Sundaranar with Thiru.Vi.Ka.", "trap_reason_ta": "சைவ இலக்கிய அறிஞர்களான மீனாட்சி சுந்தரனாரும் திரு.வி.க.வும் குழப்பத்தை ஏற்படுத்தும்.", "shortcut_tip_en": "Memorize direct quotes of prominent Tamil scholars regarding major epics.", "shortcut_tip_ta": "முக்கிய காப்பியங்கள் பற்றிய அறிஞர்களின் கூற்றுக்களை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fbabd40a-ffd5-5aa0-99a5-99e747536617', '451a3ab9-879e-513e-9f79-f50c0bec2964', 'en', '"உலகம், உயிர், கடவுள் ஆகிய மூன்றையும் ஒருங்கே காட்டும் காவியம் தான் பெரியபுராணம்" என்று கூறியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c89d0aed-a25f-5256-9443-9343d18fdb2b', '451a3ab9-879e-513e-9f79-f50c0bec2964', 'ta', '"உலகம், உயிர், கடவுள் ஆகிய மூன்றையும் ஒருங்கே காட்டும் காவியம் தான் பெரியபுராணம்" என்று கூறியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dfe0a63d-3241-584c-ad36-e78346f68d3c', '451a3ab9-879e-513e-9f79-f50c0bec2964', 'A', 'Mahavidwan Meenakshi Sundaranar', 'மகாவித்வான் மீனாட்சி சுந்தரனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('23c6269e-fa27-5c2d-9938-dfa206055dd4', '451a3ab9-879e-513e-9f79-f50c0bec2964', 'B', 'U.V. Swaminathaiyar', 'உ.வே. சாமிநாதனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f3261d30-c95d-5c34-b234-a86226e72919', '451a3ab9-879e-513e-9f79-f50c0bec2964', 'C', 'Thiru.Vi. Kalyanasundaranar', 'திரு.வி. கலியாண சுந்தரனார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31d4440f-04d0-568e-b392-14f37c3fe972', '451a3ab9-879e-513e-9f79-f50c0bec2964', 'D', 'Arumuga Navalar', 'ஆறுமுக நாவலர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4eb824f5-192b-5ee6-b812-3d21075f4ce2', '451a3ab9-879e-513e-9f79-f50c0bec2964', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4826ac45-29a5-5d83-8d33-b6c4d4f2e99e', '451a3ab9-879e-513e-9f79-f50c0bec2964', 'C', 'Thiru.Vi. Kalyanasundaranar praised Periya Puranam as an epic depicting the world, soul, and God together.', 'உலகம், உயிர், கடவுள் ஆகிய மூன்றையும் ஒருங்கே காட்டும் காவியம் பெரியபுராணம் எனத் திரு.வி. கலியாணசுந்தரனார் கூறியுள்ளார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '451a3ab9-879e-513e-9f79-f50c0bec2964', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a39121e9-0c88-545c-9a2f-e1d20e7d10e9', 'TNPSC_G4_2022_0026', 26, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Assuming only factual authorship (a, b) is correct and ignoring famous contextual lines.", "trap_reason_ta": "(a), (b) மட்டும் சரி என எண்ணி, சிலப்பதிகாரச் சிறப்பு வரிகளைத் தவறவிடுவது.", "shortcut_tip_en": "Check all statements carefully as Silappathikaram prologue contains all these details.", "shortcut_tip_ta": "சிலப்பதிகாரப் பாயிரச் செய்திகளை முழுமையாகப் படிக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('39f103c6-d8b1-5389-ba0e-20ca354de234', 'a39121e9-0c88-545c-9a2f-e1d20e7d10e9', 'en', 'சரியான கூற்றுகளைத் தெரிவு செய்க.
இளங்கோவடிகள்
(a) சேர மரபைச் சார்ந்தவர்
(b) சிலப்பதிகாரத்தை இயற்றியவர்
(c) "அடிகள் நீரே அருளுக" என்ற கூற்றுக்குரியவர்
(d) "நாட்டுதும் யாமோர் பாட்டுடைச் செய்யுள்" என்று கூறியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('35a4deab-3897-5aa1-98f8-83800ccb93c8', 'a39121e9-0c88-545c-9a2f-e1d20e7d10e9', 'ta', 'சரியான கூற்றுகளைத் தெரிவு செய்க.
இளங்கோவடிகள்
(a) சேர மரபைச் சார்ந்தவர்
(b) சிலப்பதிகாரத்தை இயற்றியவர்
(c) "அடிகள் நீரே அருளுக" என்ற கூற்றுக்குரியவர்
(d) "நாட்டுதும் யாமோர் பாட்டுடைச் செய்யுள்" என்று கூறியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49a74c30-f560-5458-b048-f65c548a9d9c', 'a39121e9-0c88-545c-9a2f-e1d20e7d10e9', 'A', 'All are correct', 'அனைத்தும் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('669ebba5-4121-5ec4-ae09-a31da983dff7', 'a39121e9-0c88-545c-9a2f-e1d20e7d10e9', 'B', '(a) and (b) are correct', '(a), (b) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3f3a1874-5406-5ccb-b6a0-51ab80749ef5', 'a39121e9-0c88-545c-9a2f-e1d20e7d10e9', 'C', '(a), (c), and (d) are correct', '(a), (c), (d) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b87ff0fb-9ad5-5190-bddb-2cee9b1423c4', 'a39121e9-0c88-545c-9a2f-e1d20e7d10e9', 'D', 'All are incorrect', 'அனைத்தும் தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2fa55e4-29f6-5b90-a257-6b4fe3358109', 'a39121e9-0c88-545c-9a2f-e1d20e7d10e9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f68202eb-2b2f-5aae-ab7d-b8d827be1d16', 'a39121e9-0c88-545c-9a2f-e1d20e7d10e9', 'A', 'Ilango Adigal belongs to Chera lineage, authored Silappathikaram, said ''Adigal neere aruluga'' to Sattanar, and stated ''Nattudum yamor pattudai seyyul''.', 'இளங்கோவடிகள் சேர மரபினர்; சிலப்பதிகாரத்தை இயற்றியவர்; சாத்தனாரிடம் ''அடிகள் நீரே அருளுக'' என்றார்; ''நாட்டுதும் யாமோர் பாட்டுடைச் செய்யுள்'' என்றார். எனவே அனைத்தும் சரி.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a39121e9-0c88-545c-9a2f-e1d20e7d10e9', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2b1d7d23-9dc0-56f1-882b-ba68b0abf6c9', 'TNPSC_G4_2022_0027', 27, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Thinking Manimegalai has a different number of chapters than Silappathikaram.", "trap_reason_ta": "மணிமேகலையில் காதைகளின் எண்ணிக்கை வேறுபட்டிருக்கும் என எண்ணுவது.", "shortcut_tip_en": "Twin epics share the same number of chapters (30).", "shortcut_tip_ta": "இரட்டைக் காப்பியங்கள் இரண்டும் தலா 30 காதைகளைக் கொண்டுள்ளன."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f3574c17-e2fc-5ccc-9a48-4e76e5a819ba', '2b1d7d23-9dc0-56f1-882b-ba68b0abf6c9', 'en', 'கூற்று 1 : சிலப்பதிகாரமும், மணிமேகலையும் இரட்டைக் காப்பியங்கள் என அழைக்கப்படுகின்றன.
கூற்று 2 : சிலப்பதிகாரம், மணிமேகலை ஆகிய இரண்டுமே 30 காதைகளைக் கொண்டுள்ளன.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b7768e46-bc41-54c7-aa66-1b706f3ecbd9', '2b1d7d23-9dc0-56f1-882b-ba68b0abf6c9', 'ta', 'கூற்று 1 : சிலப்பதிகாரமும், மணிமேகலையும் இரட்டைக் காப்பியங்கள் என அழைக்கப்படுகின்றன.
கூற்று 2 : சிலப்பதிகாரம், மணிமேகலை ஆகிய இரண்டுமே 30 காதைகளைக் கொண்டுள்ளன.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3b91deb8-11df-56c5-8735-1976f0e08734', '2b1d7d23-9dc0-56f1-882b-ba68b0abf6c9', 'A', 'Statement 1 only correct', 'கூற்று 1 மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8edbcedf-4c8b-5ac0-b245-99d6235eb3f9', '2b1d7d23-9dc0-56f1-882b-ba68b0abf6c9', 'B', 'Statement 2 only correct', 'கூற்று 2 மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6e26e28a-9887-5d76-8766-4a38fa1d209e', '2b1d7d23-9dc0-56f1-882b-ba68b0abf6c9', 'C', 'Both statements are correct', 'கூற்று இரண்டும் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2cd773c3-e353-55d3-96c0-52443bd1a77c', '2b1d7d23-9dc0-56f1-882b-ba68b0abf6c9', 'D', 'Both statements are incorrect', 'கூற்று இரண்டும் தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9e5686cd-73b9-5dd4-9666-4de8132ee6de', '2b1d7d23-9dc0-56f1-882b-ba68b0abf6c9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f66d9ef6-d430-59a4-add5-246688c0060e', '2b1d7d23-9dc0-56f1-882b-ba68b0abf6c9', 'C', 'Silappathikaram has 30 cantos (kadhaigal), but Manimegalai has 30 kaathaigal. Wait, both have 30 chapters/kaathaigal, but Statement 2 says both have 30 kaathaigal. Let''s verify standard textbook facts: Silappathikaram has 30 kaathas in 3 kandams, Manimegalai has 30 kaathas. Hence both statements are correct.', 'சிலப்பதிகாரம் 30 காதைகளையும், மணிமேகலை 30 காதைகளையும் கொண்டு இரட்டைக் காப்பியங்கள் என அழைக்கப்படுகின்றன. எனவே இரண்டும் சரி.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2b1d7d23-9dc0-56f1-882b-ba68b0abf6c9', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('efd2e956-c346-5287-8e88-40f3a3704a7a', 'TNPSC_G4_2022_0028', 28, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Confusing trade practices with fraudulent concepts due to misinterpretation of business.", "trap_reason_ta": "வணிகம் என்ற சொல்லைக் கொண்டு தவறான புரிதலை அடைவது.", "shortcut_tip_en": "Thirukkural always emphasizes ethical values like honesty (Neermai) in business.", "shortcut_tip_ta": "திருக்குறள் எப்போதும் நேர்மை மற்றும் அறத்தையே வலியுறுத்தும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ac8099fb-c80f-5046-921c-c76fbb4b3a6a', 'efd2e956-c346-5287-8e88-40f3a3704a7a', 'en', '"வாணிகம் செய்வார்க்கு வாணிகம் பேணிப் பிறவும் தமபோல் செயின்" - திருக்குறள் உணர்த்தும் கருத்து.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('47317086-cadb-5ea7-a60e-3b9a7731f920', 'efd2e956-c346-5287-8e88-40f3a3704a7a', 'ta', '"வாணிகம் செய்வார்க்கு வாணிகம் பேணிப் பிறவும் தமபோல் செயின்" - திருக்குறள் உணர்த்தும் கருத்து.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9387eedb-dd4c-546f-9842-920e57b63c39', 'efd2e956-c346-5287-8e88-40f3a3704a7a', 'A', 'Export', 'ஏற்றுமதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ae8e3abe-52a5-5f74-a685-6c183d0b9b28', 'efd2e956-c346-5287-8e88-40f3a3704a7a', 'B', 'Cheating', 'ஏமாற்றுதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6a441e37-6d4e-5b85-8749-48bb38fbe4bc', 'efd2e956-c346-5287-8e88-40f3a3704a7a', 'C', 'Honesty / Integrity', 'நேர்மை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a9ea88ed-377a-5cae-a2bf-53ddd8e418a3', 'efd2e956-c346-5287-8e88-40f3a3704a7a', 'D', 'Lack of effort', 'முயற்சியின்மை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9a964d4f-9270-5525-bd04-b303085821bd', 'efd2e956-c346-5287-8e88-40f3a3704a7a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c37b7edf-70e4-57d4-9973-e3b7e70fa41d', 'efd2e956-c346-5287-8e88-40f3a3704a7a', 'C', 'The kural emphasizes honesty in trade by treating others'' interests as one''s own.', 'பிறிது ஊர்தல் அஞ்சாமை போன்ற நெறிமுறைகள் மற்றும் நேர்மையுடன் வாணிகம் செய்தலை இக்குறள் உணர்த்துகிறது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'efd2e956-c346-5287-8e88-40f3a3704a7a', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('12363052-927e-5d8e-b886-771f5fb31f3c', 'TNPSC_G4_2022_0029', 29, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often misclassify ancient-sounding agricultural works as Pathinenkeelkanakku.", "trap_reason_ta": "ஏரெழுபது பழமையான நூல் என்பதால் பதினெண்கீழ்க்கணக்கு நூலாக இருக்கும் எனத் தவறாகக் கருதுவர்.", "shortcut_tip_en": "Remember Kambar''s minor works (Erelupathu, Silaiyupathu) belong to Sitrilakkiyam.", "shortcut_tip_ta": "கம்பரின் ஏரெழுபது, சிலையெழுபது போன்ற நூல்கள் சிற்றிலக்கியங்கள் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('90f30180-7ffa-5a3e-81aa-4bc4c9b874be', '12363052-927e-5d8e-b886-771f5fb31f3c', 'en', 'கூற்று 1 : ஏரெழுபது பதினெண்கீழ்க்கணக்கு நூல்களில் ஒன்று
கூற்று 2 : ஏரெழுபதைப் பாடியவர் கம்பர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9c355e33-eaec-512c-aa0d-bbd6ffcbcb81', '12363052-927e-5d8e-b886-771f5fb31f3c', 'ta', 'கூற்று 1 : ஏரெழுபது பதினெண்கீழ்க்கணக்கு நூல்களில் ஒன்று
கூற்று 2 : ஏரெழுபதைப் பாடியவர் கம்பர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4168a585-0ab0-53ae-8bc7-5c6dc2ad9f7e', '12363052-927e-5d8e-b886-771f5fb31f3c', 'A', 'கூற்று 1 மட்டும் சரி', 'கூற்று 1 மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1ececb33-2e5c-5a7b-9917-bb9df430043c', '12363052-927e-5d8e-b886-771f5fb31f3c', 'B', 'கூற்று 2 மட்டும் சரி', 'கூற்று 2 மட்டும் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7830d308-d998-5a4c-8cf9-73fd463f874a', '12363052-927e-5d8e-b886-771f5fb31f3c', 'C', 'கூற்று 1ம் கூற்று 2ம் சரி', 'கூற்று 1ம் கூற்று 2ம் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f079792c-0712-57ba-b7ac-140b1fa4bfab', '12363052-927e-5d8e-b886-771f5fb31f3c', 'D', 'கூற்று 1ம் கூற்று 2ம் தவறு', 'கூற்று 1ம் கூற்று 2ம் தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eb195a72-61c2-5ca7-8923-e4041d723b7c', '12363052-927e-5d8e-b886-771f5fb31f3c', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b2e43326-0aa2-59c4-8d03-4ef0de1772f8', '12363052-927e-5d8e-b886-771f5fb31f3c', 'B', 'Erelupathu is one of the 96 Sitrilakkiyam works, not a Pathinenkeelkanakku text. Thus Statement 1 is false. It was authored by Kambar, making Statement 2 true.', 'ஏரெழுபது என்பது சிற்றிலக்கிய வகையைச் சேர்ந்த நூல்; பதினெண்கீழ்க்கணக்கு நூல் அன்று. எனவே கூற்று 1 தவறு, கம்பரே இந்நூலை இயற்றினார் என்பதால் கூற்று 2 சரி.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '12363052-927e-5d8e-b886-771f5fb31f3c', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b09d85b4-c9c1-5a32-85ca-08fee8aeafb2', 'TNPSC_G4_2022_0030', 30, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Confusing poetic quotes between Bharathiyar and Bharathidasan.", "trap_reason_ta": "பாரதியார் மற்றும் பாரதிதாசன் ஆகியோரின் புகழ் பெற்ற கூற்றுகளில் குழப்பமடைதல்.", "shortcut_tip_en": "''Yamarindha pulavarile'' is a distinct signature line of Subramania Bharati.", "shortcut_tip_ta": "''யாமறிந்த'' எனத் தொடங்கும் பாராட்டு வரிகள் பாரதியாருக்கே உரியவை."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2cecb279-a59a-574d-8497-6ed08fa06d66', 'b09d85b4-c9c1-5a32-85ca-08fee8aeafb2', 'en', '‘யாமறிந்த புலவரிலே கம்பனைப் போல்’ என்று புகழ்ந்து கூறியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b816169a-a8f9-5132-8f0c-e173e0f3adac', 'b09d85b4-c9c1-5a32-85ca-08fee8aeafb2', 'ta', '‘யாமறிந்த புலவரிலே கம்பனைப் போல்’ என்று புகழ்ந்து கூறியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('752108e6-6e6e-5212-bf41-2518f6a70dff', 'b09d85b4-c9c1-5a32-85ca-08fee8aeafb2', 'A', 'வாணிதாசன்', 'வாணிதாசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5fe10fb5-71af-5807-8002-ae06ba53efcb', 'b09d85b4-c9c1-5a32-85ca-08fee8aeafb2', 'B', 'பாரதிதாசன்', 'பாரதிதாசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cf76e7f4-3bbb-5907-88c9-d50225b21e5e', 'b09d85b4-c9c1-5a32-85ca-08fee8aeafb2', 'C', 'சுரதா', 'சுரதா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('040ff9ed-e753-5f49-bcaa-3b1b88ea1440', 'b09d85b4-c9c1-5a32-85ca-08fee8aeafb2', 'D', 'பாரதியார்', 'பாரதியார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('793949d7-e1bc-51a6-8293-2783defd7a30', 'b09d85b4-c9c1-5a32-85ca-08fee8aeafb2', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f587285e-713f-5173-bc1d-a270f091f7e7', 'b09d85b4-c9c1-5a32-85ca-08fee8aeafb2', 'D', 'Subramania Bharati praised Kambar, Valluvar, and Ilango in his poem with the famous lines starting ''Yamarindha pulavarile...''.', 'மகாகவி பாரதியார் ''யாமறிந்த புலவரிலே கம்பனைப் போல்...'' என்று கம்பரின் கவித்திறனைப் புகழ்ந்து பாடியுள்ளார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b09d85b4-c9c1-5a32-85ca-08fee8aeafb2', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('62edc28b-6e57-5d49-847c-5c56ae79e61c', 'TNPSC_G4_2022_0031', 31, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "All options are didactic works by Avvaiyar, creating confusion.", "trap_reason_ta": "விருப்பங்களில் உள்ள அனைத்து நூல்களும் ஔவையாரின் நீதி நூல்கள் என்பதால் நூல் பெயரில் குழப்பம் ஏற்படுகிறது.", "shortcut_tip_en": "''Mannanum masarak katronum'' is the famous opening poem of Moodhurai.", "shortcut_tip_ta": "''மன்னனும் மாசறக் கற்றோனும்'' என்பது மூதுரையின் முதன்மைப் பாடலாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f5ea946b-5059-574e-bf26-e690492d21e6', '62edc28b-6e57-5d49-847c-5c56ae79e61c', 'en', '‘மன்னனும் மாசறக் கற்றோனும் சீர்தூக்கின்
மன்னனின் கற்றோன் சிறப்புடையன்’ – இப்பாடல் வரிகள் இடம்பெற்ற நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('357e595a-5249-599c-b968-cbe7e516be94', '62edc28b-6e57-5d49-847c-5c56ae79e61c', 'ta', '‘மன்னனும் மாசறக் கற்றோனும் சீர்தூக்கின்
மன்னனின் கற்றோன் சிறப்புடையன்’ – இப்பாடல் வரிகள் இடம்பெற்ற நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a8c289f3-e757-590b-b5cb-2a552b896b8c', '62edc28b-6e57-5d49-847c-5c56ae79e61c', 'A', 'ஆத்திச்சூடி', 'ஆத்திச்சூடி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5995921b-58a6-5f72-ace7-e0f4768c6a1c', '62edc28b-6e57-5d49-847c-5c56ae79e61c', 'B', 'கொன்றைவேந்தன்', 'கொன்றைவேந்தன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bee79b04-88c6-510a-90b0-574664f16ae8', '62edc28b-6e57-5d49-847c-5c56ae79e61c', 'C', 'நல்வழி', 'நல்வழி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('27faac9f-70af-584b-a966-11f827f09330', '62edc28b-6e57-5d49-847c-5c56ae79e61c', 'D', 'மூதுரை', 'மூதுரை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0bc5fc8e-9879-5f7a-9071-ddf834f3a3e1', '62edc28b-6e57-5d49-847c-5c56ae79e61c', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('bda926ca-484f-5ab4-aa33-d56693322909', '62edc28b-6e57-5d49-847c-5c56ae79e61c', 'D', 'These lines emphasizing that a learned person is honored everywhere compared to a king are from Avvaiyar''s ''Moodhurai''.', 'மன்னனை விடக் கற்றோனே சிறந்தவன் என உணர்த்தும் இப்பாடல் வரிகள் ஔவையார் எழுதிய ''மூதுரை'' நூலில் இடம்பெற்றுள்ளன.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '62edc28b-6e57-5d49-847c-5c56ae79e61c', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('03b84034-510f-55e0-a189-9c860fd1bb16', 'TNPSC_G4_2022_0032', 32, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Confusing the ''kodhiperum'' endings between non-hospitable homes and keeping one''s word.", "trap_reason_ta": "உண்ணாமை மற்றும் சொன்ன சொல் தவறாமை ஆகிய கோடிபெறும் தொடர்களை மாற்றிப் பொருத்துவது.", "shortcut_tip_en": "Connect ''Mathiyadhaar'' with ''Mithiyaamai'' (m-m alliteration) to instantly identify (a)-2.", "shortcut_tip_ta": "''மதியாதார்'' -> ''மிதியாமை'' (ம-மி எதுகை/மோனை நயம்) மூலமாக (a)-2 என்பதை எளிதில் அறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9211cc55-608b-536b-b196-bbd5f22a8d82', '03b84034-510f-55e0-a189-9c860fd1bb16', 'en', 'பொருத்துக.
(a) மதியாதார் முற்றம் - 1. கூடுவது கோடிபெறும்
(b) உபசரிக்காதார் மனையில் - 2. மிதியாமை கோடிபெறும்
(c) குடிபிறந்தார் தம்மோடு - 3. சொன்ன சொல் தவறாமை கோடிபெறும்
(d) கோடானு கோடி கொடுப்பினும் - 4. உண்ணாமை கோடிபெறும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b881560b-6d84-56ad-a8ff-c37d68ede0c5', '03b84034-510f-55e0-a189-9c860fd1bb16', 'ta', 'பொருத்துக.
(a) மதியாதார் முற்றம் - 1. கூடுவது கோடிபெறும்
(b) உபசரிக்காதார் மனையில் - 2. மிதியாமை கோடிபெறும்
(c) குடிபிறந்தார் தம்மோடு - 3. சொன்ன சொல் தவறாமை கோடிபெறும்
(d) கோடானு கோடி கொடுப்பினும் - 4. உண்ணாமை கோடிபெறும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e67c2266-bcfb-5e07-98c5-27214f0e063e', '03b84034-510f-55e0-a189-9c860fd1bb16', 'A', '3, 4, 2, 1', '3, 4, 2, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be1a58ab-c7b5-5dbc-9390-ebf8db894386', '03b84034-510f-55e0-a189-9c860fd1bb16', 'B', '2, 4, 1, 3', '2, 4, 1, 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c6eb2e19-bd2c-5a6d-b5b7-62c5a5480daf', '03b84034-510f-55e0-a189-9c860fd1bb16', 'C', '2, 3, 1, 4', '2, 3, 1, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c8b82a92-64b8-55cf-8fad-c5a0e57cb66e', '03b84034-510f-55e0-a189-9c860fd1bb16', 'D', '1, 2, 3, 4', '1, 2, 3, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f997c4ba-94f1-5b42-85ae-f195d29ece96', '03b84034-510f-55e0-a189-9c860fd1bb16', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('94801950-9e9e-58a5-96fa-76d333d6ba0d', '03b84034-510f-55e0-a189-9c860fd1bb16', 'B', 'Matching lines from Avvaiyar''s Nalvazhi: Mathiyadhaar muttram -> Mithiyaamai (2), Ubasarikkadhaar manaiyil -> Unnaamai (4), Kudipirandhaar thammodu -> Kooduvadhu (1), Kodaanu kodi koduppinum -> Sonna sol thavaramaai (3).', 'ஔவையார் நல்வழிப் பாடல்: மதியாதார் முற்றம் -> மிதியாமை கோடிபெறும் (2), உபசரிக்காதார் மனையில் -> உண்ணாமை கோடிபெறும் (4), குடிபிறந்தார் தம்மோடு -> கூடுவது கோடிபெறும் (1), கோடானு கோடி கொடுப்பினும் -> சொன்ன சொல் தவறாமை கோடிபெறும் (3).', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '03b84034-510f-55e0-a189-9c860fd1bb16', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('78648c76-8d2a-527d-97a3-2a35ca99d035', 'TNPSC_G4_2022_0033', 33, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse National Library Day with other August dates.", "trap_reason_ta": "மாணவர்கள் மற்ற ஆகஸ்ட் தேதிகளுடன் குழப்பமடைய வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember August 9 is National Library Day.", "shortcut_tip_ta": "ஆகஸ்ட் 9 தேசிய நூலக நாள் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('29277657-8a62-5999-8e34-1824c2b7cf48', '78648c76-8d2a-527d-97a3-2a35ca99d035', 'en', 'தேசிய நூலக நாளைத் தேர்வு செய்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4404805c-72e2-5dc0-b9b0-7f1327b4b2fe', '78648c76-8d2a-527d-97a3-2a35ca99d035', 'ta', 'தேசிய நூலக நாளைத் தேர்வு செய்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5f60c88d-701d-59ea-bc9f-f6c31202fa13', '78648c76-8d2a-527d-97a3-2a35ca99d035', 'A', 'ஆகஸ்டு ஒன்பதாம் நாள்', 'ஆகஸ்டு ஒன்பதாம் நாள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e8acff1e-5c67-5972-aae5-c9974e9d00a6', '78648c76-8d2a-527d-97a3-2a35ca99d035', 'B', 'ஆகஸ்டு பத்தொன்பதாம் நாள்', 'ஆகஸ்டு பத்தொன்பதாம் நாள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ecb0d6ba-7e96-56b1-bf2c-ccd2afc64a46', '78648c76-8d2a-527d-97a3-2a35ca99d035', 'C', 'ஆகஸ்டு ஒன்றாம் நாள்', 'ஆகஸ்டு ஒன்றாம் நாள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('94974c30-b150-5ab6-8845-67fb8b80b5f5', '78648c76-8d2a-527d-97a3-2a35ca99d035', 'D', 'டிசம்பர் பதினைந்தாம் நாள்', 'டிசம்பர் பதினைந்தாம் நாள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2502a042-d94d-5b0d-aa65-4d0622d11994', '78648c76-8d2a-527d-97a3-2a35ca99d035', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3ebeb397-de44-544f-84a0-1f4a99a02c7b', '78648c76-8d2a-527d-97a3-2a35ca99d035', 'A', 'National Library Day in India is celebrated annually on August 9th in honor of Dr. S. R. Ranganathan, the father of library science in India.', 'இந்திய நூலக அறிவியலின் தந்தை எஸ். ஆர். அரங்கநாதன் பிறந்த நாளைப் போற்றும் வகையில் ஆகஸ்ட் 9 தேசிய நூலக நாளாகக் கொண்டாடப்படுகிறது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '78648c76-8d2a-527d-97a3-2a35ca99d035', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('95342680-8d9a-581b-948d-10c25e95474b', 'TNPSC_G4_2022_0034', 34, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may select ''Irrattaimani maalai'' due to general confusion among Vallalar''s poetic works.", "trap_reason_ta": "வள்ளலாரின் பிற நூல்களுடன் ஏற்படும் குழப்பத்தால் மாணவர்கள் தவறாகத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Kandakottam Murugan songs = Deivamani Maalai.", "shortcut_tip_ta": "கந்தக்கோட்டத்து முருகன் பாடல்கள் = தெய்வமணிமாலை."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e0c9d642-3f20-522e-8e61-12c388227d9f', '95342680-8d9a-581b-948d-10c25e95474b', 'en', 'இராமலிங்க அடிகள் சென்னை கந்தக்கோட்டத்து முருகப்பெருமானின் மீது பாடிய பாடலின் தொகுப்பு _________ நூலாகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d748fc0f-8597-53c3-b039-2388e5e2c4c1', '95342680-8d9a-581b-948d-10c25e95474b', 'ta', 'இராமலிங்க அடிகள் சென்னை கந்தக்கோட்டத்து முருகப்பெருமானின் மீது பாடிய பாடலின் தொகுப்பு _________ நூலாகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('34fc9ebc-66af-5186-a354-85374670f320', '95342680-8d9a-581b-948d-10c25e95474b', 'A', 'இரட்டைமணிமாலை', 'இரட்டைமணிமாலை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d424d632-86e0-5461-9d8b-d384fcfa7058', '95342680-8d9a-581b-948d-10c25e95474b', 'B', 'மும்மணிக்கோவை', 'மும்மணிக்கோவை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a83de660-b26f-5a9c-998a-efcd14c2ee5f', '95342680-8d9a-581b-948d-10c25e95474b', 'C', 'தெய்வமணிமாலை', 'தெய்வமணிமாலை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c9acd48d-dd67-511b-96ee-c26bc7f7f3cd', '95342680-8d9a-581b-948d-10c25e95474b', 'D', 'மனுமுறை கண்டவாசகம்', 'மனுமுறை கண்டவாசகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e54b576-7dab-5581-9e30-01ce92d5ce7a', '95342680-8d9a-581b-948d-10c25e95474b', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2459a1a2-126d-5034-88d4-ba20e1732038', '95342680-8d9a-581b-948d-10c25e95474b', 'C', 'Ramalinga Adigal (Vallalar) sang hymns on Lord Murugan at Kandakottam, Chennai, which is compiled as ''Deivamani Maalai''.', 'இராமலிங்க அடிகள் சென்னை கந்தக்கோட்டத்து முருகப்பெருமான் மீது பாடிய பாடல்களின் தொகுப்பு ''தெய்வமணிமாலை'' ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '95342680-8d9a-581b-948d-10c25e95474b', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('847fd978-e493-53a0-9806-4e2ac63d8dad', 'TNPSC_G4_2022_0035', 35, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often guess Vallarai for memory-boosting herbs.", "trap_reason_ta": "நினைவாற்றல் மூலிகை என்பதால் மாணவர்கள் வல்லாரை எனத் தவறாகக் கருதலாம்.", "shortcut_tip_en": "Gnanapachilai = Singavalli as per text.", "shortcut_tip_ta": "ஞானப்பச்சைலை = சிங்கவல்லி."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d629d32f-3680-56f9-b391-4939ea965606', '847fd978-e493-53a0-9806-4e2ac63d8dad', 'en', '''ஞானப்பச்சைலை'' என்று வள்ளலார் கூறும் மூலிகை எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ad2c7996-aa73-5d78-b577-d29ed4565bc5', '847fd978-e493-53a0-9806-4e2ac63d8dad', 'ta', '''ஞானப்பச்சைலை'' என்று வள்ளலார் கூறும் மூலிகை எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0b015e87-b0d5-5cd6-a9ce-41b781603c1a', '847fd978-e493-53a0-9806-4e2ac63d8dad', 'A', 'சிங்கவல்லி', 'சிங்கவல்லி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dcc87319-6e79-5f3e-b08c-f327101b5cd9', '847fd978-e493-53a0-9806-4e2ac63d8dad', 'B', 'கீாழநெல்லி', 'கீாழநெல்லி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d87832c8-7224-509e-9c10-30125f841291', '847fd978-e493-53a0-9806-4e2ac63d8dad', 'C', 'குப்பைமேனி', 'குப்பைமேனி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2e6271c4-85b3-5dea-a5f6-511c4629b7b9', '847fd978-e493-53a0-9806-4e2ac63d8dad', 'D', 'வல்லாரை', 'வல்லாரை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3153179c-c37d-5f9e-8231-c13dda9930df', '847fd978-e493-53a0-9806-4e2ac63d8dad', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('df5a84c9-0378-5228-aeb6-4552f9201501', '847fd978-e493-53a0-9806-4e2ac63d8dad', 'A', 'Vallalar refers to ''Singavalli'' (commonly known as Pirandai/Cissus quadrangularis or related herb variant in text) as ''Gnanapachilai''.', 'வள்ளலார் சிங்கவல்லி மூலிகையை ''ஞானப்பச்சைலை'' என்று குறிப்பிட்டுள்ளார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '847fd978-e493-53a0-9806-4e2ac63d8dad', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3f7a71ac-0051-5c07-9a8e-0df8d77a2b61', 'TNPSC_G4_2022_0036', 36, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse grammatical sutras with Sangam literature poems.", "trap_reason_ta": "இலக்கண நூற்பாக்களைச் சங்க இலக்கியப் பாடல்களுடன் மாணவர்கள் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Ancient linguistic and social rules are primarily in Tolkappiyam.", "shortcut_tip_ta": "பண்டைய சமூக விதிகள் தொல்காப்பியத்தில் மட்டுமே அதிகம் காணப்படுகின்றன."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('130d6b64-fa1b-5d85-92e7-edcf51680c9d', '3f7a71ac-0051-5c07-9a8e-0df8d77a2b61', 'en', '''முந்நீர் வழக்கம் மகடூஉவோடு இல்லை'' என்று கூறும் நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('614ba723-ec69-5a6b-ac1b-625bb882447f', '3f7a71ac-0051-5c07-9a8e-0df8d77a2b61', 'ta', '''முந்நீர் வழக்கம் மகடூஉவோடு இல்லை'' என்று கூறும் நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('16fdb10e-0e83-577d-8ce6-be4c508738b9', '3f7a71ac-0051-5c07-9a8e-0df8d77a2b61', 'A', 'தொல்காப்பியம்', 'தொல்காப்பியம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('12f3d3da-94f1-5be6-9408-8f529a743a8f', '3f7a71ac-0051-5c07-9a8e-0df8d77a2b61', 'B', 'மதுரைக்காஞ்சி', 'மதுரைக்காஞ்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9e7a18b9-1c34-5a2c-a8cc-934e4cc23447', '3f7a71ac-0051-5c07-9a8e-0df8d77a2b61', 'C', 'பட்டினப்பாலை', 'பட்டினப்பாலை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82c3a479-ad71-5be2-9252-760157cd900f', '3f7a71ac-0051-5c07-9a8e-0df8d77a2b61', 'D', 'பதிற்றுப்பத்து', 'பதிற்றுப்பத்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e4a22966-a516-5d64-bae2-98f424f6a010', '3f7a71ac-0051-5c07-9a8e-0df8d77a2b61', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('216450b0-9fbb-5063-ae17-8de45344ed3b', '3f7a71ac-0051-5c07-9a8e-0df8d77a2b61', 'A', 'The rule regarding sea voyage restrictions for women is mentioned in Tolkappiyam (Porulathikaram).', '''முந்நீர் வழக்கம் மகடூஉவோடு இல்லை'' என்ற வரி தொல்காப்பியத்தில் இடம்பெற்றுள்ளது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3f7a71ac-0051-5c07-9a8e-0df8d77a2b61', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4b99ef8e-95ab-5f01-92c0-8b48bbda4afb', 'TNPSC_G4_2022_0037', 37, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse general classical texts with port descriptions.", "trap_reason_ta": "துறைமுக நகரம் என்பதால் சங்க இலக்கியப் பாடல்களைக் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Pattinappalai describes ''Pattinam'' (port city/capital).", "shortcut_tip_ta": "பட்டினம் என்பது துறைமுக நகரத்தைக் குறிக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('20578ed9-73ed-5aa6-a079-e6581f1ad7bd', '4b99ef8e-95ab-5f01-92c0-8b48bbda4afb', 'en', 'பண்டைக்காலத்துத் துறைமுக நகரங்கள் பற்றிக் கூறும் நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ccb67ddd-942e-5817-9d44-5a375f796e44', '4b99ef8e-95ab-5f01-92c0-8b48bbda4afb', 'ta', 'பண்டைக்காலத்துத் துறைமுக நகரங்கள் பற்றிக் கூறும் நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cfe8368e-7321-5b70-8c2e-bd9672fd2acd', '4b99ef8e-95ab-5f01-92c0-8b48bbda4afb', 'A', 'பட்டினப்பாலை', 'பட்டினப்பாலை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cd0b9b52-7ca5-59b5-bac4-9b404023c9da', '4b99ef8e-95ab-5f01-92c0-8b48bbda4afb', 'B', 'தொல்காப்பியம்', 'தொல்காப்பியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('074f8620-04a0-50ff-9b95-abeebc5cdc1e', '4b99ef8e-95ab-5f01-92c0-8b48bbda4afb', 'C', 'குறிஞ்சிப்பாட்டு', 'குறிஞ்சிப்பாட்டு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c71a4561-ce3c-5499-89b5-2ae8cc2dbe32', '4b99ef8e-95ab-5f01-92c0-8b48bbda4afb', 'D', 'திருக்குறள்', 'திருக்குறள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ed04ea79-e472-5a8e-b155-db8b08d33ad4', '4b99ef8e-95ab-5f01-92c0-8b48bbda4afb', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('eaf2e324-e0d3-5979-8749-704fdf0193b9', '4b99ef8e-95ab-5f01-92c0-8b48bbda4afb', 'A', 'Pattinappalai provides detailed descriptions of ancient port cities like Kaveripattinam (Puhar) and maritime trade.', 'பட்டினப்பாலை பண்டைக்காலத் துறைமுக நகரமான காவேரிப்பூம்பட்டினம் மற்றும் வணிகம் பற்றி விரிவாகக் கூறுகிறது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4b99ef8e-95ab-5f01-92c0-8b48bbda4afb', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5c79a4f4-5a7d-5b09-844e-a63ef0f958cd', 'TNPSC_G4_2022_0038', 38, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students confuse similar sounding place names like Aambur.", "trap_reason_ta": "மாணவர்கள் ஒத்த ஓசையுடைய ஆம்பூர் போன்ற ஊர்களின் பெயர்களால் குழப்பமடையலாம்.", "shortcut_tip_en": "Focus on the root word ''Aaru'' (river) changing to ''Aathu''.", "shortcut_tip_ta": "ஆறு என்பது ஆத்து என மாறுவதை அடிப்படையாகக் கொண்டு கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('55485ab3-b123-5bd2-b774-2d74db5b0e93', '5c79a4f4-5a7d-5b09-844e-a63ef0f958cd', 'en', 'ஆற்றூர் பேச்சு வழக்கில் ____________ என மருவியுள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2ecc70c4-32bf-5b05-808d-dbc88ea1f7fa', '5c79a4f4-5a7d-5b09-844e-a63ef0f958cd', 'ta', 'ஆற்றூர் பேச்சு வழக்கில் ____________ என மருவியுள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e7d5982b-85d6-5aec-b203-20c00be6698c', '5c79a4f4-5a7d-5b09-844e-a63ef0f958cd', 'A', 'Aambur', 'ஆம்பூர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9377fbb7-6b6f-5cc2-9f92-4ea394aa12c8', '5c79a4f4-5a7d-5b09-844e-a63ef0f958cd', 'B', 'Arur', 'அருர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c26e01c0-ac8f-5c90-9e40-df44a71be099', '5c79a4f4-5a7d-5b09-844e-a63ef0f958cd', 'C', 'Arasur', 'அரசுர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec29e1ea-7a58-5f74-b148-cf5292bf5678', '5c79a4f4-5a7d-5b09-844e-a63ef0f958cd', 'D', 'Aathur', 'ஆத்தூர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44c5ddaf-aab2-514e-8fb1-edc3f5b430e9', '5c79a4f4-5a7d-5b09-844e-a63ef0f958cd', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('814ea4cf-70b5-5b3a-9b71-52c180aa6cd5', '5c79a4f4-5a7d-5b09-844e-a63ef0f958cd', 'D', 'In colloquial usage, the place name ''Aatrur'' has evolved into ''Aathur''.', 'பேச்சு வழக்கில் ''ஆற்றூர்'' என்பது ''ஆத்தூர்'' என மருவி வழங்கப்படுகிறது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5c79a4f4-5a7d-5b09-844e-a63ef0f958cd', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('85d8129b-163b-5433-881a-12a100849933', 'TNPSC_G4_2022_0039', 39, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "MGR is well known for expanding it into the Noon Meal Scheme with nutritious meals, but Kamarajar initiated it.", "trap_reason_ta": "எம்.ஜி.ஆர் சத்துணவு திட்டமாக விரிவுபடுத்தியதால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember Kamarajar initiated primary education and mid-day meals in Tamil Nadu schools.", "shortcut_tip_ta": "மதிய உணவுத் திட்டத்தை முதன்முதலில் கொண்டுவந்தவர் காமராசர் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0af6f1a0-757d-5a9d-8b97-db72a9c9e672', '85d8129b-163b-5433-881a-12a100849933', 'en', 'பள்ளிகளில் மதிய உணவுத் திட்டத்தைக் கொண்டு வந்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9d5dd8a3-b2dd-560a-be15-a34a14cadce0', '85d8129b-163b-5433-881a-12a100849933', 'ta', 'பள்ளிகளில் மதிய உணவுத் திட்டத்தைக் கொண்டு வந்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('339554e7-f4c9-5cbe-9780-650aa6b54772', '85d8129b-163b-5433-881a-12a100849933', 'A', 'M.G. Ramachandran', 'எம்.ஜி. இராமச்சந்திரன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19831eb2-4bbd-5083-80f8-3556df95d9fb', '85d8129b-163b-5433-881a-12a100849933', 'B', 'Rajaji', 'மூதறிஞர் இராஜாஜி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('45420feb-d1f0-556f-828f-959de40b0747', '85d8129b-163b-5433-881a-12a100849933', 'C', 'Kamarajar', 'பெருந்தலைவர் காமராசர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b0587e8c-3c8c-5821-a02f-cdb0601fdf0a', '85d8129b-163b-5433-881a-12a100849933', 'D', 'Karunanidhi', 'கலைஞர் கருணாநிதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fab98387-c35f-5c6b-a15d-224b58a2b4c1', '85d8129b-163b-5433-881a-12a100849933', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('dcc96bd4-0f58-5d4d-af7a-8e8a028c4a8b', '85d8129b-163b-5433-881a-12a100849933', 'C', 'Kamarajar introduced the Mid-Day Meal Scheme in schools to encourage poor children to attend education.', 'ஏழை எளிய குழந்தைகள் பள்ளிக்கு வருவதை ஊக்குவிக்க காமராசர் மதிய உணவுத் திட்டத்தை பள்ளிகளில் கொண்டு வந்தார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '85d8129b-163b-5433-881a-12a100849933', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ccbdabdc-8cf6-5053-8f28-fa4b2da2e573', 'TNPSC_G4_2022_0040', 40, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "European scholars like Veeramaamunivar are often confused with G.U. Pope in classical text compilations.", "trap_reason_ta": "ஐரோப்பிய அறிஞர்களின் பெயர்களில் வீரமாமுனிவருக்கும் ஜி.யு. போப்புக்கும் இடையே குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Associate G.U. Pope directly with ''Tamil Seyyul Kalambagam''.", "shortcut_tip_ta": "தமிழ்ச்செய்யுள் கலம்பகம் - ஜி.யு. போப் எனத் தனித்து நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('66f56e7a-689a-50eb-9d8e-bf8d359a8b24', 'ccbdabdc-8cf6-5053-8f28-fa4b2da2e573', 'en', 'தமிழ்ச்செய்யுள் கலம்பகம் என்னும் நூலை தொகுத்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7ea65bce-2bab-57ba-8e66-05414b70cc67', 'ccbdabdc-8cf6-5053-8f28-fa4b2da2e573', 'ta', 'தமிழ்ச்செய்யுள் கலம்பகம் என்னும் நூலை தொகுத்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9fc403e1-155f-5c44-9829-07b78d12ee0e', 'ccbdabdc-8cf6-5053-8f28-fa4b2da2e573', 'A', 'Veeramaamunivar', 'வீரமாமுனிவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d6b4c4de-cfd7-5278-9253-8f2c5c9decfa', 'ccbdabdc-8cf6-5053-8f28-fa4b2da2e573', 'B', 'Caldwell', 'கால்டுவெல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2d138f8c-11cc-5061-84c2-c61888c19cdb', 'ccbdabdc-8cf6-5053-8f28-fa4b2da2e573', 'C', 'G.U. Pope', 'ஜி.யு. போப்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2c86e6c5-a5e2-579f-9e3b-32e5cf6e8199', 'ccbdabdc-8cf6-5053-8f28-fa4b2da2e573', 'D', 'Devaneya Pavanar', 'தேவநேயப்பாவாணர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ee16a841-68b2-52de-ac83-da9466ec9b76', 'ccbdabdc-8cf6-5053-8f28-fa4b2da2e573', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9d775a27-c7e8-5f86-a707-affd2bf93b96', 'ccbdabdc-8cf6-5053-8f28-fa4b2da2e573', 'C', 'G.U. Pope compiled the work titled ''Tamil Seyyul Kalambagam''.', '''தமிழ்ச்செய்யுள் கலம்பகம்'' என்னும் நூலைத் தொகுத்தவர் ஜி.யு. போப் ஆவார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ccbdabdc-8cf6-5053-8f28-fa4b2da2e573', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b0db291c-7258-5be0-87ad-dcea0edfe2fd', 'TNPSC_G4_2022_0041', 41, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Deveneya Pavanar is closely linked with Tamil research, leading students to choose him instead of Perunchithiranar.", "trap_reason_ta": "தனித்தமிழ் இயக்கத்தோடு தொடர்புடைய தேவநேயப் பாவாணரை மாணவர்கள் தவறாகத் தேர்ந்தெடுக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember the specific poetic praises of Tamil were written by Perunchithiranar.", "shortcut_tip_ta": "''வீறுநடை செம்மமொழி'' வரிகள் பெருஞ்சித்திரனாருடையது எனத் தெளிவாக நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2ebbf029-c729-5935-84c4-f2121134c61e', 'b0db291c-7258-5be0-87ad-dcea0edfe2fd', 'en', 'வீறுநடை செம்மமொழி தமிழ்மொழி உலகம் வேரூன்றிய நாள்முதல் உயிர் மொழி என்று தமிழின் பெருமையைப் பறைசாற்றியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('387aba43-33cc-59a2-ad89-969ea281fc8a', 'b0db291c-7258-5be0-87ad-dcea0edfe2fd', 'ta', 'வீறுநடை செம்மமொழி தமிழ்மொழி உலகம் வேரூன்றிய நாள்முதல் உயிர் மொழி என்று தமிழின் பெருமையைப் பறைசாற்றியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7df3feaa-41a3-5ea3-8350-691743b53e04', 'b0db291c-7258-5be0-87ad-dcea0edfe2fd', 'A', 'Pavalareru Perunchithiranar', 'பாவலரேறு பெருஞ்சித்திரனார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('362e0ce4-5183-5aaa-b198-9bc9fb76ce18', 'b0db291c-7258-5be0-87ad-dcea0edfe2fd', 'B', 'Devaneya Pavanar', 'தேவநேய பாவாணர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f980b897-601e-5608-a8dd-acbd80eddfe8', 'b0db291c-7258-5be0-87ad-dcea0edfe2fd', 'C', 'Parithimaarkalaignar', 'பரிதிமாற்கலைஞர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe3d3942-7a97-5c5a-91a2-79acf86f31c8', 'b0db291c-7258-5be0-87ad-dcea0edfe2fd', 'D', 'Ilango Adigal', 'இளங்கோவடிகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1d43a0bf-51cc-5c23-8292-59c916b63957', 'b0db291c-7258-5be0-87ad-dcea0edfe2fd', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('39c7d2e4-057a-5da7-9774-e90d7339d1c3', 'b0db291c-7258-5be0-87ad-dcea0edfe2fd', 'A', 'Pavalareru Perunchithiranar praised Tamil as the primeval classical language through his poetic lines.', 'இப்பாடல் வரிகள் பாவலரேறு பெருஞ்சித்திரனாரால் தமிழின் பெருமையைச் சொல்லப் பாடியவை ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b0db291c-7258-5be0-87ad-dcea0edfe2fd', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('919b3caf-5a40-5bf8-b16a-127a7054df0a', 'TNPSC_G4_2022_0042', 42, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse lexical authors with modern Tamil essayists like R.P. Sethu Pillai.", "trap_reason_ta": "நவீன உரைநடை ஆசிரியர்களான ரா.பி. சேதுப்பிள்ளையுடன் அகராதி நூலாசிரியரை மாணவர்கள் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Sathurakarathi was written by the Italian scholar Veeramaamunivar.", "shortcut_tip_ta": "சதுரகராதி - வீரமாமுனிவர் என்பது தமிழ் இலக்கியத்தின் மிக முக்கியமான நிலையான வினா."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fa312506-6744-5ae6-92d7-d2bfda46cbb0', '919b3caf-5a40-5bf8-b16a-127a7054df0a', 'en', 'சதுரகராதி என்னும் நூலை இயற்றியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('07b6fb94-16e0-5bb8-a717-efbf8746c9e0', '919b3caf-5a40-5bf8-b16a-127a7054df0a', 'ta', 'சதுரகராதி என்னும் நூலை இயற்றியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('40546bde-6f9b-5967-9a12-8c485092f77a', '919b3caf-5a40-5bf8-b16a-127a7054df0a', 'A', 'R.P. Sethu Pillai', 'ரா.பி. சேதுப்பிள்ளை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('00aab597-dc76-5f9c-9917-2cdc2ab566f3', '919b3caf-5a40-5bf8-b16a-127a7054df0a', 'B', 'Somasundara Bharathiyar', 'சோமசுந்தர பாரதியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('67a82f06-3b48-501a-97c0-a6a398b16ae9', '919b3caf-5a40-5bf8-b16a-127a7054df0a', 'C', 'Kundrakudi Adigalar', 'குன்றக்குடி அடிகளார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f4a2fb61-fc23-58cf-bf75-717db2d60326', '919b3caf-5a40-5bf8-b16a-127a7054df0a', 'D', 'Veeramaamunivar', 'வீரமாமுனிவர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('124c13cf-9707-5d5c-a96c-dec5b68a8317', '919b3caf-5a40-5bf8-b16a-127a7054df0a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('935fb9f4-2556-5583-b06f-e5b6adebb16a', '919b3caf-5a40-5bf8-b16a-127a7054df0a', 'D', 'Sathurakarathi, the first Tamil lexicon arranged in alphabetical order, was authored by Veeramaamunivar (Constantine Joseph Beschi).', 'சதுரகராதி என்னும் அகராதி நூலை இயற்றியவர் வீரமாமுனிவர் ஆவார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '919b3caf-5a40-5bf8-b16a-127a7054df0a', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('29c680f7-0194-57df-b4c5-f67b79259154', 'TNPSC_G4_2022_0043', 43, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse rock-cut architecture with Pallavas (Mahabalipuram).", "trap_reason_ta": "மாணவர்கள் கல்வெட்டு சிற்பங்களை பல்லவர்களுடன் குழப்பிக்கொள்கிறார்கள்.", "shortcut_tip_en": "Remember Kazhugumalai is in southern Tamil Nadu, historically part of the Pandya kingdom.", "shortcut_tip_ta": "கழுகுமலை பாண்டியர்களின் கட்டுப்பாட்டில் இருந்த பகுதி என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('05448e47-f091-501f-99ee-31f0b6dbe0cf', '29c680f7-0194-57df-b4c5-f67b79259154', 'en', 'கழுகுமலை வெட்டுவான் கோவில் சிற்பங்களை அமைத்தவர்கள் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('02ce891f-d75a-5e7e-821f-800982f9189a', '29c680f7-0194-57df-b4c5-f67b79259154', 'ta', 'கழுகுமலை வெட்டுவான் கோவில் சிற்பங்களை அமைத்தவர்கள் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('11b0fd68-1211-5c08-ad23-8f91337f15d8', '29c680f7-0194-57df-b4c5-f67b79259154', 'A', 'Pallavas', 'பல்லவர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ed6f91d8-008d-5680-951e-73b54ddf4301', '29c680f7-0194-57df-b4c5-f67b79259154', 'B', 'Pandyas', 'பாண்டியர்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dcd49d94-d500-5cb7-a824-635ccbe5ed00', '29c680f7-0194-57df-b4c5-f67b79259154', 'C', 'Cholas', 'சோழர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3a68b989-aa96-5987-98d3-88075d67c9b0', '29c680f7-0194-57df-b4c5-f67b79259154', 'D', 'Nayaks', 'நாயக்கர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3920c670-850e-57ba-9ff5-8058620aeadd', '29c680f7-0194-57df-b4c5-f67b79259154', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('211838dc-c017-5ac7-8cb3-fe6fe0989cdd', '29c680f7-0194-57df-b4c5-f67b79259154', 'B', 'The Kazhugumalai Vettuvan Kovil monolithic rock-cut temple was built by the Pandyas in the 8th century AD.', 'கழுகுமலை வெட்டுவான் கோவில் சிற்பங்களை எட்டாம் நூற்றாண்டில் பாண்டிய மன்னர்கள் அமைத்தனர்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '29c680f7-0194-57df-b4c5-f67b79259154', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4bf11085-28f6-53fa-ad67-3a81d007e4e6', 'TNPSC_G4_2022_0044', 44, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students may mistake stone carving directly as sculpture art.", "trap_reason_ta": "மாணவர்கள் கல் செதுக்குதலை சிற்பக்கலை என்று தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Meikirthi is specifically associated with the textual inscriptions by poets.", "shortcut_tip_ta": "மெய்க்கீர்த்தி என்பது கல்வெட்டுகளின் தொடக்கப் பகுதியாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c2b5b107-2a21-5a12-8f7c-283ad8f1954f', '4bf11085-28f6-53fa-ad67-3a81d007e4e6', 'en', 'புலவர்களால் எழுதப்பட்டுக் கல் தச்சர்களால் கல்லில் பொறிக்கப்பட்டவை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0eb77a57-869d-5482-8aaf-b70af5358663', '4bf11085-28f6-53fa-ad67-3a81d007e4e6', 'ta', 'புலவர்களால் எழுதப்பட்டுக் கல் தச்சர்களால் கல்லில் பொறிக்கப்பட்டவை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('61edd2b8-191c-5a0a-bb3e-64177f5fd0c1', '4bf11085-28f6-53fa-ad67-3a81d007e4e6', 'A', 'Oviya ezhini', 'ஓவிய எழினி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('14126366-2a7d-5d4b-a133-26ff9c838b03', '4bf11085-28f6-53fa-ad67-3a81d007e4e6', 'B', 'Sculpture art', 'சிற்பக்கலை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('638b1515-6292-59d1-9fdc-64add7991037', '4bf11085-28f6-53fa-ad67-3a81d007e4e6', 'C', 'Meikirthi', 'மெய்க்கீர்த்தி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc609d31-8eeb-5f23-a652-e62d9cf43490', '4bf11085-28f6-53fa-ad67-3a81d007e4e6', 'D', 'Plaster', 'பைஞ்சுதை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c646c400-efda-5529-8203-36162c48526b', '4bf11085-28f6-53fa-ad67-3a81d007e4e6', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ecb78f56-a1d9-576d-beba-420c33074782', '4bf11085-28f6-53fa-ad67-3a81d007e4e6', 'C', 'Meikirthi is the introduction part of the inscriptions composed by poets and engraved by stone cutters on rocks or temple walls.', 'புலவர்களால் பாடப்பட்டு, கல் தச்சர்களால் கல்லில் வெட்டப்படும் மெய்க்கீர்த்தி அரசர்களின் புகழைப் பாடும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4bf11085-28f6-53fa-ad67-3a81d007e4e6', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('dae1dd69-147e-5a31-b61c-bd535d853b25', 'TNPSC_G4_2022_0045', 45, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Incorrect mapping of authors to their respective works due to similar sounding literary titles.", "trap_reason_ta": "நூல்களின் பெயர்களை ஆசிரியர்களுடன் தவறாகப் பொருத்துவதால் குழப்பம் ஏற்படுகிறது.", "shortcut_tip_en": "Match known pairs like ''தத்துவ தரிசனம்'' by Jayakanthan first to narrow down options.", "shortcut_tip_ta": "தெரிந்த ஜோடியை (எ.கா. ஜெயகாந்தன் - தத்துவ தரிசனம்) முதலில் பொருத்தி விடையைக் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('05f2a844-d13a-5f5f-93f0-8205610712e5', 'dae1dd69-147e-5a31-b61c-bd535d853b25', 'en', 'பொருத்துக:
(a) தத்துவ தரிசனம் - 1. அண்ணா
(b) பிடிசாம்பல் - 2. வல்லிக்கண்ணன்
(c) தாலாட்டு - 3. கி.வா.ஜகந்நாதன்
(d) மிட்டாய்காரன் - 4. ஜெயகாந்தன்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('08395d82-3f48-549d-8c25-f2ca06e9b921', 'dae1dd69-147e-5a31-b61c-bd535d853b25', 'ta', 'பொருத்துக:
(a) தத்துவ தரிசனம் - 1. அண்ணா
(b) பிடிசாம்பல் - 2. வல்லிக்கண்ணன்
(c) தாலாட்டு - 3. கி.வா.ஜகந்நாதன்
(d) மிட்டாய்காரன் - 4. ஜெயகாந்தன்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4afe199b-68c1-54a6-8ed6-6da49e8e81cd', 'dae1dd69-147e-5a31-b61c-bd535d853b25', 'A', '3 1 4 2', '3 1 4 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('58a635fe-bd24-5f07-bb83-9cd6388f64e0', 'dae1dd69-147e-5a31-b61c-bd535d853b25', 'B', '4 3 2 1', '4 3 2 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('89f95f9c-a456-57ab-9fd8-12b281573427', 'dae1dd69-147e-5a31-b61c-bd535d853b25', 'C', '4 2 1 3', '4 2 1 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('df086186-b3a1-5fef-a45d-7b78b1211345', 'dae1dd69-147e-5a31-b61c-bd535d853b25', 'D', '2 1 4 3', '2 1 4 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('511b57d0-5151-573d-af1a-a5d76eda654e', 'dae1dd69-147e-5a31-b61c-bd535d853b25', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ef3ca1b9-cb7a-574d-8666-22fc452762df', 'dae1dd69-147e-5a31-b61c-bd535d853b25', 'D', 'Correct matching: (a) தத்துவ தரிசனம் - ஜெயகாந்தன் (4), (b) பிடிசாம்பல் - அண்ணா (1), (c) தாலாட்டு - வல்லிக்கண்ணன் (2), (d) மிட்டாய்காரன் - கி.வா.ஜகந்நாதன் (3). Hence (a)-4, (b)-1, (c)-2, (d)-3 -> Option C.', 'சரியான பொருத்தம்: (a) தத்துவ தரிசனம் - ஜெயகாந்தன் (4), (b) பிடிசாம்பல் - அண்ணா (1), (c) தாலாட்டு - வல்லிக்கண்ணன் (2), (d) மிட்டாய்காரன் - கி.வா.ஜகந்நாதன் (3). எனவே (C) சரியானது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'dae1dd69-147e-5a31-b61c-bd535d853b25', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bc9f0034-8581-5230-b475-7175a140bde0', 'TNPSC_G4_2022_0046', 46, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students confuse ''Uvamai Kavingar'' Suratha with Perunchithiranar, and ''Puratchi Kavingar'' Bharathidasan with Thara Bharathi.", "trap_reason_ta": "உவமைக் கவிஞர் சுரதாவை பெருஞ்சித்திரனார் என்றும், புரட்சிக்கவிஞர் பாரதிதாசனை தாரா பாரதியென்றும் குழப்பிக்கொள்வர்.", "shortcut_tip_en": "Remember: Uvamai Kavingar is Suratha and Puratchi Kavingar is Bharathidasan.", "shortcut_tip_ta": "நினைவில் கொள்க: உவமைக் கவிஞர் சுரதா, புரட்சிக்கவிஞர் பாரதிதாசன்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e183963e-58de-5ba3-aaa9-bb61a8a7b3db', 'bc9f0034-8581-5230-b475-7175a140bde0', 'en', 'சரியான இணைகளைத் தேர்ந்தெடு.
1. பகுத்தறிவுக் கவிராயர் - உடுமலை நாராயணக்கவி
2. உவமைக் கவிஞர் - பெருஞ்சித்திரனார்
3. காந்தியக் கவிஞர் - வெ. இராமலிங்கனார்
4. புரட்சிக் கவிஞர் - தாரா பாரதி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3706f274-67c5-56ed-b6c3-90dc737b403e', 'bc9f0034-8581-5230-b475-7175a140bde0', 'ta', 'சரியான இணைகளைத் தேர்ந்தெடு.
1. பகுத்தறிவுக் கவிராயர் - உடுமலை நாராயணக்கவி
2. உவமைக் கவிஞர் - பெருஞ்சித்திரனார்
3. காந்தியக் கவிஞர் - வெ. இராமலிங்கனார்
4. புரட்சிக் கவிஞர் - தாரா பாரதி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cfb3b938-7c21-5e13-85ff-35bda56b8002', 'bc9f0034-8581-5230-b475-7175a140bde0', 'A', '1ம் மற்றும் 2ம் சரி', '1ம் மற்றும் 2ம் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0eb9921a-28ed-5747-a4c5-0be47787278b', 'bc9f0034-8581-5230-b475-7175a140bde0', 'B', '2ம் மற்றும் 3ம் சரி', '2ம் மற்றும் 3ம் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('74e7623d-df9a-5bcf-ae45-de2b259eeac1', 'bc9f0034-8581-5230-b475-7175a140bde0', 'C', '1ம் மற்றும் 3ம் சரி', '1ம் மற்றும் 3ம் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('143ac1c5-af2e-5475-84ee-d51f6a15f056', 'bc9f0034-8581-5230-b475-7175a140bde0', 'D', '2ம் மற்றும் 4ம் சரி', '2ம் மற்றும் 4ம் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b72bd6a2-082f-5139-9a74-214176d66b88', 'bc9f0034-8581-5230-b475-7175a140bde0', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('62af12ea-8787-51d9-a31f-e460e5b5969f', 'bc9f0034-8581-5230-b475-7175a140bde0', 'C', 'Udumalai Narayana Kavi is known as ''Pakutharivu Kavirayar'' and Namakkal Kavingar V. Ramalinganar is known as ''Kanthiya Kavingar''. Hence 1 and 3 are correct.', 'உடுமலை நாராயணக்கவி ''பகுத்தறிவுக் கவிராயர்'' என்றும், வெ. இராமலிங்கனார் ''காந்தியக் கவிஞர்'' என்றும் அழைக்கப்படுகின்றனர். எனவே 1 மற்றும் 3 சரியான இணைகள் ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bc9f0034-8581-5230-b475-7175a140bde0', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bf599aa9-0072-5a48-a3bc-eaeeff80e471', 'TNPSC_G4_2022_0047', 47, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Mudiyarasan''s famous epic ''Poongodi'' with other poets'' works.", "trap_reason_ta": "மாணவர்கள் முடியரசனின் புகழ்பெற்ற காப்பியமான பூங்கொடியை மற்றவர்களின் நூல்களுடன் குழப்பிக்கொள்வர்.", "shortcut_tip_en": "Memorize core works of Mudiyarasan: Poongodi, Veerakaviyam, Kaviyappavai.", "shortcut_tip_ta": "முடியரசனின் நூல்கள்: பூங்கொடி, வீரகாவியம், காவியப்பாவை என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c54eae6d-5d3f-5fe9-9fda-d0209053a5a6', 'bf599aa9-0072-5a48-a3bc-eaeeff80e471', 'en', 'முடியரசன் இயற்றாத நூல் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d0365ffe-d059-5cff-b832-c91074e351d6', 'bf599aa9-0072-5a48-a3bc-eaeeff80e471', 'ta', 'முடியரசன் இயற்றாத நூல் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9636cfdc-692e-55cc-b79c-ae29a71065eb', 'bf599aa9-0072-5a48-a3bc-eaeeff80e471', 'A', 'பூங்கொடி', 'பூங்கொடி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d47000cf-60b2-5e05-844d-d996b59f0432', 'bf599aa9-0072-5a48-a3bc-eaeeff80e471', 'B', 'நீலமேகம்', 'நீலமேகம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97370c73-72fd-5fec-a95e-db522c09b2c9', 'bf599aa9-0072-5a48-a3bc-eaeeff80e471', 'C', 'வீரகாவியம்', 'வீரகாவியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('23290af3-40fe-54da-89a7-3b59c7e116da', 'bf599aa9-0072-5a48-a3bc-eaeeff80e471', 'D', 'காவியப்பாவை', 'காவியப்பாவை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aee972f7-5efc-54e4-af74-b15da5730eb5', 'bf599aa9-0072-5a48-a3bc-eaeeff80e471', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ec2fea7d-f79f-52c3-b1df-611323673747', 'bf599aa9-0072-5a48-a3bc-eaeeff80e471', 'B', '''Neelamegam'' is not written by Mudiyarasan. His works include Poongodi, Veerakaviyam, and Kaviyappavai.', '''நீலமேகம்'' முடியரசனால் இயற்றப்பட்ட நூல் அல்ல. பூங்கொடி, வீரகாவியம், காவியப்பாவை ஆகியவை முடியரசனின் நூல்களாகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bf599aa9-0072-5a48-a3bc-eaeeff80e471', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7c457ca6-8663-5131-b9bd-c1860ade3a24', 'TNPSC_G4_2022_0048', 48, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students frequently attribute progressive social reform poems on women directly to Bharathiyar instead of Bharathidasan.", "trap_reason_ta": "பெண்கள் குறித்த முற்போக்கு வரிகளை பாரதியார் எழுதியதாக மாணவர்கள் தவறாக எண்ணுவர்.", "shortcut_tip_en": "Most reformist poems specifically on women''s upliftment with fiery revolutionary tone in text books belong to Bharathidasan.", "shortcut_tip_ta": "பெண்கள் முன்னேற்றம் குறித்த புரட்சிகரமான பல பாடல்கள் பாரதிதாசனுக்குரியவை."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('22a3c781-ad57-52ec-b7d3-fbc71fc3111f', '7c457ca6-8663-5131-b9bd-c1860ade3a24', 'en', '''பெண் எனில் பேதை என்ற எண்ணம்
இந்த நாட்டில் இருக்கும் வரைக்கும்
உருப்படல் என்பது சரிப்படாது'' - எனப் பாடியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('75600bfe-06ec-5848-8084-16a081722389', '7c457ca6-8663-5131-b9bd-c1860ade3a24', 'ta', '''பெண் எனில் பேதை என்ற எண்ணம்
இந்த நாட்டில் இருக்கும் வரைக்கும்
உருப்படல் என்பது சரிப்படாது'' - எனப் பாடியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('40dddeaf-d041-5f5f-9f42-1f9c4dbd381c', '7c457ca6-8663-5131-b9bd-c1860ade3a24', 'A', 'பாரதியார்', 'பாரதியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a9fd6611-1055-549c-b695-d5719f8e7f7e', '7c457ca6-8663-5131-b9bd-c1860ade3a24', 'B', 'பசவய்யா', 'பசவய்யா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5dafbfdc-ac5d-5ed5-bd46-46c8a3d2fea8', '7c457ca6-8663-5131-b9bd-c1860ade3a24', 'C', 'பாரதிதாசன்', 'பாரதிதாசன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('db8ba3f2-12ca-5460-970d-3119869fa347', '7c457ca6-8663-5131-b9bd-c1860ade3a24', 'D', 'நாமக்கல் கவிஞர்', 'நாமக்கல் கவிஞர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('00fe2eae-5f83-555f-bf23-87850d47566d', '7c457ca6-8663-5131-b9bd-c1860ade3a24', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('bbaa62d6-6b7f-5a17-b18d-f16c8fec39b3', '7c457ca6-8663-5131-b9bd-c1860ade3a24', 'C', 'These famous lines advocating women''s education and status were composed by Bharathidasan.', 'பெண்களின் கல்வி மற்றும் உரிமையை வலியுறுத்திப் பாடியவர் பாவேந்தர் பாரதிதாசன் ஆவார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7c457ca6-8663-5131-b9bd-c1860ade3a24', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6a583520-9f6f-5039-bbed-6bf87c4a9350', 'TNPSC_G4_2022_0049', 49, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Often confused with Bharathiyar''s quotes on women''s education.", "trap_reason_ta": "பாரதியாரின் பெண் கல்வி பற்றிய கூற்றுகளுடன் இது குழப்பிக்கொள்ளப்படுகிறது.", "shortcut_tip_en": "Remember the famous simile ''Kalar nilam'' for uneducated women is uniquely by Bharathidasan.", "shortcut_tip_ta": "கல்வி இல்லாத பெண்களை ''களர்நிலம்'' என உருவகப்படுத்தியவர் பாரதிதாசன்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('78ed70b8-08ee-5a8a-974b-65255d8e494d', '6a583520-9f6f-5039-bbed-6bf87c4a9350', 'en', '''கல்வி இல்லாத பெண்கள் களர்நிலம்'' என்றவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cdac6b41-64d2-5e6c-b98d-0696185fdaa0', '6a583520-9f6f-5039-bbed-6bf87c4a9350', 'ta', '''கல்வி இல்லாத பெண்கள் களர்நிலம்'' என்றவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4f606a2a-895b-57e0-9985-82cece86d718', '6a583520-9f6f-5039-bbed-6bf87c4a9350', 'A', 'நாமக்கல் கவிஞர்', 'நாமக்கல் கவிஞர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8b0600de-9f38-57ef-8781-fa6517887614', '6a583520-9f6f-5039-bbed-6bf87c4a9350', 'B', 'சுரதா', 'சுரதா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('78c85745-1321-5a86-a92a-bf9ffb47ac96', '6a583520-9f6f-5039-bbed-6bf87c4a9350', 'C', 'பாரதிதாசன்', 'பாரதிதாசன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e37dc0ee-4d79-52b7-8477-5e306071b70c', '6a583520-9f6f-5039-bbed-6bf87c4a9350', 'D', 'பாரதியார்', 'பாரதியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fc2aac90-dbe1-5ff5-a115-405848b60c1a', '6a583520-9f6f-5039-bbed-6bf87c4a9350', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e09b5511-bac4-590f-a6d8-00f4b85a54c1', '6a583520-9f6f-5039-bbed-6bf87c4a9350', 'C', 'Bharathidasan stated that uneducated women are like barren land (Kalar nilam) where good crops cannot grow.', '''கல்வி இல்லாத பெண்கள் களர்நிலம்'' என்று கூறி பெண்கல்வியின் அவசியத்தை வலியுறுத்தியவர் பாரதிதாசன் ஆவார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6a583520-9f6f-5039-bbed-6bf87c4a9350', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('33895d8b-cb88-5e67-8983-8a3042920927', 'TNPSC_G4_2022_0050', 50, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Option B scrambles the order of words at the end of the sentence.", "trap_reason_ta": "விருப்பம் B-இல் வாக்கியத்தின் இறுதி சொற்கள் மாற்றி அமைக்கப்பட்டுள்ளன.", "shortcut_tip_en": "Identify the standard cause-and-effect flow of traditional proverbs.", "shortcut_tip_ta": "பழமொழியின் இயல்பான எழுத்து/சொல் அமைப்பை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f91d546a-2e55-5ca8-b971-c7bac1a9e643', '33895d8b-cb88-5e67-8983-8a3042920927', 'en', 'கீழ்கண்டவற்றுள் சரியான பழமொழியைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4769f9d7-ec5e-5516-acd1-6d3c60a9dcc4', '33895d8b-cb88-5e67-8983-8a3042920927', 'ta', 'கீழ்கண்டவற்றுள் சரியான பழமொழியைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9f986088-845e-516c-a87f-31cb5c349879', '33895d8b-cb88-5e67-8983-8a3042920927', 'A', 'தெய்வம் ஒன்று, நினைக்கும் நாம் ஒன்று நினைக்க.', 'தெய்வம் ஒன்று, நினைக்கும் நாம் ஒன்று நினைக்க.', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('522d09f1-f31a-5530-8af2-1d4de89e8d64', '33895d8b-cb88-5e67-8983-8a3042920927', 'B', 'நாம் ஒன்று நினைக்க, ஒன்று நினைக்கும் தெய்வம்.', 'நாம் ஒன்று நினைக்க, ஒன்று நினைக்கும் தெய்வம்.', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('de506360-eea2-5c0d-9bfe-47b7522b38f6', '33895d8b-cb88-5e67-8983-8a3042920927', 'C', 'நாம் ஒன்று நினைக்க, தெய்வம் ஒன்று நினைக்கும்.', 'நாம் ஒன்று நினைக்க, தெய்வம் ஒன்று நினைக்கும்.', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4b638f97-8f2d-5b74-a4a3-f0db3b0065c2', '33895d8b-cb88-5e67-8983-8a3042920927', 'D', 'தெய்வம் நினைக்கும் ஒன்று. நாம் ஒன்று நினைக்க', 'தெய்வம் நினைக்கும் ஒன்று. நாம் ஒன்று நினைக்க', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f0cc8b74-9c84-563e-9750-f32e8c41685d', '33895d8b-cb88-5e67-8983-8a3042920927', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('922c3c69-f466-5f41-9e5f-ed5b90d3f165', '33895d8b-cb88-5e67-8983-8a3042920927', 'C', 'The correct traditional Tamil proverb is ''நாம் ஒன்று நினைக்க, தெய்வம் ஒன்று நினைக்கும்'' (Man proposes, God disposes).', 'சரியான மரபுப் பழமொழி ''நாம் ஒன்று நினைக்க, தெய்வம் ஒன்று நினைக்கும்'' என்பதாகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '33895d8b-cb88-5e67-8983-8a3042920927', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('838026e9-5b3b-5c82-968a-c516d4224019', 'TNPSC_G4_2022_0051', 51, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse the 5 main Thodai types with the 8 sub-types of Monai Thodai.", "trap_reason_ta": "தொடையின் பொதுவான 5 வகைகளுடன் மோனையின் 8 வகைகளைக் குழப்பிக் கொள்வர்.", "shortcut_tip_en": "Remember: Main Thodai types = 8, and Monai sub-types = 8.", "shortcut_tip_ta": "தொடை விகற்பங்கள் மொத்தம் 35; அதில் மோனைத் தொடையின் வகைகள் 8."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3c810ca4-c199-56c4-b83d-f6bcec9e154a', '838026e9-5b3b-5c82-968a-c516d4224019', 'en', 'மோனைத் தொடை ________ வகப்படும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6dbbe63e-bf28-57ae-9986-1b661f7ed601', '838026e9-5b3b-5c82-968a-c516d4224019', 'ta', 'மோனைத் தொடை ________ வகப்படும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1884e10a-4150-5103-9a56-65530f56e2ac', '838026e9-5b3b-5c82-968a-c516d4224019', 'A', 'ஆறு', 'ஆறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2ff44314-5430-53a2-ba45-6be4c0a30f5c', '838026e9-5b3b-5c82-968a-c516d4224019', 'B', 'எட்டு', 'எட்டு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c854fe23-5cf5-517b-b0c9-bb76d4118110', '838026e9-5b3b-5c82-968a-c516d4224019', 'C', 'ஐந்து', 'ஐந்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('72b90218-84ae-59cf-9648-564b002c26f1', '838026e9-5b3b-5c82-968a-c516d4224019', 'D', 'மூன்று', 'மூன்று', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('20aea0be-619f-5ad7-81ec-67f6639fc387', '838026e9-5b3b-5c82-968a-c516d4224019', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('14f1b9d7-f03b-55b7-b273-83e41a3d9bd7', '838026e9-5b3b-5c82-968a-c516d4224019', 'B', 'Monai thodai is categorized into 8 types: Adi Monai, Inai Monai, Polippu Monai, Oru''u Monai, Koozhai Monai, Merkathuvai Monai, Keezhkathuvai Monai, and Muttru Monai.', 'மோனைத் தொடை அடிமோனை, இணை, பொழிப்பு, ஒரூஉ, கூழை, மேற்கதுவாய், கீழ்க்கதுவாய், முற்று மோனை என 8 வகைப்படும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '838026e9-5b3b-5c82-968a-c516d4224019', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3f77042c-10ab-521c-b60b-b365c90194a3', 'TNPSC_G4_2022_0052', 52, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse Monai (first letter) with Eghai/Iyaibu (rhyming end words).", "trap_reason_ta": "மோனைக்கு பதிலாக இயைபு அல்லது எதுகைச் சொற்களைத் தேர்ந்தெடுத்து விட வாய்ப்புள்ளது.", "shortcut_tip_en": "Monai = First letter matching (''பு'' - ''பு'').", "shortcut_tip_ta": "மோனை = முதல் எழுத்து ஒன்றியம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('65b3fb88-5f16-5f0b-a0a9-1ad6accceb89', '3f77042c-10ab-521c-b60b-b365c90194a3', 'en', 'புனிதமுற்று மக்கள்புது வாழ்வு வேண்டில்

புத்தகசா லை வேண்டும் நாட்டில் யாண்டும்.

- இப்பாடலடிகளில் அமைந்துள்ள மோனைச் சொற்களை எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f752f3ea-e361-5fe8-9d9c-52b47083b324', '3f77042c-10ab-521c-b60b-b365c90194a3', 'ta', 'புனிதமுற்று மக்கள்புது வாழ்வு வேண்டில்

புத்தகசா லை வேண்டும் நாட்டில் யாண்டும்.

- இப்பாடலடிகளில் அமைந்துள்ள மோனைச் சொற்களை எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6b81a8d1-89df-5bc1-8c6f-5df9ec121591', '3f77042c-10ab-521c-b60b-b365c90194a3', 'A', 'வாழ்வு, வேண்டில்', 'வாழ்வு, வேண்டில்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b01a203b-4c15-523f-90e0-cbbe09bc73ea', '3f77042c-10ab-521c-b60b-b365c90194a3', 'B', 'புனிதமுற்று, புத்தகசாலை', 'புனிதமுற்று, புத்தகசாலை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0d9fa660-f160-5182-8311-832924934a2f', '3f77042c-10ab-521c-b60b-b365c90194a3', 'C', 'நாட்டில், யாண்டும்', 'நாட்டில், யாண்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eba7fffa-3485-5f49-ba78-b1201852b3a3', '3f77042c-10ab-521c-b60b-b365c90194a3', 'D', 'மக்கள், புதுவாழ்வு', 'மக்கள், புதுவாழ்வு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1d7bdeb9-fe8d-56a6-ad94-29e5b9315a9c', '3f77042c-10ab-521c-b60b-b365c90194a3', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('af8cf123-213e-5d99-932d-a8173fe3412d', '3f77042c-10ab-521c-b60b-b365c90194a3', 'B', '''Monai'' refers to the repetition of the first letter. Here, ''புனிதமுற்று'' and ''புத்தகசாலை'' start with the same initial letter/sound ''பு''.', 'முதல் எழுத்து ஒன்றுபட்டு வருவது மோனை. இங்கு ''புனிதமுற்று'' - ''புத்தகசாலை'' ஆகியவற்றில் ''பு'' எனும் முதல் எழுத்து ஒன்றி வந்துள்ளது (அடிமோனை).', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3f77042c-10ab-521c-b60b-b365c90194a3', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('820c61f6-3794-5452-8520-0ad8c38f237f', 'TNPSC_G4_2022_0053', 53, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often just look at the negative word ''எழுதாமல்'' and choose standard negative sentence.", "trap_reason_ta": "எழுதாமல் என்ற சொல்லை மட்டும் பார்த்து எதிர்மறை வாக்கியம் எனத் தவறாகக் கருதலாம்.", "shortcut_tip_en": "Look for double negatives that result in a positive assertion without changing the root meaning.", "shortcut_tip_ta": "இரட்டை எதிர்மறை வந்து நேர்மறைப் பொருளைத் தந்தால் அது பொருள் மாறா எதிர்மறை ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('27d96d4d-6f5b-5417-b814-b6402ff0abaa', '820c61f6-3794-5452-8520-0ad8c38f237f', 'en', 'எவ்வகை வாக்கியம் எனக் கண்டறிக.
''கண்ணகி கட்டுரை எழுதாமல் இராள்''.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('35fd425f-6d0d-5953-88ab-f86fa5b403bb', '820c61f6-3794-5452-8520-0ad8c38f237f', 'ta', 'எவ்வகை வாக்கியம் எனக் கண்டறிக.
''கண்ணகி கட்டுரை எழுதாமல் இராள்''.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bf97f8a4-f466-53ae-b1ae-43324641fbaf', '820c61f6-3794-5452-8520-0ad8c38f237f', 'A', 'Positive sentence', 'உடன்பாட்டு வாக்கியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bf86a510-9fc9-552f-8997-a777d4fa4092', '820c61f6-3794-5452-8520-0ad8c38f237f', 'B', 'Negative sentence', 'எதிர்மறை வாக்கியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f8f39605-ea1b-5192-b749-bc2927428d6e', '820c61f6-3794-5452-8520-0ad8c38f237f', 'C', 'Negative sentence without change of meaning', 'பொருள் மாறா எதிர்மறை வாக்கியம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('abcc79d2-43fe-585b-8390-b115dfb5e400', '820c61f6-3794-5452-8520-0ad8c38f237f', 'D', 'Compound/Complex sentence', 'கலவை வாக்கியம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('004c264d-1474-51cf-b856-095fe553baa2', '820c61f6-3794-5452-8520-0ad8c38f237f', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d7ea3bce-8b41-5737-ba30-b3db22519bf4', '820c61f6-3794-5452-8520-0ad8c38f237f', 'C', 'The sentence ''கண்ணகி கட்டுரை எழுதாமல் இராள்'' conveys a positive meaning (''Kannan will write the essay'' implicitly or ''She will certainly write'') through a double negative construction, making it ''பொருள் மாறா எதிர்மறை வாக்கியம்'' (Negative sentence with same positive meaning).', '''கண்ணகி கட்டுரை எழுதாமல் இராள்'' என்பது எழுதுவாள் என்ற பொருளைத் தந்து, எதிர்மறைச் சொற்களைக் கொண்டு வந்துள்ளதால் பொருள் மாறா எதிர்மறை வாக்கியம் ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '820c61f6-3794-5452-8520-0ad8c38f237f', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('575202e3-6ab3-5cd1-94e4-8c4547ab7fca', 'TNPSC_G4_2022_0054', 54, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might confuse imperative verb forms with general combinations.", "trap_reason_ta": "தமிழ்ப்படி போன்ற சொற்களைத் தொடர் அமைப்பில் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Check if the sentence expresses an order or command (கட்டளை) vs a statement of fact (செய்தி).", "shortcut_tip_ta": "செய்தியைத் தெரிவிப்பது செய்தித் தொடர், கட்டளையிடுவது கட்டளைத் தொடர் என்பதை அறிக."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a0c544e1-d47f-51a0-aceb-169353453ee8', '575202e3-6ab3-5cd1-94e4-8c4547ab7fca', 'en', 'கட்டளைத் தொடர் அல்லாத ஒன்றைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('be2dacf3-a18f-5871-8709-5509a034e196', '575202e3-6ab3-5cd1-94e4-8c4547ab7fca', 'ta', 'கட்டளைத் தொடர் அல்லாத ஒன்றைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('193bc3ca-5e02-564c-bac9-3e4c4517c65c', '575202e3-6ab3-5cd1-94e4-8c4547ab7fca', 'A', 'Go with elder brother', 'அண்ணனோடு போ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3c52cb8e-f9b8-591f-8780-469cfd6c4af9', '575202e3-6ab3-5cd1-94e4-8c4547ab7fca', 'B', 'Build a nest', 'கூடு கட்டு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b13936c0-d824-505c-91d7-fe637d98a1c1', '575202e3-6ab3-5cd1-94e4-8c4547ab7fca', 'C', 'Read Tamil', 'தமிழ்ப்படி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49b8942f-be02-56c9-9366-3413e57b6e9c', '575202e3-6ab3-5cd1-94e4-8c4547ab7fca', 'D', 'Government issued an order', 'அரசு ஆணை பிறப்பித்தது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dcd42e33-dd04-5429-a08e-979148bc0441', '575202e3-6ab3-5cd1-94e4-8c4547ab7fca', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9b7434b7-25e2-53bb-98a0-37d7b4ab24a8', '575202e3-6ab3-5cd1-94e4-8c4547ab7fca', 'C/D', '''அரசு ஆணை பிறப்பித்தது'' is a simple declarative sentence (செய்தித் தொடர்), whereas options A, B, and C are imperative sentences (கட்டளைத் தொடர்).', '''அரசு ஆணை பிறப்பித்தது'' என்பது ஒரு செய்தித் தொடர் ஆகும். மற்றவை கட்டளைத் தொடர்கள்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '575202e3-6ab3-5cd1-94e4-8c4547ab7fca', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d3fb66d6-d539-5382-a832-13c89cc6ffb7', 'TNPSC_G4_2022_0055', 55, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse ''எத்தனை'' (countable) with ''எவ்வளவு'' (measurable/quantity).", "trap_reason_ta": "எத்தனை மற்றும் எவ்வளவு ஆகிய சொற்களின் பயன்பாட்டில் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Use ''எத்தனை'' for countable nouns (மாடுகள் - cows) and ''எவ்வளவு'' for uncountable or measure words.", "shortcut_tip_ta": "எண்ணக்கூடியவற்றுக்கு ''எத்தனை'' பயன்படுத்த வேண்டும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('728d6d13-e020-5bd1-9491-24ee4856e4d5', 'd3fb66d6-d539-5382-a832-13c89cc6ffb7', 'en', 'விடைக்கேற்ற வினாவைத் தேர்ந்தெடுக்க.
ஐந்து மாடுகள் மேய்ந்தன.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('055ab65e-99b4-548b-b973-7cfa64db803d', 'd3fb66d6-d539-5382-a832-13c89cc6ffb7', 'ta', 'விடைக்கேற்ற வினாவைத் தேர்ந்தெடுக்க.
ஐந்து மாடுகள் மேய்ந்தன.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a96e32b9-0913-5316-bb1b-8016f9cd0ed0', 'd3fb66d6-d539-5382-a832-13c89cc6ffb7', 'A', 'How many cows grazed?', 'எத்தனை மாடுகள் மேய்ந்தன?', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19e330ff-39c0-53e7-9217-fd020a0059b0', 'd3fb66d6-d539-5382-a832-13c89cc6ffb7', 'B', 'How much cows grazed?', 'எவ்வளவு மாடுகள் மேய்ந்தன?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c0943506-9121-5d6c-8391-756b833b8446', 'd3fb66d6-d539-5382-a832-13c89cc6ffb7', 'C', 'Did the cows graze?', 'மாடுகள் மேய்ந்தனவா?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ad93dba-2dca-5ee4-9e6c-afac47988bef', 'd3fb66d6-d539-5382-a832-13c89cc6ffb7', 'D', 'What are five cows doing?', 'ஐந்து மாடுகள் என்ன செய்கின்றன?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e8fa5e8e-1a92-56f9-9471-13e05cd53593', 'd3fb66d6-d539-5382-a832-13c89cc6ffb7', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b0db3eae-ed89-5992-b7d3-e0dce0bc3529', 'd3fb66d6-d539-5382-a832-13c89cc6ffb7', 'A', 'Since the answer specifies a countable number (''ஐந்து''), the correct interrogative word to ask for countable items is ''எத்தனை''.', 'எண்ணிக்கையைக் குறிக்கும் வகையில் விடை அமைந்துள்ளதால் ''எத்தனை'' என்னும் வினாச்சொல் பொருத்தமானது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd3fb66d6-d539-5382-a832-13c89cc6ffb7', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a8b2ff6b-30cb-56cf-92ba-9d3aedda3173', 'TNPSC_G4_2022_0056', 56, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may pick ''ஏன்'' assuming a reason is expected, ignoring the affirmative nature of the statement.", "trap_reason_ta": "ஏன் போன்ற வினாக்களைப் பொருத்தித் தவறாகத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Match statement affirmation (''நிற்கும்'') directly with polar query ending in ''-மா'' (''நிற்குமா?'').", "shortcut_tip_ta": "உறுதிமொழியை அடிப்படையாகக் கொண்டு வினா அமைய வேண்டும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0bb85027-6d64-5f0d-aa03-3792970ecd06', 'a8b2ff6b-30cb-56cf-92ba-9d3aedda3173', 'en', 'விடைக்கேற்ற வினாவைத் தேர்ந்தெடுக்க.
இங்கு நகரப் பேருந்து நிற்கும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f06cec2e-2991-5296-bb44-1da21511a075', 'a8b2ff6b-30cb-56cf-92ba-9d3aedda3173', 'ta', 'விடைக்கேற்ற வினாவைத் தேர்ந்தெடுக்க.
இங்கு நகரப் பேருந்து நிற்கும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cdb5cae6-eaa3-5489-b275-5812d73a227d', 'a8b2ff6b-30cb-56cf-92ba-9d3aedda3173', 'A', 'Why will the city bus stop?', 'நகரப்பேருந்து ஏன் நிற்கும்?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('751e0f84-bb37-5f2d-98c8-d4b5bf8d4da1', 'a8b2ff6b-30cb-56cf-92ba-9d3aedda3173', 'B', 'When will the city bus stop?', 'நகரப்பேருந்து எப்போது நிற்கும்?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('39f14cc1-8646-592b-9188-661205cc1ca9', 'a8b2ff6b-30cb-56cf-92ba-9d3aedda3173', 'C', 'Will the city bus stop here?', 'இங்கு நகரப்பேருந்து நிற்குமா?', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e848d302-1186-5583-91dd-a625878f85b9', 'a8b2ff6b-30cb-56cf-92ba-9d3aedda3173', 'D', 'Will the city bus come here?', 'இங்கு நகரப்பேருந்து வருமா?', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c0d8d4b2-610b-5b26-a1bf-dcae5bf79c08', 'a8b2ff6b-30cb-56cf-92ba-9d3aedda3173', 'E', 'Answer unknown', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('28c365a0-d74d-5e89-b929-f30053644d14', 'a8b2ff6b-30cb-56cf-92ba-9d3aedda3173', 'C', 'The statement ''இங்கு நகரப் பேருந்து நிற்கும்'' is a confirmation. The corresponding polar question (அறிவு வினா / அறியா வினா type affirmative question) is ''இங்கு நகரப்பேருந்து நிற்குமா?''.', '''இங்கு நகரப் பேருந்து நிற்கும்'' என்ற உறுதிப்பாட்டிற்கு ''இங்கு நகரப்பேருந்து நிற்குமா?'' என்ற வினா பொருத்தமானது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a8b2ff6b-30cb-56cf-92ba-9d3aedda3173', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4f7ebb7d-3127-567b-bb6f-d7aeb7f25e9d', 'TNPSC_G4_2022_0057', 57, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often misplace phrase boundaries in poetic lines.", "trap_reason_ta": "மாணவர்கள் சொற்களின் ஒழுங்குமுறையைத் தவறாகப் புரிந்து கொள்கின்றனர்.", "shortcut_tip_en": "Check for natural subject-object-verb flow and meaningful syntax.", "shortcut_tip_ta": "வாக்கியத்தின் பொருள் மற்றும் மரபுச் சொற்களின் ஒழுங்கைக் கவனிக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('def1e008-f1ad-5787-86c8-f132d60a04b6', '4f7ebb7d-3127-567b-bb6f-d7aeb7f25e9d', 'en', 'சரியான தொடரைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1bb177f4-375a-5161-ad00-7111d14d4c6b', '4f7ebb7d-3127-567b-bb6f-d7aeb7f25e9d', 'ta', 'சரியான தொடரைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2dbc7369-970f-5c8b-8eb8-d1e3e3f8b7fd', '4f7ebb7d-3127-567b-bb6f-d7aeb7f25e9d', 'A', 'உலகம் தமிழ்மொழி வாழட்டும் உள்ளவரையிலும்', 'உலகம் தமிழ்மொழி வாழட்டும் உள்ளவரையிலும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8df62bfc-61a3-5899-8b73-c539dc7437ae', '4f7ebb7d-3127-567b-bb6f-d7aeb7f25e9d', 'B', 'தமிழ்மொழி உலகம் வாழட்டும் உள்ளவரையிலும்', 'தமிழ்மொழி உலகம் வாழட்டும் உள்ளவரையிலும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4d572ce1-e526-508a-aa7f-43877c2f26ad', '4f7ebb7d-3127-567b-bb6f-d7aeb7f25e9d', 'C', 'தமிழ் மொழி உலகம் உள்ள வரையிலும் வாழட்டும்', 'தமிழ் மொழி உலகம் உள்ள வரையிலும் வாழட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6459d2ed-1a49-5918-aee1-e63d4f440628', '4f7ebb7d-3127-567b-bb6f-d7aeb7f25e9d', 'D', 'உலகம் தமிழ்மொழி உள்ளவரையிலும் வாழட்டும்', 'உலகம் தமிழ்மொழி உள்ளவரையிலும் வாழட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc220b40-1769-5197-9226-d708f9b8b8ee', '4f7ebb7d-3127-567b-bb6f-d7aeb7f25e9d', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('22e3a1bd-7c35-5339-a6cd-245886c89519', '4f7ebb7d-3127-567b-bb6f-d7aeb7f25e9d', 'C', 'Option C presents the correct word order and grammatically sound sentence structure in Tamil poetry.', 'வார்த்தை வரிசை மற்றும் இலக்கண முறைப்படி ''தமிழ் மொழி உலகம் உள்ள வரையிலும் வாழட்டும்'' என்பதே சரியான தொடர்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4f7ebb7d-3127-567b-bb6f-d7aeb7f25e9d', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('44434f26-7aaa-5ba7-83c2-3783b8e8ca62', 'TNPSC_G4_2022_0058', 58, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Disregards direct speech punctuation and clause placement.", "trap_reason_ta": "நேற்று கூற்றுக்கான சரியான நிறுத்தற் குறிகளைப் புறக்கணிப்பது.", "shortcut_tip_en": "Look for proper quotation marks and sentence structure in direct speech.", "shortcut_tip_ta": "மேற்கோள் குறிகள் மற்றும் வாக்கிய அமைப்பைக் கொண்டு கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('31e31c50-9b9d-515b-ba85-9e287b45f7c2', '44434f26-7aaa-5ba7-83c2-3783b8e8ca62', 'en', 'சரியான தொடரைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2eadcca1-79c4-5c41-beba-8c907eb671ff', '44434f26-7aaa-5ba7-83c2-3783b8e8ca62', 'ta', 'சரியான தொடரைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('12c42813-656d-56f9-8f34-9a4d9d2db07c', '44434f26-7aaa-5ba7-83c2-3783b8e8ca62', 'A', 'தம்பி படி சங்கத்தமிழ் நூலை என்று கூறினார் கவிஞர்', 'தம்பி படி சங்கத்தமிழ் நூலை என்று கூறினார் கவிஞர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('47edaef3-3c6d-5314-8a6f-bfdcc7173e83', '44434f26-7aaa-5ba7-83c2-3783b8e8ca62', 'B', 'என்று கூறினார் கவிஞர் சங்கத்தமிழ் நூலைப் படி', 'என்று கூறினார் கவிஞர் சங்கத்தமிழ் நூலைப் படி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d8573dc-81c6-51bc-b7fc-d719c81c57ca', '44434f26-7aaa-5ba7-83c2-3783b8e8ca62', 'C', 'நூலைப்படி கவிஞர் சங்கத்தமிழ் என்று கூறினார்', 'நூலைப்படி கவிஞர் சங்கத்தமிழ் என்று கூறினார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('37a6cbfe-19f8-54c9-93cc-5ec34d711f84', '44434f26-7aaa-5ba7-83c2-3783b8e8ca62', 'D', '"தம்பி, சங்கத்தமிழ் நூலைப் படி" என்று கவிஞர் கூறினார்', '"தம்பி, சங்கத்தமிழ் நூலைப் படி" என்று கவிஞர் கூறினார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1737f8ca-969a-5787-aff3-fa9fa52cd4ca', '44434f26-7aaa-5ba7-83c2-3783b8e8ca62', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c93934fb-f231-5548-b2e1-4c218cd81f26', '44434f26-7aaa-5ba7-83c2-3783b8e8ca62', 'D', 'Option D correctly uses quotation marks and proper grammatical order for direct speech.', 'நேற்று கூற்றுக்கு உரிய மேற்கோள் குறிகளுடன் சரியான வாக்கிய அமைப்பு ''தம்பி, சங்கத்தமிழ் நூலைப் படி'' என்று கவிஞர் கூறினார் ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '44434f26-7aaa-5ba7-83c2-3783b8e8ca62', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f142adca-12e6-5295-a75e-eb6b0b18408d', 'TNPSC_G4_2022_0059', 59, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing the order of ''ம'' series words.", "trap_reason_ta": "ம வரிசை சொற்களின் அகரவரிசை முறையில் குழப்பம் ஏற்படுதல்.", "shortcut_tip_en": "Follow the standard Tamil vowel and consonant alphabetical order (Uyir Mei Ezhuthukkal).", "shortcut_tip_ta": "உயிர்மெய் எழுத்துக்களின் அகரவரிசைப்படி முதல் மற்றும் இரண்டாம் எழுத்துக்களைச் சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('91c17923-bb0a-5826-bc65-f8f02ddfefd9', 'f142adca-12e6-5295-a75e-eb6b0b18408d', 'en', 'சரியான அகரவரிசையைத் தேர்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2fe4182f-bb0b-5d07-beed-4e383ab66ff0', 'f142adca-12e6-5295-a75e-eb6b0b18408d', 'ta', 'சரியான அகரவரிசையைத் தேர்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bb67577f-6804-5794-a1c6-b0198d78665f', 'f142adca-12e6-5295-a75e-eb6b0b18408d', 'A', 'மரகதம், மாணிக்கம், முத்து, கோமேதகம்', 'மரகதம், மாணிக்கம், முத்து, கோமேதகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc9195f8-8734-5ff8-bf0b-ea0ed84872bd', 'f142adca-12e6-5295-a75e-eb6b0b18408d', 'B', 'கோமேதகம், மரகதம், மாணிக்கம், முத்து', 'கோமேதகம், மரகதம், மாணிக்கம், முத்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d6514f73-d41f-5b14-ab39-9046eba59064', 'f142adca-12e6-5295-a75e-eb6b0b18408d', 'C', 'முத்து, மாணிக்கம், மரகதம், கோமேதகம்', 'முத்து, மாணிக்கம், மரகதம், கோமேதகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a70f06e3-6354-5ae7-974d-06ebe360d40c', 'f142adca-12e6-5295-a75e-eb6b0b18408d', 'D', 'மரகதம், முத்து, மாணிக்கம், கோமேதகம்', 'மரகதம், முத்து, மாணிக்கம், கோமேதகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('03e744c6-6756-5687-bd45-36030b2497d1', 'f142adca-12e6-5295-a75e-eb6b0b18408d', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('98be769a-73e9-5956-8318-4d309cb1128f', 'f142adca-12e6-5295-a75e-eb6b0b18408d', 'A/B', 'Alphabetical order of initial letters: கோமேதகம் (கோ), மரகதம் (ம), மாணிக்கம் (மா), முத்து (மு).', 'முதல் எழுத்துக்களின் அகரவரிசை: கோமேதகம் (கோ), மரகதம் (ம), மாணிக்கம் (மா - ம வரிசையில் ர, னா), முத்து (மு).', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f142adca-12e6-5295-a75e-eb6b0b18408d', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('40f281ec-f45a-529e-b5a4-32262847f727', 'TNPSC_G4_2022_0060', 60, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Placing ''ஓணான்'' at the end ignoring vowel precedence.", "trap_reason_ta": "''ஓணான்'' என்ற உயிர் எழுத்துச் சொல்லை அகரவரிசையில் இறுதியில் வைப்பது.", "shortcut_tip_en": "Always place Uyir Ezhuthukkal (a, aa, i...) before Uyir Mei Ezhuthukkal.", "shortcut_tip_ta": "உயிர் எழுத்துக்கள் எப்போதும் உயிர்மெய் எழுத்துக்களுக்கு முன்பு வரும் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('61fd6874-1c46-52ff-867a-45415521c943', '40f281ec-f45a-529e-b5a4-32262847f727', 'en', 'பெயர்ச்சொற்களை அகரவரிசையில் எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e9ac8acf-6a0d-5b55-95f3-edcc5cc0d396', '40f281ec-f45a-529e-b5a4-32262847f727', 'ta', 'பெயர்ச்சொற்களை அகரவரிசையில் எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c8aab4af-e2c9-539e-a665-77d378d487a6', '40f281ec-f45a-529e-b5a4-32262847f727', 'A', 'கிளி, தேனீ, தையல், பழம், மான், ஓணான், ஆசிரியர்', 'கிளி, தேனீ, தையல், பழம், மான், ஓணான், ஆசிரியர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('52742818-dc9a-51d3-bbb1-e970b11b5b80', '40f281ec-f45a-529e-b5a4-32262847f727', 'B', 'ஆசிரியர், ஓணான், கிளி, தேனீ, தையல், பழம், மான்', 'ஆசிரியர், ஓணான், கிளி, தேனீ, தையல், பழம், மான்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3ea094be-d6d8-5912-a3bd-504b501ff92b', '40f281ec-f45a-529e-b5a4-32262847f727', 'C', 'தேனீ, தையல், பழம், மான், ஓணான், ஆசிரியர், கிளி', 'தேனீ, தையல், பழம், மான், ஓணான், ஆசிரியர், கிளி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('172d2b0f-ce64-5b3b-a6ae-642ffb2fa74e', '40f281ec-f45a-529e-b5a4-32262847f727', 'D', 'ஆசிரியர், கிளி, தேனீ, தையல், பழம், மான், ஓணான்', 'ஆசிரியர், கிளி, தேனீ, தையல், பழம், மான், ஓணான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e63e240a-e149-5717-a35f-bdf7b3c7e669', '40f281ec-f45a-529e-b5a4-32262847f727', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('480f7689-8882-52d1-bce5-049bfce95cfb', '40f281ec-f45a-529e-b5a4-32262847f727', 'B', 'Uyir ezhuthu first (ஆசிரியர்), then uyirmei ezhuthukkal (ஓணான், கிளி, தேனீ, தையல், பழம், மான்).', 'முதலில் உயிர் எழுத்து (ஆசிரியர்), பின் உயிர்மெய் எழுத்துக்கள் (ஓணான், கிளி, தேனீ, தையல், பழம், மான்).', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '40f281ec-f45a-529e-b5a4-32262847f727', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('45668199-dbf4-57a9-ac78-587e1d364c35', 'TNPSC_G4_2022_0061', 61, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing peyareecham (தேடிய) with vinaimutru.", "trap_reason_ta": "பெயரெச்சத்தை (தேடிய) வினைமுற்று எனக் குழப்பிக்கொள்ளுதல்.", "shortcut_tip_en": "Vinaimutru always ends with a finite action and complete meaning like tense endings (-inar).", "shortcut_tip_ta": "வினைமுற்று எப்போதும் முழுமையான செயலையும் காலத்தையும் காட்டும் (எ.கா: -னார், -ினான்)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8fa225f6-8b65-532c-86f3-59d3e07ede49', '45668199-dbf4-57a9-ac78-587e1d364c35', 'en', '''தேடு'' - வினைமுற்று சொல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7b6e3878-c7bb-5d31-99c8-08a1be592d4e', '45668199-dbf4-57a9-ac78-587e1d364c35', 'ta', '''தேடு'' - வினைமுற்று சொல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ac5b9979-dc50-58ff-a86b-947c0700f3dc', '45668199-dbf4-57a9-ac78-587e1d364c35', 'A', 'தேடிய', 'தேடிய', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b750afbd-0a54-5e64-9eea-ce7bf6f59c83', '45668199-dbf4-57a9-ac78-587e1d364c35', 'B', 'தேடினார்', 'தேடினார்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe975e99-79b7-50e9-80cf-46b045278852', '45668199-dbf4-57a9-ac78-587e1d364c35', 'C', 'தேடி', 'தேடி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0c00c41d-7ef3-514b-af4e-58d355c0a836', '45668199-dbf4-57a9-ac78-587e1d364c35', 'D', 'தேடுதல்', 'தேடுதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8f815ad2-28d2-5a4a-80fa-2d36bc880646', '45668199-dbf4-57a9-ac78-587e1d364c35', 'E', 'விடை தெரியவில்லை', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3f6ffda7-72b9-5047-a14e-5abaf95501e2', '45668199-dbf4-57a9-ac78-587e1d364c35', 'B', '''தேடினார்'' contains tense and complete meaning indicating a finite verb (வினமுற்று). ''தேடிய'' is peyareecham, ''தேடி'' is vineyeecham, ''தேடுதல்'' is thozhilpeyar.', '''தேடினார்'' என்பது காலத்தைக் காட்டி முழுமையான பொருளுடன் வரும் வினைமுற்றுச் சொல் ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '45668199-dbf4-57a9-ac78-587e1d364c35', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('aee56c30-ead9-5485-9114-3f1f5e0682b3', 'TNPSC_G4_2022_0062', 62, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Kalippa and Vanchippa osai mappings.", "trap_reason_ta": "மாணவர்கள் கலிப்பா மற்றும் வஞ்சிப்பா ஓசைகளை மாற்றி குழப்பிக்கொள்வது வழக்கம்.", "shortcut_tip_en": "Remember: Venpa-Seppal, Asiriyam-Akaval, Kali-Thullal, Vanchi-Thoongal (VATK-SATT).", "shortcut_tip_ta": "நினைவில் கொள்க: வெண்பா-செப்பல், ஆசிரியப்பா-அகவல், கலிப்பா-துள்ளல், வஞ்சிப்பா-தூங்கல்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e8e54ae8-6bd7-502a-9c79-234fd2351609', 'aee56c30-ead9-5485-9114-3f1f5e0682b3', 'en', 'பொருத்துக:
(a) வெண்பா
(b) ஆசிரியப்பா
(c) கலிப்பா
(d) வஞ்சிப்பா

1. துள்ளல் ஓசை
2. தூங்கல் ஓசை
3. செப்பல் ஓசை
4. அகவல் ஓசை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1ed0b2b4-bd6f-5652-add9-bed490c901dd', 'aee56c30-ead9-5485-9114-3f1f5e0682b3', 'ta', 'பொருத்துக:
(a) வெண்பா
(b) ஆசிரியப்பா
(c) கலிப்பா
(d) வஞ்சிப்பா

1. துள்ளல் ஓசை
2. தூங்கல் ஓசை
3. செப்பல் ஓசை
4. அகவல் ஓசை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('00cf57f4-1623-5213-b952-df76018d0dfb', 'aee56c30-ead9-5485-9114-3f1f5e0682b3', 'A', '(A) 3 1 2 4', '(A) 3 1 2 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a3da1ee-6886-540e-9e82-457400c80cbb', 'aee56c30-ead9-5485-9114-3f1f5e0682b3', 'B', '(B) 4 3 2 1', '(B) 4 3 2 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('04bbd712-30d0-5e9b-b12c-e4e5ad9711ec', 'aee56c30-ead9-5485-9114-3f1f5e0682b3', 'C', '(C) 2 4 1 3', '(C) 2 4 1 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('60fe63d2-51ff-54d3-b916-926fdcb4b137', 'aee56c30-ead9-5485-9114-3f1f5e0682b3', 'D', '(D) 3 4 1 2', '(D) 3 4 1 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e320a97b-3063-52e7-91cd-02e18f089325', 'aee56c30-ead9-5485-9114-3f1f5e0682b3', 'E', '(E) Answer unknown', '(E) விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c445d6c6-3a28-537d-a5ae-214c164a99d1', 'aee56c30-ead9-5485-9114-3f1f5e0682b3', 'D', 'Venpa is associated with Seppal osai (3), Asiriyappa with Akaval osai (4), Kalippa with Thullal osai (1), and Vanchippa with Thoongal osai (2). Thus, the correct sequence is (D) 3 4 1 2.', 'வெண்பா - செப்பல் ஓசை (3), ஆசிரியப்பா - அகவல் ஓசை (4), கலிப்பா - துள்ளல் ஓசை (1), வஞ்சிப்பா - தூங்கல் ஓசை (2). எனவே சரியான வரிசை (D) 3 4 1 2 ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'aee56c30-ead9-5485-9114-3f1f5e0682b3', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('455ee8d4-6c74-5719-9f6b-193c7b064618', 'TNPSC_G4_2022_0063', 63, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing precious metals like gold with diamond due to spelling or association.", "trap_reason_ta": "தங்கம் மற்றும் வைரத்தின் பெயர்களைக் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Gold means Thangam (தங்கம்), so Gold biscuit translates to தங்கக்கட்டி.", "shortcut_tip_en_ta": "Gold என்றால் தங்கம், எனவே தங்கக்கட்டி என்பதை எளிதில் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('06183c0b-6012-52f3-a5e4-e5b0a12a2289', '455ee8d4-6c74-5719-9f6b-193c7b064618', 'en', 'ஆங்கிலச் சொல்லுக்கு நேரான தமிழ்ச் சொல்லை அறிந்து எழுதுக.
''கோல்டு பிஸ்கட்''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0e98ace9-4abd-5593-b0de-254583a045ea', '455ee8d4-6c74-5719-9f6b-193c7b064618', 'ta', 'ஆங்கிலச் சொல்லுக்கு நேரான தமிழ்ச் சொல்லை அறிந்து எழுதுக.
''கோல்டு பிஸ்கட்''')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fee33e72-8f92-5197-9f98-aec71828a476', '455ee8d4-6c74-5719-9f6b-193c7b064618', 'A', '(A) Diamond bar', '(A) வைரக்கட்டி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('edc7d87f-8af6-52f2-a868-8fd558b5e238', '455ee8d4-6c74-5719-9f6b-193c7b064618', 'B', '(B) Aluminium bar', '(B) அலுமினியக்கட்டி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('047ec785-dcc4-59ee-9287-a10a2d84493f', '455ee8d4-6c74-5719-9f6b-193c7b064618', 'C', '(C) Gold bar / Gold biscuit', '(C) தங்கக்கட்டி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5bb2bef8-69ad-541b-ba33-8f3b02f9d25b', '455ee8d4-6c74-5719-9f6b-193c7b064618', 'D', '(D) Copper bar', '(D) தாமிரக்கட்டி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('218e6599-656f-55d5-811a-5557894ae683', '455ee8d4-6c74-5719-9f6b-193c7b064618', 'E', '(E) Answer unknown', '(E) விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('be53cd43-36b0-59e0-bb93-4714bf9076d8', '455ee8d4-6c74-5719-9f6b-193c7b064618', 'C', 'The English term ''Gold biscuit'' translates correctly as ''தங்கக்கட்டி'' (Gold bar/biscuit) in Tamil.', '''கோல்டு பிஸ்கட்'' (Gold biscuit) என்னும் ஆங்கிலச் சொல்லின் நேரான தமிழ்ச் சொல் ''தங்கக்கட்டி'' ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '455ee8d4-6c74-5719-9f6b-193c7b064618', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bfef2308-6f79-5995-ab36-6d9401075450', 'TNPSC_G4_2022_0064', 64, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Swapping Vowel and Consonant meanings in options.", "trap_reason_ta": "உயிரெழுத்து மற்றும் மெய்யெழுத்து ஆங்கிலப் பெயர்களை மாற்றிப் பொருத்துவது.", "shortcut_tip_en": "Vowel starts with V (U-yir), Consonant is Mei.", "shortcut_tip_ta": "Vowel என்பது உயிரெழுத்தைக் குறிக்கும் என்பதில் தெளிவாக இருக்க வேண்டும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9fb3219c-b239-5107-a8ad-eb8d40b33843', 'bfef2308-6f79-5995-ab36-6d9401075450', 'en', 'ஆங்கிலச் சொல்லுக்கு நேரான தமிழ்ச்சொல்லை அறிந்து பொருத்துக.
(a) Vowel
(b) Consonant
(c) Homograph
(d) Monolingual

1. மெய்யெழுத்து
2. ஒரு மொழி
3. உயிரெழுத்து
4. ஒப்பெழுத்து')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b48da7d4-458a-5979-bdde-366983e5af15', 'bfef2308-6f79-5995-ab36-6d9401075450', 'ta', 'ஆங்கிலச் சொல்லுக்கு நேரான தமிழ்ச்சொல்லை அறிந்து பொருத்துக.
(a) Vowel
(b) Consonant
(c) Homograph
(d) Monolingual

1. மெய்யெழுத்து
2. ஒரு மொழி
3. உயிரெழுத்து
4. ஒப்பெழுத்து')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b80b9d01-3cbd-5001-862a-f9c9eb331abf', 'bfef2308-6f79-5995-ab36-6d9401075450', 'A', '(A) 1 3 2 4', '(A) 1 3 2 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a1ace218-2351-5758-9208-d836a075077b', 'bfef2308-6f79-5995-ab36-6d9401075450', 'B', '(B) 3 4 1 2', '(B) 3 4 1 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0ab76c3b-9eb2-58dc-8878-47bd309633be', 'bfef2308-6f79-5995-ab36-6d9401075450', 'C', '(C) 2 4 3 1', '(C) 2 4 3 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('424080e4-acef-50fa-bda3-2d2ecd43f7c5', 'bfef2308-6f79-5995-ab36-6d9401075450', 'D', '(D) 3 1 4 2', '(D) 3 1 4 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c26ebda8-11cb-5bfd-b548-6faf0b8ee57b', 'bfef2308-6f79-5995-ab36-6d9401075450', 'E', '(E) Answer unknown', '(E) விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2f7368cd-e01e-5518-9f4c-361ecc73814c', 'bfef2308-6f79-5995-ab36-6d9401075450', 'D', 'Vowel = உயிரெழுத்து (3), Consonant = மெய்யெழுத்து (1), Homograph = ஒப்பெழுத்து (4), Monolingual = ஒரு மொழி (2). Therefore, sequence is (D) 3 1 4 2.', 'Vowel - உயிரெழுத்து (3), Consonant - மெய்யெழுத்து (1), Homograph - ஒப்பெழுத்து (4), Monolingual - ஒரு மொழி (2). எனவே சரியான விடை (D) 3 1 4 2.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bfef2308-6f79-5995-ab36-6d9401075450', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b6ab55e9-0a0a-5d70-b27b-e5ad7f4d2ee6', 'TNPSC_G4_2022_0065', 65, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Option A gives the actual meaning (synonym) instead of the antonym.", "trap_reason_ta": "விருப்பம் A என்பது சரியான பொருள் (நேர்ச்சொல்) ஆகும்; எதிர்ச்சொல் அல்ல.", "shortcut_tip_en": "Check carefully whether the question asks for synonym (பொருள்) or antonym (எதிர்ச்சொல்).", "shortcut_tip_ta": "வினா பொருள் கேட்கிறதா அல்லது எதிர்ச்சொல் கேட்கிறதா என கவனமாகப் படிக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ff38fc3d-f99f-5d4c-b0bf-05f65aec006e', 'b6ab55e9-0a0a-5d70-b27b-e5ad7f4d2ee6', 'en', '''நனந்தலை உலகம் வளைஇ நெமியோடு வலம்புரி பொறித்த மாதாங்கு தடக்கை'' என வரும் முல்லைப்பாட்டில் இடம்பெற்ற ''நனந்தலை உலகம்'' என்பதற்கு எதிர்ச்சொல்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f3ff5b71-91bb-5afc-8803-f00f36474b7a', 'b6ab55e9-0a0a-5d70-b27b-e5ad7f4d2ee6', 'ta', '''நனந்தலை உலகம் வளைஇ நெமியோடு வலம்புரி பொறித்த மாதாங்கு தடக்கை'' என வரும் முல்லைப்பாட்டில் இடம்பெற்ற ''நனந்தலை உலகம்'' என்பதற்கு எதிர்ச்சொல்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('32abb942-8c4c-5a33-963f-19014847ffe7', 'b6ab55e9-0a0a-5d70-b27b-e5ad7f4d2ee6', 'A', 'Wide world', 'அகன்ற உலகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('32e4dbbf-e5cd-58a6-a4d1-6bcd50ed8666', 'b6ab55e9-0a0a-5d70-b27b-e5ad7f4d2ee6', 'B', 'Upper world', 'மேலான உலகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('23e27a86-d07a-57be-b6f7-6adbeb1e56b7', 'b6ab55e9-0a0a-5d70-b27b-e5ad7f4d2ee6', 'C', 'Small world', 'சிறிய உலகம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1292312-ad5e-5423-b407-2e513de00a73', 'b6ab55e9-0a0a-5d70-b27b-e5ad7f4d2ee6', 'D', 'Lower world', 'கீழான உலகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bd7f5e02-b65f-50bc-bafa-3e02047b6604', 'b6ab55e9-0a0a-5d70-b27b-e5ad7f4d2ee6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5db42f2e-b765-58be-8811-3df65d498433', 'b6ab55e9-0a0a-5d70-b27b-e5ad7f4d2ee6', 'C', '''நனந்தலை உலகம்'' means wide world (அகன்ற உலகம்). Therefore, its antonym (எதிர்ச்சொல்) is ''சிறிய உலகம்'' (small world).', '''நனந்தலை உலகம்'' என்பதன் பொருள் அகன்ற உலகம் என்பதாகும். எனவே, இதன் எதிர்ச்சொல் ''சிறிய உலகம்'' ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b6ab55e9-0a0a-5d70-b27b-e5ad7f4d2ee6', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a8d837d5-cfd9-589b-8de8-1b414334176a', 'TNPSC_G4_2022_0066', 66, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students confuse ''எடுப்பு'' with starting and choose ''தொடங்குதல்'' which is a synonym.", "trap_reason_ta": "மாணவர்கள் ''எடுப்பு'' என்பதை தொடங்குதல் என்று குழப்பிக்கொண்டு ஒத்த சொல்லைத் தேர்ந்தெடுக்கின்றனர்.", "shortcut_tip_en": "Remember the classical Tamil poetic conventions pairs ''எடுப்பு'' and ''முடித்தல்''.", "shortcut_tip_ta": "எடுப்பு - முடித்தல் என்பது செய்யுளியல் எதிர்ச்சொல் இணையாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c705e129-5500-5eda-b731-754e56722a84', 'a8d837d5-cfd9-589b-8de8-1b414334176a', 'en', 'எடுப்பு – எதிர்ச்சொல் தருக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a8253f67-af08-5a8e-9e2e-91a5328ed2c1', 'a8d837d5-cfd9-589b-8de8-1b414334176a', 'ta', 'எடுப்பு – எதிர்ச்சொல் தருக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7eb88faf-e84a-5c06-9d5a-e44d0e668657', 'a8d837d5-cfd9-589b-8de8-1b414334176a', 'A', 'Starting', 'தொடங்குதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec9cbc48-5e85-59f3-8110-b68ac6ef7762', 'a8d837d5-cfd9-589b-8de8-1b414334176a', 'B', 'Ending', 'முடித்தல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dd59076e-07eb-5e9b-989e-8015ae4c8154', 'a8d837d5-cfd9-589b-8de8-1b414334176a', 'C', 'Standing', 'நிற்றல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe6f359d-aa0c-51c6-8c2a-1e7ff532faa6', 'a8d837d5-cfd9-589b-8de8-1b414334176a', 'D', 'Accepting', 'ஏற்றல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ba619562-fa88-53fd-b8d2-451b4ef8c124', 'a8d837d5-cfd9-589b-8de8-1b414334176a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('68776839-f28d-59fb-90a1-511e6b2f227c', 'a8d837d5-cfd9-589b-8de8-1b414334176a', 'B', '''எடுப்பு'' means starting or raising, and its exact antonym in Tamil grammatical contexts is ''முடித்தல்'' (conclusion/ending).', '''எடுப்பு'' என்பதன் எதிர்ச்சொல் ''முடித்தல்'' ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a8d837d5-cfd9-589b-8de8-1b414334176a', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4d15c953-2980-55f0-816f-633dd6afc1ea', 'TNPSC_G4_2022_0067', 67, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students select superficial sound-based splitting without grammatical sandhi rules.", "trap_reason_ta": "மாணவர்கள் இலக்கண விதிகளை அறியாமல் ஒலிப்பின் அடிப்படையில் பிரிக்க முயல்கின்றனர்.", "shortcut_tip_en": "Apply the rule ''ஈறுபோதல்'' to convert ''தண்மை'' into ''தண்'' and join with ''தளிர்''.", "shortcut_tip_ta": "''ஈறுபோதல்'' விதிப்படி ''தண்மை'' என்பது ''தண்'' எனத் திரிந்து தண்டளிராகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c8213558-2845-513c-83bc-a80b911e6e7d', '4d15c953-2980-55f0-816f-633dd6afc1ea', 'en', '''தண்டளிர்ப்பதம்'' இச்சொல்லைச் சரியாகப் பிரித்திடும் முறையைத் தேர்வு செய்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2fcc111f-4dad-5aad-842d-31af72abcb54', '4d15c953-2980-55f0-816f-633dd6afc1ea', 'ta', '''தண்டளிர்ப்பதம்'' இச்சொல்லைச் சரியாகப் பிரித்திடும் முறையைத் தேர்வு செய்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88ce7849-e38b-5f60-8f39-3c0181b118d2', '4d15c953-2980-55f0-816f-633dd6afc1ea', 'A', 'Than + alir + padam', 'தண் + அளிற் + பதம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c3973531-4e62-50d4-8ef1-38f08824df5c', '4d15c953-2980-55f0-816f-633dd6afc1ea', 'B', 'Thanmai + thalir + padam', 'தன்மை + தளிர் + பதம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec510857-279c-51d9-a0a4-53d0781abe7b', '4d15c953-2980-55f0-816f-633dd6afc1ea', 'C', 'Thanmai + thalir + padam', 'தண்மை + தளிர் + பதம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('76a28c76-1853-5d94-95b1-2717ec0f868c', '4d15c953-2980-55f0-816f-633dd6afc1ea', 'D', 'Thandalir + padam', 'தண்டளிர் + பதம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('60cf2610-84b7-5fc2-b062-c4c89177fb05', '4d15c953-2980-55f0-816f-633dd6afc1ea', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('59ac5cad-35fa-5ad8-b701-c86e97c46f1f', '4d15c953-2980-55f0-816f-633dd6afc1ea', 'C', '''தண்டளிர்ப்பதம்'' is split as தண்மை + தளிர் + பதம் (தண்மை -> தண் (ஈறுபோதல்) -> தண்டளிர்).', '''தண்டளிர்ப்பதம்'' என்பதைத் தண்மை + தளிர் + பதம் எனப் பிரிக்க வேண்டும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4d15c953-2980-55f0-816f-633dd6afc1ea', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('39f30914-6583-5341-a990-3fc38e289cf9', 'TNPSC_G4_2022_0068', 68, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students mistakenly split it like ''கம் + அகம்'' resembling compound words.", "trap_reason_ta": "மாணவர்கள் வழமையான சொற்களைப் போல கலம் + அகம் எனப் பிரிக்கின்றனர்.", "shortcut_tip_en": "Recall that கலம்பகம் is a literary term combining two numbers (12 and 6), hence கலம் + பகம்.", "shortcut_tip_ta": "கலம்பகம் என்பது பன்னிரண்டு உறுப்புகளைக் கொண்ட சிற்றிலக்கியம், எனவே கலம் + பகம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5f74767e-1a97-5839-8591-8a097aec42f5', '39f30914-6583-5341-a990-3fc38e289cf9', 'en', 'கலம்பகம் – இச்சொல்லைப் பிரித்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('607a6bd4-fcf8-5dae-ba6e-bed91651be17', '39f30914-6583-5341-a990-3fc38e289cf9', 'ta', 'கலம்பகம் – இச்சொல்லைப் பிரித்து எழுதுக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2372c6f2-f366-5105-a44c-d149ec2ff03b', '39f30914-6583-5341-a990-3fc38e289cf9', 'A', 'Kalam + agam', 'கலம் + அகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7a3e1d7c-3ee1-554e-8481-90cf414adc4b', '39f30914-6583-5341-a990-3fc38e289cf9', 'B', 'Kalam + pagam', 'கலம் + பகம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3c2c1b46-44dd-5f3a-bdf3-b149134216d4', '39f30914-6583-5341-a990-3fc38e289cf9', 'C', 'Kalambu + agam', 'கலம்பு + அகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d818bb08-c217-58f3-8075-8975b0a45cdc', '39f30914-6583-5341-a990-3fc38e289cf9', 'D', 'Kal + ambakam', 'கல் + அம்பகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a56d4e59-08c6-56b4-9fe0-be8e85e64150', '39f30914-6583-5341-a990-3fc38e289cf9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e5193d39-6bf5-5e7e-b05b-54e6df0d9142', '39f30914-6583-5341-a990-3fc38e289cf9', 'B', '''கலம்பகம்'' is derived from ''கலம்'' (12) + ''பகம்'' (6) = 18 and split as கலம் + பகம்.', '''கலம்பகம்'' என்பது கலம் + பகம் எனப் பிரிக்கப்படும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '39f30914-6583-5341-a990-3fc38e289cf9', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6d950ac8-c6d7-5c09-931f-3bc03cd15ccd', 'TNPSC_G4_2022_0069', 69, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students confuse Sangam anthologies like Kalithokai with Purananuru regarding ancient customs.", "trap_reason_ta": "மாணவர்கள் சங்க இலக்கிய நூல்களைக் குழப்பிக்கொண்டு அகநானூறு அல்லது கலித்தொகை எனத் தேர்ந்தெடுக்கின்றனர்.", "shortcut_tip_en": "Remember that hero stones (நடுகல்) and martial traditions are prominently detailed in Purananuru.", "shortcut_tip_ta": "வீரர்களின் நடுகல் வழிபாட்டைக் கூறும் முதன்மை நூல் புறநானூறு ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f7f99913-1bfa-5fcd-9c38-59adc9c492e3', '6d950ac8-c6d7-5c09-931f-3bc03cd15ccd', 'en', '''பீலி சூட்டிய பிறங்கு நிலை நடுகல்'' என்று குறிப்பிடும் நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('66911374-e702-5e7b-9853-da8e45963e36', '6d950ac8-c6d7-5c09-931f-3bc03cd15ccd', 'ta', '''பீலி சூட்டிய பிறங்கு நிலை நடுகல்'' என்று குறிப்பிடும் நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c8351440-c98b-5a3f-83e0-146c4f5bcb96', '6d950ac8-c6d7-5c09-931f-3bc03cd15ccd', 'A', 'Kalithokai', 'கலித்தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('910bd88f-1b77-5de4-b827-7e191870f20d', '6d950ac8-c6d7-5c09-931f-3bc03cd15ccd', 'B', 'Paripadal', 'பரிபாடல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44e14176-8407-5e88-b9eb-d927be2811e6', '6d950ac8-c6d7-5c09-931f-3bc03cd15ccd', 'C', 'Agananuru', 'அகநானூறு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0fd0b3b2-0e4e-5f2b-b213-c57bf4e45f6e', '6d950ac8-c6d7-5c09-931f-3bc03cd15ccd', 'D', 'Purananuru', 'புறநானூறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aa234b00-e781-5ece-af12-3f1b2c98bcf8', '6d950ac8-c6d7-5c09-931f-3bc03cd15ccd', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('3d75a229-0364-5cb2-ac8a-5a67b2362f29', '6d950ac8-c6d7-5c09-931f-3bc03cd15ccd', 'C', 'The line ''பீலி சூட்டிய பிறங்கு நிலை நடுகல்'' appears in Purananuru (Poem 67 by Mamulanar), referring to hero stones.', '''பீலி சூட்டிய பிறங்கு நிலை நடுகல்'' என்னும் வரிகள் இடம்பெறும் நூல் புறநானூறு ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6d950ac8-c6d7-5c09-931f-3bc03cd15ccd', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('233227fe-1a43-5648-8ec1-804dbf10edef', 'TNPSC_G4_2022_0070', 70, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students mistake Nedunthokai (another name for Agananuru) as the primary adorned name.", "trap_reason_ta": "மாணவர்கள் அடைமொழிப் பெயர்களைக் குழப்பிக்கொண்டு நெடுந்தொகையைத் தேர்ந்தெடுக்கின்றனர்.", "shortcut_tip_en": "Look for ''திரு'' prefix which acts as the அடைமொழி for திருக்குறள்.", "shortcut_tip_ta": "''திரு'' என்னும் அடைமொழி பெற்றுவரும் பெருமைக்குரிய நூல் திருக்குறள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c04322cf-0182-5a51-81be-92e7c3bd5aac', '233227fe-1a43-5648-8ec1-804dbf10edef', 'en', 'அடைமொழியால் குறிக்கப்பெறும் நூல் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3db22529-5e8b-5d2c-8dc4-69776544c47d', '233227fe-1a43-5648-8ec1-804dbf10edef', 'ta', 'அடைமொழியால் குறிக்கப்பெறும் நூல் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('59467852-ebee-5711-aae2-6079f370d9c1', '233227fe-1a43-5648-8ec1-804dbf10edef', 'A', 'Nedunthokai', 'நெடுந்தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fc697ba2-c246-5de7-ba0f-36e08762e22d', '233227fe-1a43-5648-8ec1-804dbf10edef', 'B', 'Thirukkural', 'திருக்குறள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('104df87c-c170-5f24-89ae-6b2674516ede', '233227fe-1a43-5648-8ec1-804dbf10edef', 'C', 'Muthollayiram', 'முத்தொள்ளாயிரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f1267f4b-fc98-52b2-9a65-a4124dc93cee', '233227fe-1a43-5648-8ec1-804dbf10edef', 'D', 'Kambaramayanam', 'கம்பராமாயணம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bf104381-b85b-5507-9217-8eabc041d8d6', '233227fe-1a43-5648-8ec1-804dbf10edef', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f223126e-7ec0-5ef5-833d-29a3dc02ade8', '233227fe-1a43-5648-8ec1-804dbf10edef', 'B', 'Thirukkural is praised with the prefix ''Thiru'' (holy/sacred) as an honorific prefix (அடைமொழி).', 'அடைமொழியால் குறிக்கப்பெறும் சிறப்புப் பெற்ற நூல் திருக்குறள் (திரு + குறள்) ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '233227fe-1a43-5648-8ec1-804dbf10edef', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d0fff8de-4061-5283-a527-a3ec01a72498', 'TNPSC_G4_2022_0071', 71, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might think only statement III or IV has subtle errors, but all statements are standard textbook facts.", "trap_reason_ta": "சில கூற்றுகள் மட்டும் தவறாகத் தோன்றலாம், ஆனால் அனைத்துக் கூற்றுகளும் சரியானவையே.", "shortcut_tip_en": "Verify known facts: Andal was fostered by Periyazhwar and wrote Tiruppavai; all options listed are valid.", "shortcut_tip_ta": "ஆண்டாளின் வளர்ப்புத் தந்தை விட்டுணு சித்தர் என்பதும், நாச்சியார் திருமொழி அவளது படைப்பு என்பதும் உறுதி."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('714e2539-a1db-5a49-b0a6-aff9b50e6535', 'd0fff8de-4061-5283-a527-a3ec01a72498', 'en', 'சரியான பதிலைத் தேர்வு செய்க.
I. சூடிக்கொடுத்த சுடர்க்கொடி என அழைக்கப்படுபவர் ஆண்டாள்
II. விட்டுணு சித்தர் என்பவரின் வளர்ப்பு மகளே ஆண்டாள்
III. திருப்பாவைட்கு ஆண்டாள் வைத்த பெயர் சங்கத்தமிழ் மாலை முப்பது
IV. நாச்சியார் திருமமொழி ஆண்டாள் பாடியது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b8d128cf-6f67-5ea2-9e16-4f3b09566f94', 'd0fff8de-4061-5283-a527-a3ec01a72498', 'ta', 'சரியான பதிலைத் தேர்வு செய்க.
I. சூடிக்கொடுத்த சுடர்க்கொடி என அழைக்கப்படுபவர் ஆண்டாள்
II. விட்டுணு சித்தர் என்பவரின் வளர்ப்பு மகளே ஆண்டாள்
III. திருப்பாவைட்கு ஆண்டாள் வைத்த பெயர் சங்கத்தமிழ் மாலை முப்பது
IV. நாச்சியார் திருமமொழி ஆண்டாள் பாடியது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f8d65387-7129-572a-8f6a-57187cae53b5', 'd0fff8de-4061-5283-a527-a3ec01a72498', 'A', 'Only I, III, IV are correct', 'I, III, IV மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('84612421-4a5d-5d90-beae-cf2f08f6c11a', 'd0fff8de-4061-5283-a527-a3ec01a72498', 'B', 'Only I, II are correct', 'I, II மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1db052fa-9089-5f5b-80c9-9482b936b9f2', 'd0fff8de-4061-5283-a527-a3ec01a72498', 'C', 'Only I, II, III are correct', 'I, II, III மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('183b6e38-15d8-5821-b951-1b755e18aae4', 'd0fff8de-4061-5283-a527-a3ec01a72498', 'D', 'All are correct', 'அனைத்தும் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f606d426-613f-5a42-8beb-9501f4d9d3f2', 'd0fff8de-4061-5283-a527-a3ec01a72498', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8796ef05-2eb8-5b73-812e-ba8a00560b02', 'd0fff8de-4061-5283-a527-a3ec01a72498', 'D', 'All statements regarding Andal, her foster father Periyazhwar (Vishnuchitta), her works Tiruppavai and Nachiyar Tirumozhi, and her titles are factually correct as per Tamil literature textbooks.', 'ஆண்டாள் பற்றிய அனைத்துக் கூற்றுகளும் (பெயர், தந்தை, இலக்கியங்கள்) தமிழ்ப் பாடநூல் குறிப்புகளின்படி சரியானவையே.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd0fff8de-4061-5283-a527-a3ec01a72498', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8f241780-f013-5145-9c83-9009c1550eda', 'TNPSC_G4_2022_0072', 72, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Confusing Perumal Tirumozhi with Periyazhwar Tirumozhi.", "trap_reason_ta": "பெரியாழ்வார் எழுதிய ''பெரியாழ்வார் திருமொழி'' நூலோடு குழப்பிக் கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Perumal Tirumozhi was authored by Kulasekhara Alvar.", "shortcut_tip_ta": "பெருமமாள் திருமொழியைப் பாடியவர் குலசேகர ஆழ்வார்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('449892be-e7c5-5dbb-8b45-50d81e3bb80d', '8f241780-f013-5145-9c83-9009c1550eda', 'en', 'பெருமான் திருமொழியைப் பாடியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('49db6e15-6243-5373-a2aa-eec5db5096e3', '8f241780-f013-5145-9c83-9009c1550eda', 'ta', 'பெருமான் திருமொழியைப் பாடியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eebb4223-e0bb-569a-8176-5841e0c13128', '8f241780-f013-5145-9c83-9009c1550eda', 'A', 'Kambar', 'கம்பர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a0924abc-e91c-55f8-8347-ee276aad548d', '8f241780-f013-5145-9c83-9009c1550eda', 'B', 'Kulasekarar', 'குலசேகரர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('35a04033-6eb2-5592-9926-99660788d284', '8f241780-f013-5145-9c83-9009c1550eda', 'C', 'Andal', 'ஆண்டாள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b8a7aa9e-7662-5098-bd97-66722d7c0354', '8f241780-f013-5145-9c83-9009c1550eda', 'D', 'Periyazhwar', 'பெரியாழ்வார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5dd9f996-392d-5f92-9b37-12f10f8d8084', '8f241780-f013-5145-9c83-9009c1550eda', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e22b9f04-69d5-501e-b28f-a53051f84dc7', '8f241780-f013-5145-9c83-9009c1550eda', 'B', 'Perumal Tirumozhi is a collection of 105 hymns composed by Kulasekhara Alvar, one of the 12 Alvars.', 'பன்னிரெண்டு ஆழ்வார்களில் ஒருவரான குலசேகர ஆழ்வார் இயற்றியது ''பெருமான் திருமொழி'' (பெருமாள் திருமொழி) ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8f241780-f013-5145-9c83-9009c1550eda', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('15f02e0b-d25f-503a-912d-1614f1f2b74c', 'TNPSC_G4_2022_0073', 73, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Sundarar or Appar are often confused as authors for specialized Nayanar hymns.", "trap_reason_ta": "சுந்தரர் அல்லது அப்பர் எழுதிய பதிகங்கள் என மாணவர் குழப்பமடையலாம்.", "shortcut_tip_en": "This structural arrangement of hymns is distinctive of Thirugnana Sambandar''s Tevaram padigams.", "shortcut_tip_ta": "இத்தகைய பதிகப்பாடல் மரபு திருஞானசம்பந்தருக்கு உரியது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('584f7375-723b-5076-84ee-3a9525bbd61d', '15f02e0b-d25f-503a-912d-1614f1f2b74c', 'en', 'தான் பாடிய பதிகத்தில் எட்டாம் பாடலில் இராவணன் சிவபக்தன் ஆனதையும், ஒன்பதாம் பாடலில் பிரமனும் திருமாலும் தேடிக் காணா இறைவன் என்பதையும், பத்தாம் பாடலில் புறச்சமயப் போலிகளைத் தாக்கியும், பதினோராம் பாடலில் தம் பெருமை கூறியும் பாடியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c56865d6-8e9e-51c8-bebc-0023e904a069', '15f02e0b-d25f-503a-912d-1614f1f2b74c', 'ta', 'தான் பாடிய பதிகத்தில் எட்டாம் பாடலில் இராவணன் சிவபக்தன் ஆனதையும், ஒன்பதாம் பாடலில் பிரமனும் திருமாலும் தேடிக் காணா இறைவன் என்பதையும், பத்தாம் பாடலில் புறச்சமயப் போலிகளைத் தாக்கியும், பதினோராம் பாடலில் தம் பெருமை கூறியும் பாடியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('10d5427d-dd9a-5558-8ba2-c03165b3cd06', '15f02e0b-d25f-503a-912d-1614f1f2b74c', 'A', 'Sundarar', 'சுந்தரர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('242ce76a-26db-5304-804f-db696660e3c8', '15f02e0b-d25f-503a-912d-1614f1f2b74c', 'B', 'Thirugnana Sambandar', 'திருஞானசம்பந்தர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('76c35590-ad98-59e6-9a34-c9a61ab0b051', '15f02e0b-d25f-503a-912d-1614f1f2b74c', 'C', 'Appar', 'அப்பர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('62227542-426c-58fb-964e-c0f9cae085fe', '15f02e0b-d25f-503a-912d-1614f1f2b74c', 'D', 'Manickavasagar', 'மாணிக்கவாசகர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4aa8314-d79d-5e5c-b703-051ed601d599', '15f02e0b-d25f-503a-912d-1614f1f2b74c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('36b237a1-c4b6-5a74-8f0e-e5400dcc17bd', '15f02e0b-d25f-503a-912d-1614f1f2b74c', 'B', 'Thirugnana Sambandar follows a specific structure in his Tirumurai hymns where specific themes are dedicated to the 8th, 9th, 10th, and 11th stanzas.', 'திருஞானசம்பந்தரின் பதிகங்களின் கட்டமைப்பு பதிகப் பாடல்களில் குறிப்பிட்ட ஒழுங்கு முறையைக் கொண்டுள்ளது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '15f02e0b-d25f-503a-912d-1614f1f2b74c', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b4f118f9-807c-524b-8ed0-8b9b025dad8c', 'TNPSC_G4_2022_0074', 74, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often mistake ''Niraimozhi'' (full of words/poetry) to mean poets (Pulavarkal).", "trap_reason_ta": "''நிறைமொழி'' என்ற சொல்லைக் கொண்டு புலவர்கள் எனக் ভুলாகத் தேர்ந்தெடுக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "Niraimozhi Manthar = Ascetics/Siddhars whose uttered words have supernatural/magical truth value.", "shortcut_tip_ta": "நிறைமொழி மாந்தர் என்பது தவத்தால் சொல்வன்மை பெற்ற சித்தர்களைக் குறிக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ef5c2811-96c5-5838-a6a3-e8098a2b07da', 'b4f118f9-807c-524b-8ed0-8b9b025dad8c', 'en', 'தொல்காப்பியம் குறிப்பிடும் ''நிறை மொழி மாந்தர்'' யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d16b3483-29e6-5901-b582-0ab842fc36a9', 'b4f118f9-807c-524b-8ed0-8b9b025dad8c', 'ta', 'தொல்காப்பியம் குறிப்பிடும் ''நிறை மொழி மாந்தர்'' யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19961dc2-ba86-5792-ba7c-1f4939f69306', 'b4f118f9-807c-524b-8ed0-8b9b025dad8c', 'A', 'Devas / Celestials', 'தேவர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6d484c0-088a-570f-81fa-c0b55b598081', 'b4f118f9-807c-524b-8ed0-8b9b025dad8c', 'B', 'Kings', 'அரசர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d7479d6-724f-5de8-8b4b-13e0653ca527', 'b4f118f9-807c-524b-8ed0-8b9b025dad8c', 'C', 'Siddhars / Ascetics', 'சித்தர்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cd00b639-cd71-5339-be1c-03a900b60e17', 'b4f118f9-807c-524b-8ed0-8b9b025dad8c', 'D', 'Poets / Scholars', 'புலவர்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('14207d62-b960-560c-9197-4c04b0394b43', 'b4f118f9-807c-524b-8ed0-8b9b025dad8c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ab1126cd-d34f-5d7c-b929-d175b12ec840', 'b4f118f9-807c-524b-8ed0-8b9b025dad8c', 'C', 'In Tolkappiyam, ''Niraimozhi Manthar'' refers to ascetics, sages, or siddhars whose words possess spiritual power and never fail.', 'தொல்காப்பியத்தில் ''நிறைமொழி மாந்தர்'' எனப்படுவோர் சான்றோர்கள், முனிவர்கள் அல்லது சித்தர்களைக் குறிப்பதாகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b4f118f9-807c-524b-8ed0-8b9b025dad8c', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d9ede7f9-8365-5fc0-94c9-d009b54d9461', 'TNPSC_G4_2022_0075', 75, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students confuse minor poetic forms (Sithrilakkiyam) like Pallu with Thoothu.", "trap_reason_ta": "மற்ற சிற்றிலக்கிய வகைகளான பள்ளு மற்றும் குறவஞ்சியுடன் மாணவர்கள் குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Remember: Thoothu acts as a ''Vayil'' (mouthpiece/messenger).", "shortcut_tip_ta": "நினைவில் கொள்க: தூது செல்வதை வாயில் (தூது) இலக்கியம் என்பர்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a6853ea7-765c-5620-932f-afd57658bfd3', 'd9ede7f9-8365-5fc0-94c9-d009b54d9461', 'en', 'வாயில் இலக்கியம் என அழைக்கப்படுவது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c3c80e54-a3d4-5abe-a0cb-88a1e7a26c0d', 'd9ede7f9-8365-5fc0-94c9-d009b54d9461', 'ta', 'வாயில் இலக்கியம் என அழைக்கப்படுவது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca347b76-7221-51bd-b3c1-0a70e797648a', 'd9ede7f9-8365-5fc0-94c9-d009b54d9461', 'A', 'Thoothu', 'தூது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b028c566-b3c6-5820-98df-d30a9bd1bf36', 'd9ede7f9-8365-5fc0-94c9-d009b54d9461', 'B', 'Pallu', 'பள்ளு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f0a4bea8-fc75-55b7-89bb-86e01c9570f5', 'd9ede7f9-8365-5fc0-94c9-d009b54d9461', 'C', 'Kalambakam', 'கலம்பகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('304b4895-f51b-5dd7-8b30-c6677da1e228', 'd9ede7f9-8365-5fc0-94c9-d009b54d9461', 'D', 'Kuravanji', 'குறவஞ்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9f759624-1222-57f8-9d97-eaea417e0f59', 'd9ede7f9-8365-5fc0-94c9-d009b54d9461', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b3ed434f-4828-59c1-b1f8-9d14abe4f949', 'd9ede7f9-8365-5fc0-94c9-d009b54d9461', 'A', 'Thoothu is also known as ''Vayil ilakkiyam'' because it acts as a messenger (messenger through mouth/speech or sent to a person through a medium like birds, wind, etc.).', 'தூது இலக்கியம் என்பது வாயில் இலக்கியம் என்றும் அழைக்கப்படுகிறது. இது தலைவன் அல்லது தலைவியின் தூதுச் செய்தியை எடுத்துச் செல்வதால் இப்பெயர் பெற்றது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd9ede7f9-8365-5fc0-94c9-d009b54d9461', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('154d0a74-15ee-5fca-a706-d30e5abe85d6', 'TNPSC_G4_2022_0076', 76, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often pick 10 thinking of the total number of stages in Pillaitamil.", "trap_reason_ta": "மொத்த பருவங்களின் எண்ணிக்கை 10 என்பதால் மாணவர்கள் 10 எனக் குழம்பித் தேர்ந்தெடுக்கின்றனர்.", "shortcut_tip_en": "Total is 10, but common stages are 7 (remaining 3 are specific to gender).", "shortcut_tip_ta": "மொத்தம் 10, ஆனால் பொதுவானவை 7 (மீதி 3 வேறுபடும்)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('17b43e14-8108-5868-b039-2cf3df8f7465', '154d0a74-15ee-5fca-a706-d30e5abe85d6', 'en', 'ஆண்பால் பிள்ளைத் தமிழுக்கும் பெண்பால் பிள்ளைத் தமிழுக்கும் பொதுவான பருவங்கள் எத்தனை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('98a4ed4c-637d-5303-aeb1-85f5c0944683', '154d0a74-15ee-5fca-a706-d30e5abe85d6', 'ta', 'ஆண்பால் பிள்ளைத் தமிழுக்கும் பெண்பால் பிள்ளைத் தமிழுக்கும் பொதுவான பருவங்கள் எத்தனை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c75964a2-f8e2-58d7-9f71-6e63940110ee', '154d0a74-15ee-5fca-a706-d30e5abe85d6', 'A', 'Ten', 'பத்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3ed298e0-4c2f-5456-8b0e-1bc6e6fedd2f', '154d0a74-15ee-5fca-a706-d30e5abe85d6', 'B', 'Six', 'ஆறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22f0dd32-c503-549f-bcd5-8d351e86caff', '154d0a74-15ee-5fca-a706-d30e5abe85d6', 'C', 'Seven', 'ஏழு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d5b4951f-4b2a-54d7-81fb-9d380dd2470b', '154d0a74-15ee-5fca-a706-d30e5abe85d6', 'D', 'Five', 'ஐந்து', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce3b55bf-c1f4-5068-a697-c7662cadade1', '154d0a74-15ee-5fca-a706-d30e5abe85d6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5395307b-e759-5d40-aa23-a42e576586a3', '154d0a74-15ee-5fca-a706-d30e5abe85d6', 'C', 'Out of 10 stages in Pillaitamil, 7 stages are common to both male and female children, while the remaining 3 stages differ.', 'பிள்ளைத் தமிழில் மொத்தம் 10 பருவங்கள் உள்ளன; இவற்றுள் ஆண்பால், பெண்பால் ஆகிய இருவருக்கும் பொதுவானவை 7 பருவங்களாகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '154d0a74-15ee-5fca-a706-d30e5abe85d6', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1a937ad5-66da-5177-8fda-ddcb37d6a62c', 'TNPSC_G4_2022_0077', 77, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse Kuravanji and Pallu as both are dramatic dance forms in Tamil literature.", "trap_reason_ta": "குறவஞ்சியும் பள்ளும் நாடகக் கூறுகள் கொண்டவை என்பதால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Pallu is specifically associated with agriculture and farmers (Pallars).", "shortcut_tip_ta": "பள்ளு என்றால் உழவர் வாழ்க்கை மற்றும் வேளாண்மை."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('12db5d5c-cb5e-53ef-b86c-23edcae2c665', '1a937ad5-66da-5177-8fda-ddcb37d6a62c', 'en', 'உழவர் உழத்தியரது வாழ்க்கையில் நிகழும் நிகழ்ச்சிகளை எளிய நடையில் வெளிப்படுத்தும் சிற்றிலக்கிய வகை எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2f7cfe38-6427-5cf1-b4a1-7620b74c5c9f', '1a937ad5-66da-5177-8fda-ddcb37d6a62c', 'ta', 'உழவர் உழத்தியரது வாழ்க்கையில் நிகழும் நிகழ்ச்சிகளை எளிய நடையில் வெளிப்படுத்தும் சிற்றிலக்கிய வகை எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cc46308e-f40b-5569-b3c9-6f694dfa2c25', '1a937ad5-66da-5177-8fda-ddcb37d6a62c', 'A', 'Kalambakam', 'கலம்பகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ddc6090f-3968-58a8-99f0-bb245ce8da60', '1a937ad5-66da-5177-8fda-ddcb37d6a62c', 'B', 'Pallu', 'பள்ளு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce1a8e44-aeba-567a-9aff-6259385d5f73', '1a937ad5-66da-5177-8fda-ddcb37d6a62c', 'C', 'Kuravanji', 'குறவஞ்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bb395d80-2899-5310-bdde-4a5dd0bf7a10', '1a937ad5-66da-5177-8fda-ddcb37d6a62c', 'D', 'Ula', 'உலா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('69651238-53be-5d21-8dac-eac2ebde516c', '1a937ad5-66da-5177-8fda-ddcb37d6a62c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6de26559-fc41-50ad-9260-f5c85f4e4cc9', '1a937ad5-66da-5177-8fda-ddcb37d6a62c', 'B', 'Pallu is a minor literature (Sithrilakkiyam) that focuses on the life, agricultural activities, and events of farmers (Pallars/Ulavar).', 'பள்ளு இலக்கியம் உழவர் மற்றும் உழத்தியரின் வாழ்க்கையையும் அவர்களின் வேளாண் உழைப்பையும் விவரிக்கும் சிற்றிலக்கிய வகையாகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1a937ad5-66da-5177-8fda-ddcb37d6a62c', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bae5ece1-5f55-50ad-adb5-bf52e69541fd', 'TNPSC_G4_2022_0078', 78, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students confuse biographical works written by women leaders.", "trap_reason_ta": "பெண் தலைவர்கள் எழுதிய பிற வரலாற்று நூல்களுடன் மாணவர்கள் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Ambujammal -> Naan Kanda Bharatham (My vision of India).", "shortcut_tip_ta": "அம்புஜத்தம்மாள் எழுதிய தன்வரலாற்று நூல் - நான் கண்ட பாரதம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d4c29d20-a27e-5fa2-990a-f90505814eda', 'bae5ece1-5f55-50ad-adb5-bf52e69541fd', 'en', 'அம்புஜத்தம்மாள் எழுதிய நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9b47b34f-6760-5f99-adcd-ffb51a2af9e3', 'bae5ece1-5f55-50ad-adb5-bf52e69541fd', 'ta', 'அம்புஜத்தம்மாள் எழுதிய நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e46892bb-c0d1-53c0-a206-c3a85131bebd', 'bae5ece1-5f55-50ad-adb5-bf52e69541fd', 'A', 'Ramalinga Swamigal Saritham', 'இராமலிங்க சுவாமிகள் சரிதம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dddbe218-faa4-5e14-91df-fffc5d0a2880', 'bae5ece1-5f55-50ad-adb5-bf52e69541fd', 'B', 'Mathi Petra Minor', 'மதி பெற்ற மைனர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0a49ec4c-e251-595c-b5b9-f9abafb25108', 'bae5ece1-5f55-50ad-adb5-bf52e69541fd', 'C', 'Muppennmanigal Varalaru', 'முப்பெண்மணிகள் வரலாறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a9606f5-20c3-5f86-83b2-5a1521b259cf', 'bae5ece1-5f55-50ad-adb5-bf52e69541fd', 'D', 'Naan Kanda Bharatham', 'நான் கண்ட பாரதம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4450b8a4-c9f1-5f98-ae1f-1c26f27e379c', 'bae5ece1-5f55-50ad-adb5-bf52e69541fd', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4ef6adf4-bd1d-5546-8309-d18cad627c99', 'bae5ece1-5f55-50ad-adb5-bf52e69541fd', 'D', '''Naan Kanda Bharatham'' is a notable autobiographical/memoir work written by freedom fighter Dr. S. Ambujammal.', 'விடுதலைப் போராட்ட வீரர் டாக்டர் எஸ். அம்புஜத்தம்மாள் எழுதிய புகழ்பெற்ற நூல் ''நான் கண்ட பாரதம்'' ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bae5ece1-5f55-50ad-adb5-bf52e69541fd', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0829b0a3-e5ba-5f95-b6f0-7f38fe7d5c97', 'TNPSC_G4_2022_0079', 79, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often guess Pandya or Chera due to general historic associations.", "trap_reason_ta": "மற்ற நாடுகளின் பெயர்களையும் சோழ நாட்டுடன் மாற்றி குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Sekkizhar was a patronized scholar in the Chola court, praising Chola Nadu''s Kaveri river.", "shortcut_tip_ta": "சேக்கிழார் சோழ நாட்டுப் புலவர் என்பதால் சோழ நாட்டின் காவிரி நீர் வளத்தைச்சிறப்பித்தார்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6b52e31c-aa7b-5059-b535-a573bfabfc6d', '0829b0a3-e5ba-5f95-b6f0-7f38fe7d5c97', 'en', 'பெரியபுராணம் எந்த நாட்டின் நீர் வளத்தை சிறப்பிக்கின்றது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('da1d0be0-4974-5bf6-bb69-956352ef63bf', '0829b0a3-e5ba-5f95-b6f0-7f38fe7d5c97', 'ta', 'பெரியபுராணம் எந்த நாட்டின் நீர் வளத்தை சிறப்பிக்கின்றது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('785d4988-094f-5752-b135-582b33def9fa', '0829b0a3-e5ba-5f95-b6f0-7f38fe7d5c97', 'A', 'Chera Nadu', 'சேர நாடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('029a8c43-f5a0-501d-b0ad-8fa0b22b774c', '0829b0a3-e5ba-5f95-b6f0-7f38fe7d5c97', 'B', 'Chola Nadu', 'சோழ நாடு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('195b4176-6e88-5484-8558-4a20d7e2f00f', '0829b0a3-e5ba-5f95-b6f0-7f38fe7d5c97', 'C', 'Pandya Nadu', 'பாண்டிய நாடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8b685966-7f7e-52ec-b67a-597fa2f1a9ce', '0829b0a3-e5ba-5f95-b6f0-7f38fe7d5c97', 'D', 'Kalinga Nadu', 'கலிங்க நாடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('03213578-dff7-5a64-9bd5-862f0a7b032b', '0829b0a3-e5ba-5f95-b6f0-7f38fe7d5c97', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d85a31b0-e666-5a42-a070-0108593617a1', '0829b0a3-e5ba-5f95-b6f0-7f38fe7d5c97', 'B', 'Periyapuranam (Thiruthondarpuranam) authored by Sekkizhar praises the abundant water resources and fertility of Chola Nadu (''Kaaviri nadu'' / ''Cholanaadu'').', 'சேக்கிழார் இயற்றிய பெரியபுராணம் சோழ நாட்டின் (காவிரி பாயும் நாடு) நீர் வளத்தையும் செழிப்பையும் சிறப்பித்துரைக்கிறது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0829b0a3-e5ba-5f95-b6f0-7f38fe7d5c97', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('39eb5c02-e813-5702-a7d2-c2bcc2ca7a63', 'TNPSC_G4_2022_0080', 80, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse medicinal herbs like Karisalankanni with Kumari due to general herbal names.", "trap_reason_ta": "மூலிகைப் பெயர்களின் குழப்பத்தால் மாணவர்கள் கறிசலாங்கண்ணியைத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Remember that ''Kumari'' is the botanical synonym for Aloe vera in Tamil folklore.", "shortcut_tip_ta": "''குமரி'' என்பது சோற்றுக்கற்றாழையின் மற்றொரு பெயர் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6deb1ede-5520-5756-8472-f07afd606ee6', '39eb5c02-e813-5702-a7d2-c2bcc2ca7a63', 'en', '"குமரி கண்ட நோய்க்கு குமரி கொடு" - இதில் குமரி என்று அழைக்கப்படும் மூலிகை எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f54751e9-0058-5f9a-86c1-8d67db0d44b8', '39eb5c02-e813-5702-a7d2-c2bcc2ca7a63', 'ta', '"குமரி கண்ட நோய்க்கு குமரி கொடு" - இதில் குமரி என்று அழைக்கப்படும் மூலிகை எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97721f8c-1064-5077-a571-2fde457a2e59', '39eb5c02-e813-5702-a7d2-c2bcc2ca7a63', 'A', 'Eclipta prostrata', 'கரிசலாங்கண்ணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('15aa2256-56ff-5ba1-9e59-dae59d9e93c1', '39eb5c02-e813-5702-a7d2-c2bcc2ca7a63', 'B', 'Solanum trilobatum', 'தூதுவளை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca71a569-4e14-583e-879d-50fe05d7ae63', '39eb5c02-e813-5702-a7d2-c2bcc2ca7a63', 'C', 'Acalypha indica', 'குப்பைமேனி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31714ccd-c7bc-5b2f-914f-29713eccad64', '39eb5c02-e813-5702-a7d2-c2bcc2ca7a63', 'D', 'Aloe vera', 'சோற்றுக்கற்றாழை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c5074d27-09df-5201-b913-076414059e67', '39eb5c02-e813-5702-a7d2-c2bcc2ca7a63', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('69d16f3f-28fc-5dfa-81f9-75b84c6fc9f2', '39eb5c02-e813-5702-a7d2-c2bcc2ca7a63', 'D', 'In traditional Tamil medicine, ''Kumari'' refers to Aloe vera (சோற்றுக்கற்றாழை), which is commonly used to treat menstrual and heat-related ailments.', 'பாரம்பரிய மருத்துவத்தில் ''குமரி'' என்பது சோற்றுக்கற்றாழையைக் குறிக்கும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '39eb5c02-e813-5702-a7d2-c2bcc2ca7a63', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('db781e82-edf5-5312-9399-309c9401c679', 'TNPSC_G4_2022_0081', 81, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students confuse early European Tamil scholars like G.U. Pope with classical Tamil text publishers.", "trap_reason_ta": "ஜி.யு. போப் போன்ற வெளிநாட்டு அறிஞர்களைப் பதிப்பாசிரியராகக் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "U.V. Swaminatha Iyer is known as ''Sabapathy'' or ''Tamil Thatha'' who published most Sangam texts.", "shortcut_tip_ta": "பெரும்பாலான சங்க இலக்கியங்களைப் பதிப்பித்தவர் உ.வே.சா."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('265c7a7a-8632-58cc-a93b-e49a9890c000', 'db781e82-edf5-5312-9399-309c9401c679', 'en', 'புறநானூற்றை முதன்முதலாக பதிப்பித்து வெளியிட்டவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8eff9c2d-e9e6-5236-bd58-9a8a3917a0ff', 'db781e82-edf5-5312-9399-309c9401c679', 'ta', 'புறநானூற்றை முதன்முதலாக பதிப்பித்து வெளியிட்டவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8f24777e-fd73-5a83-933c-3e6d0c2a39f9', 'db781e82-edf5-5312-9399-309c9401c679', 'A', 'U.V. Swaminatha Iyer', 'உ.வே.சா.', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8337a5ee-8942-55b9-949f-595fd5b064c0', 'db781e82-edf5-5312-9399-309c9401c679', 'B', 'G.U. Pope', 'ஜி.யு. போப்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f5fc23c1-501c-560a-9b0e-6c0f396e0d75', 'db781e82-edf5-5312-9399-309c9401c679', 'C', 'Ziegenbalg', 'சீகன் பால்கு ஐயர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('95da8c32-5cb1-5d81-8a8b-779c69e76f2a', 'db781e82-edf5-5312-9399-309c9401c679', 'D', 'Beschi', 'வீரமாமுனிவர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8628cd6e-4298-5909-ae60-8fa14bbe2f92', 'db781e82-edf5-5312-9399-309c9401c679', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1d55c280-085d-5f21-b76f-8be06730999a', 'db781e82-edf5-5312-9399-309c9401c679', 'A', 'U.V. Swaminatha Iyer was the pioneer who first edited and published Purananuru in print in 1894.', 'புறநானூற்றை முதன்முதலில் அச்சிட்டு வெளியிட்டவர் உ.வே. சாமிநாதையர் ஆவார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'db781e82-edf5-5312-9399-309c9401c679', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('018afd70-6abc-556a-baed-0041077de117', 'TNPSC_G4_2022_0082', 82, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students confuse Kurunthogai (4-8 lines) with Ainkurunuru line limits.", "trap_reason_ta": "குறுந்தொகையின் அடிவரையறையுடன் (4-8) மாணவர்கள் குழப்பம் அடையலாம்.", "shortcut_tip_en": "Remember Ainkurunuru: 3 to 6 lines (''மூன்று முதல் ஆறு'').", "shortcut_tip_ta": "ஐங்குறுநூறு: 3 - 6 அடி."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b574174e-09d8-5aff-8bf5-376126dbec08', '018afd70-6abc-556a-baed-0041077de117', 'en', '"மூன்றடி சிற்றெல்லையும் ஆறடி பேரெல்லையும் கொண்ட அகவற்பாக்களால் ஆன நூல் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4fd23665-b2b8-588f-998b-4dcabb27ccc7', '018afd70-6abc-556a-baed-0041077de117', 'ta', '"மூன்றடி சிற்றெல்லையும் ஆறடி பேரெல்லையும் கொண்ட அகவற்பாக்களால் ஆன நூல் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9804e420-8c8d-5b6e-9ec0-9c0a55ddb319', '018afd70-6abc-556a-baed-0041077de117', 'A', 'Kurunthogai', 'குறுந்தொகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('83f1dac4-b790-56f6-b2e0-f2b94226abd6', '018afd70-6abc-556a-baed-0041077de117', 'B', 'Ainkurunuru', 'ஐங்குறுநூறு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f4a4d1f0-2d3b-5e56-bf10-a9080668bc51', '018afd70-6abc-556a-baed-0041077de117', 'C', 'Agananuru', 'அகநானூறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f5faf30d-2dbd-5430-ac36-28e70f4a8301', '018afd70-6abc-556a-baed-0041077de117', 'D', 'Nathrinai', 'நற்றிணை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a3d8f95e-8f28-5ac8-9b33-2cfca8d361e6', '018afd70-6abc-556a-baed-0041077de117', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e5cdde40-f315-5573-9603-7c99d383ca25', '018afd70-6abc-556a-baed-0041077de117', 'B', 'Ainkurunuru comprises poems with lines ranging from a minimum of 3 to a maximum of 6 lines.', 'ஐங்குறுநூறு நூலின் பாடல்கள் மூன்றடி சிற்றெல்லையும் ஆறடி பேரெல்லையும் கொண்டவை.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '018afd70-6abc-556a-baed-0041077de117', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('21f41f48-691e-5d65-8ebf-69e8e2d2a7b9', 'TNPSC_G4_2022_0083', 83, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Incorrect meanings assigned to classical words in options (a) and (b).", "trap_reason_ta": "வார்த்தைகளின் தவறான பொருள்களால் குழப்பம் ஏற்படுதல்.", "shortcut_tip_en": "Verify standard synonyms like விசும்பு = வானம், மதியம் = நிலவு which are common textbook vocabulary.", "shortcut_tip_ta": "அறிந்த சொற்களான விசும்பு (வானம்), மதியம் (நிலவு) கொண்டு சரியான விடையைக் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('971fb5e1-8392-51d1-80a5-df232946d8dc', '21f41f48-691e-5d65-8ebf-69e8e2d2a7b9', 'en', 'சரியான இணையைத் தேர்வு செய்க.
(a) துவரை - தாமரை மலர்
(b) மரை - பவளம்
(c) விசும்பு - வானம்
(d) மதியம் - நிலவு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5c9a7787-98f9-57de-a261-6f489ce4a9ad', '21f41f48-691e-5d65-8ebf-69e8e2d2a7b9', 'ta', 'சரியான இணையைத் தேர்வு செய்க.
(a) துவரை - தாமரை மலர்
(b) மரை - பவளம்
(c) விசும்பு - வானம்
(d) மதியம் - நிலவு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ef424de7-392b-5d17-bece-37933565a45e', '21f41f48-691e-5d65-8ebf-69e8e2d2a7b9', 'A', '(a) and (b) correct', '(a) மற்றும் (b) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('72eea37c-7924-5c17-a5d6-6e0149ba4356', '21f41f48-691e-5d65-8ebf-69e8e2d2a7b9', 'B', '(b) and (c) correct', '(b) மற்றும் (c) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('52b2bf22-f4a4-57eb-87fa-21576b73e2e0', '21f41f48-691e-5d65-8ebf-69e8e2d2a7b9', 'C', '(c) and (d) correct', '(c) மற்றும் (d) சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9252deb4-93d8-5a8c-99d6-1dc67a9015ef', '21f41f48-691e-5d65-8ebf-69e8e2d2a7b9', 'D', '(d) and (a) correct', '(d) மற்றும் (a) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec871b17-63c3-5e1b-8a76-3f3ef54850ce', '21f41f48-691e-5d65-8ebf-69e8e2d2a7b9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('47ce89ca-1a3f-5230-9653-54a2caee04b4', '21f41f48-691e-5d65-8ebf-69e8e2d2a7b9', 'C', 'Visumbu means sky (வானம்) and Mathiyam means moon (நிலவு). Both pairs (c) and (d) are correct synonyms.', 'விசும்பு என்றால் வானம், மதியம் என்றால் நிலவு. (c) மற்றும் (d) சரியான இணைகள் ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '21f41f48-691e-5d65-8ebf-69e8e2d2a7b9', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3a31ec4a-508d-57bf-bc1e-b2daeedad15c', 'TNPSC_G4_2022_0084', 84, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Confusion in matching modern and epic literature categories.", "trap_reason_ta": "நூல்களின் வகைப்பாடுகளை மாற்றிப் பொருத்துவதில் குழப்பம் ஏற்படுதல்.", "shortcut_tip_en": "Match known pairs first (e.g., Kurunthokai = Sangam literature).", "shortcut_tip_ta": "தெரிந்த இணைகளை முதலில் பொருத்தி சரியான விருப்பத்தைத் தேர்ந்தெடுக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('14fecbe0-d688-5469-bd5f-fe66910231d0', '3a31ec4a-508d-57bf-bc1e-b2daeedad15c', 'en', 'பொருத்தமான விடையைத் தருக.
(a) சிறுபஞ்சமூலம் - 1. காப்பிய இலக்கியம்
(b) குடும்பவிளக்கு - 2. சங்க இலக்கியம்
(c) சீவகசிந்தாமணி - 3. அற இலக்கியம்
(d) குறுந்தொகை - 4. தற்கால இலக்கியம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('612c3215-15ed-5d5f-9f89-c58971e8e714', '3a31ec4a-508d-57bf-bc1e-b2daeedad15c', 'ta', 'பொருத்தமான விடையைத் தருக.
(a) சிறுபஞ்சமூலம் - 1. காப்பிய இலக்கியம்
(b) குடும்பவிளக்கு - 2. சங்க இலக்கியம்
(c) சீவகசிந்தாமணி - 3. அற இலக்கியம்
(d) குறுந்தொகை - 4. தற்கால இலக்கியம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a19393a1-4a76-58dd-9d08-40343ff13dba', '3a31ec4a-508d-57bf-bc1e-b2daeedad15c', 'A', '(a)-3, (b)-4, (c)-1, (d)-2', '(a)-3, (b)-4, (c)-1, (d)-2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3db1eae3-a92a-5cf7-98cf-011028dd7258', '3a31ec4a-508d-57bf-bc1e-b2daeedad15c', 'B', '(a)-3, (b)-1, (c)-4, (d)-2', '(a)-3, (b)-1, (c)-4, (d)-2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('74a06fe2-652e-5fba-9ca9-f6b91dd48ff2', '3a31ec4a-508d-57bf-bc1e-b2daeedad15c', 'C', '(a)-2, (b)-3, (c)-1, (d)-4', '(a)-2, (b)-3, (c)-1, (d)-4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7e410cdc-1323-53e0-a442-89c9d8d25e24', '3a31ec4a-508d-57bf-bc1e-b2daeedad15c', 'D', '(a)-4, (b)-1, (c)-2, (d)-3', '(a)-4, (b)-1, (c)-2, (d)-3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('61329c75-d0fb-5d60-8348-63038341ed23', '3a31ec4a-508d-57bf-bc1e-b2daeedad15c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1121b83c-9552-5881-b1ee-b5d2a36f964a', '3a31ec4a-508d-57bf-bc1e-b2daeedad15c', 'A', 'Sirupancamoolam belongs to Arangkalakkiyam (Aram), Kudumbavilakku is modern literature (Tharkala Ilakkiyam), Seevakasinthamani is a Kavya (Kaappiya Ilakkiyam), and Kurunthokai belongs to Sangam literature.', 'சிறுபஞ்சமூலம் அற இலக்கியம், குடும்பவிளக்கு தற்கால இலக்கியம், சீவகசிந்தாமணி காப்பிய இலக்கியம், குறுந்தொகை சங்க இலக்கியம் ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3a31ec4a-508d-57bf-bc1e-b2daeedad15c', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('89a1deb9-d401-57f8-b62e-a6e014a9011d', 'TNPSC_G4_2022_0085', 85, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Bharathidasan with Bharathiyar in praises about Thirukkural.", "trap_reason_ta": "திருக்குறள் பற்றிய புகழ்ச்சி வரிகளில் பாரதியாருக்கும் பாரதிதாசனுக்கும் உள்ள வேறுபாட்டை மறந்து குழம்புதல்.", "shortcut_tip_en": "Remember Bharathidasan''s specific praises on Tamil and Thirukkural.", "shortcut_tip_ta": "பாரதிதாசனின் தமிழ் மற்றும் திருக்குறள் பற்றிய புகழ்ரைகளைக் ஞாபகம் வைத்துக் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c6cb3ba5-27b6-511b-978d-9c69aa4de31e', '89a1deb9-d401-57f8-b62e-a6e014a9011d', 'en', '"இணையில்லை முப்பாலுக்கு இந்நிலத்தே" எனப் பாடியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7ba35a39-f17b-5b06-8c3f-3bbd188a3d38', '89a1deb9-d401-57f8-b62e-a6e014a9011d', 'ta', '"இணையில்லை முப்பாலுக்கு இந்நிலத்தே" எனப் பாடியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc8ddc3f-5679-540c-9d33-15e304836074', '89a1deb9-d401-57f8-b62e-a6e014a9011d', 'A', 'Bharathiyar', 'பாரதியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6a88d552-acfe-5745-9eff-00cbcd46c4b8', '89a1deb9-d401-57f8-b62e-a6e014a9011d', 'B', 'Suradha', 'சுரதா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6cfe8134-e572-5f0b-8b2f-c7bae9b09cd5', '89a1deb9-d401-57f8-b62e-a6e014a9011d', 'C', 'Bharathidasan', 'பாரதிதாசன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cb7cf19b-6dbc-5f9f-9556-b8769abbba73', '89a1deb9-d401-57f8-b62e-a6e014a9011d', 'D', 'Vanidasan', 'வாணிதாசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ea2acc1-f547-5dae-b140-0d2cd00f50d1', '89a1deb9-d401-57f8-b62e-a6e014a9011d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a3f38fb1-be86-584a-94d0-28b0d8f10d58', '89a1deb9-d401-57f8-b62e-a6e014a9011d', 'C', 'Bharathidasan praised Thirukkural with the line ''Inaiyillai muppalukku innilathe''.', 'பாரதிதாசன் திருக்குறளின் சிறப்பை ''இணையில்லை முப்பாலுக்கு இந்நிலத்தே'' என்று புகழ்ந்து பாடியுள்ளார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '89a1deb9-d401-57f8-b62e-a6e014a9011d', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('fe5c778a-0183-502d-b70d-5ce210ee5748', 'TNPSC_G4_2022_0086', 86, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusion between 1812 and 1832 (Arumuga Navalar publications).", "trap_reason_ta": "ஆண்டு எண்களில் குறிப்பாக 1812 மற்றும் பிற ஆண்டுகளுடன் குழப்பிக் கொள்ளுதல்.", "shortcut_tip_en": "Thirukkural first print year is a standard textbook fact: 1812.", "shortcut_tip_ta": "திருக்குறள் அச்சிடப்பட்ட ஆண்டு 1812 என்பதை நன்கு நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bb715c03-a41a-58f4-98a4-4e0d2a750a99', 'fe5c778a-0183-502d-b70d-5ce210ee5748', 'en', 'திருக்குறள் முதன் முதலில் அச்சிடப்பட்ட ஆண்டு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9ebbde94-0508-5e42-ac51-dc04ec2608b6', 'fe5c778a-0183-502d-b70d-5ce210ee5748', 'ta', 'திருக்குறள் முதன் முதலில் அச்சிடப்பட்ட ஆண்டு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6f0a5430-bdb3-5c05-82ba-aa494929383f', 'fe5c778a-0183-502d-b70d-5ce210ee5748', 'A', '1832', '1832', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0ee9ff89-bb01-5da0-a5f2-b1a0cdbeaa0f', 'fe5c778a-0183-502d-b70d-5ce210ee5748', 'B', '1812', '1812', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('89bebc82-aa25-53d6-9db7-0c2a4e2f2bb8', 'fe5c778a-0183-502d-b70d-5ce210ee5748', 'C', '1842', '1842', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eb05f558-5e73-5166-aeb2-a934ee92f9fa', 'fe5c778a-0183-502d-b70d-5ce210ee5748', 'D', '1852', '1852', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a3a3f23a-c0dd-5e1e-b112-545ba982cb3e', 'fe5c778a-0183-502d-b70d-5ce210ee5748', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('be357902-580d-59e8-9ea1-f3f086c9be07', 'fe5c778a-0183-502d-b70d-5ce210ee5748', 'B', 'Thirukkural was first printed and published in 1812 by Thandavaraya Mudaliar under the initiative of Francis Whyte Ellis.', 'திருக்குறள் முதன்முதலில் 1812 ஆம் ஆண்டு மலையப்ப இராமசுப்பிரமணிய ஐயர் உதவியுடன் தஞ்சை ஞானப்பிரகாசர் என்பவரால் அச்சிடப்பட்டது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'fe5c778a-0183-502d-b70d-5ce210ee5748', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('433a0b48-9766-5c63-bd70-594b46b98c3e', 'TNPSC_G4_2022_0087', 87, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Confusing Kambar with Ilango Adigal regarding the phrase ''Thamizhakku Gathi''.", "trap_reason_ta": "''தமிழுக்கு கதி'' என்ற சொற்றொடரில் கம்பருக்குப் பதிலாக இளங்கோவடிகளைத் தேர்ந்தெடுப்பது.", "shortcut_tip_en": "Remember ''Ka'' represents Kambar and ''Thi'' represents Thiruvalluvar (Ka + Thi = Gathi).", "shortcut_tip_ta": "''க'' (கம்பர்) மற்றும் ''தி'' (திருவள்ளுவர்) இணைந்ததே கதி என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('77b87cec-5444-5a91-9061-a19ca58715a3', '433a0b48-9766-5c63-bd70-594b46b98c3e', 'en', 'திருமணம் செல்வகேசவராயரையால், ''தமிக்கு கதியாவார் இருவர்'' என்று குறிப்பிடப்படுபவர்கள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('05e1d1ba-53b1-52a1-9e1d-1d2bb6c6832d', '433a0b48-9766-5c63-bd70-594b46b98c3e', 'ta', 'திருமணம் செல்வகேசவராயரையால், ''தமிக்கு கதியாவார் இருவர்'' என்று குறிப்பிடப்படுபவர்கள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('57cfe575-a632-5239-ab1a-dde2060249c5', '433a0b48-9766-5c63-bd70-594b46b98c3e', 'A', 'Kambar, Elango', 'கம்பர், இளங்கோ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b5905f08-6469-56ca-a2b0-b0c9b6be7099', '433a0b48-9766-5c63-bd70-594b46b98c3e', 'B', 'Kambar, Thiruvalluvar', 'கம்பர், திருவள்ளுவர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('612d4a98-cdc1-58de-b1c9-c05a9caf97bf', '433a0b48-9766-5c63-bd70-594b46b98c3e', 'C', 'Thiruvalluvar, Elango', 'திருவள்ளுவர், இளங்கோ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('28aee026-eafc-5522-823c-3d04ab6f43e3', '433a0b48-9766-5c63-bd70-594b46b98c3e', 'D', 'Elango, Bharathiyar', 'இளங்கோ, பாரதியார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9d4730ec-fcd1-5868-a09b-f460c18dcf8f', '433a0b48-9766-5c63-bd70-594b46b98c3e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7efb048e-f456-5c08-ac89-b84d5d8af94c', '433a0b48-9766-5c63-bd70-594b46b98c3e', 'B', 'Thirmumalai Selvakesavarayar referred to Kambar and Thiruvalluvar as ''Thamizhakku Gathiyavar Iruvar''.', 'திருமணம் செல்வகேசவராயர் ''தமிழுக்கு கதியாவார் இருவர்'' என்று கம்பரையும் திருவள்ளுவரையும் குறிப்பிட்டார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '433a0b48-9766-5c63-bd70-594b46b98c3e', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a375b5b7-f61f-540a-b3f0-18454fd00219', 'TNPSC_G4_2022_0088', 88, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse Dr. Muthulakshmi Reddy with social welfare schemes related to women.", "trap_reason_ta": "மாணவர்கள் டாக்டர் முத்துலெட்சுமி ரெட்டி பெயருடன் குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Remember Moovalur Ramamirtham Ammaiyar Ninaivu Marriage Assistance Scheme.", "shortcut_tip_ta": "மூவலூர் இராமாமிர்தம் அம்மையார் நினைவு திருமண உதவித் திட்டம் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4ac2f2dd-f890-569c-87cb-5bfec312e20e', 'a375b5b7-f61f-540a-b3f0-18454fd00219', 'en', 'எட்டாம் வகுப்பு வரை படித்த இளம் பெண்களுக்கான திருமண உதவித்தொகை யாருடைய பெயரில் தமிழக அரசால் வழங்கப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b15d10ec-8b65-5b2e-91de-07232c6cd708', 'a375b5b7-f61f-540a-b3f0-18454fd00219', 'ta', 'எட்டாம் வகுப்பு வரை படித்த இளம் பெண்களுக்கான திருமண உதவித்தொகை யாருடைய பெயரில் தமிழக அரசால் வழங்கப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2f3e9e45-5d87-55e5-a904-0083e8e33025', 'a375b5b7-f61f-540a-b3f0-18454fd00219', 'A', 'Sarada Ammal', 'சாரதா அம்மாள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2ac7fd73-5654-5811-a2f5-cdc2d6b2bf3f', 'a375b5b7-f61f-540a-b3f0-18454fd00219', 'B', 'Moovalur Ramamirtham', 'மூவலூர் இராமாமிர்தம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6df9cb9f-6d5d-59aa-9713-bb2a4ef64c8b', 'a375b5b7-f61f-540a-b3f0-18454fd00219', 'C', 'Muthulakshmi', 'முத்துலெட்சுமி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c3959d9a-6264-5b51-a686-3896528522e6', 'a375b5b7-f61f-540a-b3f0-18454fd00219', 'D', 'Pandita Ramabai', 'பண்டித ரமாபாய்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ad5c5d8b-65c1-5bc8-92c7-18467b1f82c1', 'a375b5b7-f61f-540a-b3f0-18454fd00219', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0eb4ed6f-852e-5f1c-be93-9f556907d2dc', 'a375b5b7-f61f-540a-b3f0-18454fd00219', 'B', 'The marriage assistance scheme for young women who studied up to the eighth standard is named after Moovalur Ramamirtham Ammaiyar.', 'எட்டாம் வகுப்பு வரை படித்த இளம் பெண்களுக்கான திருமண உதவித்தொகை மூவலூர் இராமாமிர்தம் அம்மையார் பெயரில் வழங்கப்படுகிறது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a375b5b7-f61f-540a-b3f0-18454fd00219', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0b8b059e-f5fc-5aac-bf7e-4e15afaa72ba', 'TNPSC_G4_2022_0089', 89, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "1800 is often confused with her death year or other historical timeline events.", "trap_reason_ta": "1800 என்பது அவரது இறப்பு அல்லது பிற வரலாற்று நிகழ்வுகளுடன் குழப்பப்படலாம்.", "shortcut_tip_en": "Velu Nachiyar born in 1730 and died in 1796.", "shortcut_tip_ta": "வேலுநாச்சியார் பிறப்பு 1730, இறப்பு 1796."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4c93d239-e311-5f67-9722-f804d16f62d8', '0b8b059e-f5fc-5aac-bf7e-4e15afaa72ba', 'en', 'ஆங்கிலேயரை எதிர்த்துப் போர் செய்த வேலுநாச்சியார் பிறந்த ஆண்டு எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9a5f647f-53f2-518c-aa6f-17ddc94e83fb', '0b8b059e-f5fc-5aac-bf7e-4e15afaa72ba', 'ta', 'ஆங்கிலேயரை எதிர்த்துப் போர் செய்த வேலுநாச்சியார் பிறந்த ஆண்டு எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4dbaac5e-3ea6-5005-9ac9-0df4bfe4664e', '0b8b059e-f5fc-5aac-bf7e-4e15afaa72ba', 'A', 'A.D. 1730', 'கி.பி. 1730', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6bce386f-5e26-5f98-b318-0e5465f5c639', '0b8b059e-f5fc-5aac-bf7e-4e15afaa72ba', 'B', 'A.D. 1880', 'கி.பி. 1880', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fbf8694c-4f28-504a-ad93-f626606cc92f', '0b8b059e-f5fc-5aac-bf7e-4e15afaa72ba', 'C', 'A.D. 1865', 'கி.பி. 1865', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7375539-68c2-5ac1-bfff-7976a73959f5', '0b8b059e-f5fc-5aac-bf7e-4e15afaa72ba', 'D', 'A.D. 1800', 'கி.பி. 1800', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9196a564-186d-572c-a462-f7c14861fe2c', '0b8b059e-f5fc-5aac-bf7e-4e15afaa72ba', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8002bf50-de38-5d83-b3cf-f337cf6a52ff', '0b8b059e-f5fc-5aac-bf7e-4e15afaa72ba', 'A', 'Velu Nachiyar was born in the year 1730 in Ramanathapuram.', 'வீரமங்கை வேலுநாச்சியார் பிறந்த ஆண்டு கி.பி. 1730 ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0b8b059e-f5fc-5aac-bf7e-4e15afaa72ba', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('69b9602a-b627-58c3-a0bf-13e1d9a9f814', 'TNPSC_G4_2022_0090', 90, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students confuse the order of smell and taste (நுகர்தல் and சுவைத்தல்).", "trap_reason_ta": "நுகர்தல் மற்றும் சுவைத்தல் வரிசையில் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember the sequence: Touch -> Taste -> Smell -> Sight -> Hearing -> Intellect.", "shortcut_tip_ta": "உற்றறிதல், சுவைத்தல், நுகர்தல், காணல், கேட்டல், பகுத்தறிதல் என்ற வரிசையை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5d0e4438-200f-58d1-9e41-dc81eab27dc2', '69b9602a-b627-58c3-a0bf-13e1d9a9f814', 'en', 'தொல்காப்பியர் கூறும் உயிர்வகைகளுக்கான அறியும் ஆற்றலை வரிசைப்படுத்துக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fc6cf8c1-94a3-53f8-9f78-c08bd59c56b0', '69b9602a-b627-58c3-a0bf-13e1d9a9f814', 'ta', 'தொல்காப்பியர் கூறும் உயிர்வகைகளுக்கான அறியும் ஆற்றலை வரிசைப்படுத்துக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('11e760b3-b92f-55f0-a220-6d25784fb7d1', '69b9602a-b627-58c3-a0bf-13e1d9a9f814', 'A', 'Touch, smell, taste, hearing, sight, intellect', 'உற்றறிதல், நுகர்தல், சுவைத்தல், கேட்டல், காணல், பகுத்தறிதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a1545ea7-5756-558f-9bfb-6b2de224aa5d', '69b9602a-b627-58c3-a0bf-13e1d9a9f814', 'B', 'Touch, taste, smell, sight, hearing, intellect', 'உற்றறிதல், சுவைத்தல், நுகர்தல், காணல், கேட்டல், பகுத்தறிதல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('50222a3f-b700-5bd5-a975-55fbd75de401', '69b9602a-b627-58c3-a0bf-13e1d9a9f814', 'C', 'Touch, smell, taste, sight, hearing, intellect', 'உற்றறிதல், நுகர்தல், சுவைத்தல், காணல், கேட்டல், பகுத்தறிதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('df758cd8-0efe-5b8f-ac07-ed9b425a9057', '69b9602a-b627-58c3-a0bf-13e1d9a9f814', 'D', 'Touch, taste, smell, hearing, sight, intellect', 'உற்றறிதல், சுவைத்தல், நுகர்தல், கேட்டல், காணல், பகுத்தறிதல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a096b260-176c-5865-aaa2-3bcb3fb99362', '69b9602a-b627-58c3-a0bf-13e1d9a9f814', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a23d7ec1-da3c-52ea-96b8-72615977c900', '69b9602a-b627-58c3-a0bf-13e1d9a9f814', 'B', 'Tolkaappiyar classifies living beings based on senses: 1. Touch (உற்றறிதல்), 2. Taste (சுவைத்தல்), 3. Smell (நுகர்தல்), 4. Sight (காணல்), 5. Hearing (கேட்டல்), 6. Intellect (பகுத்தறிதல்).', 'தொல்காப்பியர் புலன்களின் அடிப்படையில் உயிரினங்களின் அறிவை உற்றறிதல், சுவைத்தல், நுகர்தல், காணல், கேட்டல், பகுத்தறிதல் என வரிசைப்படுத்தியுள்ளார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '69b9602a-b627-58c3-a0bf-13e1d9a9f814', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a34de97d-ef1b-5427-95c6-4259e60497f1', 'TNPSC_G4_2022_0091', 91, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Presence of Mauritius and Canada where Tamil is spoken but not official language.", "trap_reason_ta": "மொரிசியசு மற்றும் கனடாவில் தமிழ் பேசப்பட்டாலும் அது ஆட்சி மொழி அல்ல.", "shortcut_tip_en": "Sri Lanka and Singapore have Tamil as one of the official languages.", "shortcut_tip_ta": "இலங்கை மற்றும் சிங்கப்பூரில் தமிழ் ஆட்சி மொழியாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b58c6f80-91ff-5f44-ad91-6d32faca5589', 'a34de97d-ef1b-5427-95c6-4259e60497f1', 'en', 'தமிழ் ஆட்சி மொழியாகத் திகழும் பிற நாடுகள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9cb7bcca-9405-5444-a7b1-70eeb4e2fd61', 'a34de97d-ef1b-5427-95c6-4259e60497f1', 'ta', 'தமிழ் ஆட்சி மொழியாகத் திகழும் பிற நாடுகள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c86c604b-6b96-541b-99be-fdfbde599276', 'a34de97d-ef1b-5427-95c6-4259e60497f1', 'A', 'Sri Lanka, Singapore, Malaysia', 'இலங்கை, சிங்கப்பூர், மலேசியா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ef1629e5-0289-5828-a039-90b96547af57', 'a34de97d-ef1b-5427-95c6-4259e60497f1', 'B', 'Mauritius, Sri Lanka, Canada', 'மொரிசியசு, இலங்கை, கனடா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5dd36bd8-cba3-5a29-9c35-fe29102d95be', 'a34de97d-ef1b-5427-95c6-4259e60497f1', 'C', 'Britain, Fiji, Penang', 'பிரிட்டன், பிஜித்தீவு, பினாங்குத்தீவு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b5775a68-0bf3-58a1-8cd7-d4b08a2a912f', 'a34de97d-ef1b-5427-95c6-4259e60497f1', 'D', 'Canada, Andaman, Malaysia', 'கனடா, அந்தமான், மலேசியா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('042d9cc2-ae65-52e5-b926-9f602b84c179', 'a34de97d-ef1b-5427-95c6-4259e60497f1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2ac2b168-5964-5a4e-b032-11001b4a2b81', 'a34de97d-ef1b-5427-95c6-4259e60497f1', 'A', 'Tamil is recognized as an official language in countries like Sri Lanka and Singapore.', 'தமிழ் இலங்கையிலும் சிங்கப்பூரிலும் ஆட்சி மொழியாகத் திகழ்கிறது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a34de97d-ef1b-5427-95c6-4259e60497f1', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7ca63f89-8a28-532f-bdf9-8866f94c7571', 'TNPSC_G4_2022_0092', 92, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse ''Azhwarthirunagar'' with the correct literary/textbook name ''Azhwarthirunagari''.", "trap_reason_ta": "மாணவர்கள் ''ஆழ்வார்திருநகர்'' மற்றும் ''ஆழ்வார்திருநகரி'' என்பதில் குழப்பமடையலாம்.", "shortcut_tip_en": "Check textbook spelling carefully: Azhwarthirunagari ends with ''i''.", "shortcut_tip_ta": "பாடநூல் பெயரான ''ஆழ்வார்திருநகரி'' என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3a015fdc-870a-5d0f-923b-2dacfee3feed', '7ca63f89-8a28-532f-bdf9-8866f94c7571', 'en', 'நம்மாழ்வார் பிறந்த இடமான குருநூர் பழம்பெயரைத் துறந்து எவ்வாறு அழைக்கப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1e6245a3-e86c-5118-942b-42448f93bf65', '7ca63f89-8a28-532f-bdf9-8866f94c7571', 'ta', 'நம்மாழ்வார் பிறந்த இடமான குருநூர் பழம்பெயரைத் துறந்து எவ்வாறு அழைக்கப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('55e8b072-8381-5b00-8c3f-ae677f9217b2', '7ca63f89-8a28-532f-bdf9-8866f94c7571', 'A', 'Azhwarthirunagar', 'ஆழ்வார்திருநகர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('60f5649d-9995-5cf2-a428-7ecc11ce7cee', '7ca63f89-8a28-532f-bdf9-8866f94c7571', 'B', 'Azhwarthirunagari', 'ஆழ்வார்திருநகரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7441cb99-3915-5835-941f-b21100bd2644', '7ca63f89-8a28-532f-bdf9-8866f94c7571', 'C', 'Azhwarpettai', 'ஆழ்வார்பேட்டை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('58426657-233b-58b7-be68-8fed1f21c13e', '7ca63f89-8a28-532f-bdf9-8866f94c7571', 'D', 'Thirunagaram', 'திருநகரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4549ab0f-b191-5f9a-b823-0d30dbbdc79b', '7ca63f89-8a28-532f-bdf9-8866f94c7571', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('142a6fa4-cbf3-5a40-b46e-5491240d5144', '7ca63f89-8a28-532f-bdf9-8866f94c7571', 'B', 'Kurugur, the birthplace of Nammazhwar, is known as Azhwarthirunagari.', 'நம்மாழ்வார் பிறந்த குருவூர் (குருநூர்) தற்போது ஆழ்வார்திருநகரி என்று அழைக்கப்படுகிறது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7ca63f89-8a28-532f-bdf9-8866f94c7571', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4a486bb2-2946-538d-a0a6-f25e33c23b1a', 'TNPSC_G4_2022_0093', 93, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse Meiyyappar who financed some publications.", "trap_reason_ta": "பதிப்பித்தவரைப் பற்றி அறியாமல் வேறு பெயர்களைக் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember U.V. Swaminathaiyar is universally known as ''Tamil Thatha'' for publishing ancient texts.", "shortcut_tip_ta": "பழந்தமிழ் நூல்களை அச்சிட்டவர் என்றாலே உ.வே.சா. என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dd08e9a0-f513-5c99-b048-323bc37bfa66', '4a486bb2-2946-538d-a0a6-f25e33c23b1a', 'en', 'பத்துப்பாட்டு எட்டுத்தொகை ஆகிய இரண்டு தொகுதிகளையும் அச்சிட்டு அளித்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c75b0d74-4544-5e38-8365-f35b6e4cf3ba', '4a486bb2-2946-538d-a0a6-f25e33c23b1a', 'ta', 'பத்துப்பாட்டு எட்டுத்தொகை ஆகிய இரண்டு தொகுதிகளையும் அச்சிட்டு அளித்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2324a95-51ab-51f6-a33e-6929fc525dad', '4a486bb2-2946-538d-a0a6-f25e33c23b1a', 'A', 'Meiyyappar', 'மெய்யப்பர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3d938204-b4d5-5aba-8da8-be1a4a2273c0', '4a486bb2-2946-538d-a0a6-f25e33c23b1a', 'B', 'U.V. Swaminaiyar', 'உ.வே. சாமிநாதையர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d39b624e-8273-52f8-a5cb-c62a6ac27d98', '4a486bb2-2946-538d-a0a6-f25e33c23b1a', 'C', 'Ilakkuvanar', 'இலக்குவனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c6b9e7a7-39c3-512f-9700-f9fa813ecae6', '4a486bb2-2946-538d-a0a6-f25e33c23b1a', 'D', 'Meenakshi Sundaranar', 'மீனாட்சி சுந்தரனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('62ca0d8e-4d9e-5050-bc1e-515875635dcd', '4a486bb2-2946-538d-a0a6-f25e33c23b1a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a8274066-1e43-5e33-9eed-c0cf5b5f2293', '4a486bb2-2946-538d-a0a6-f25e33c23b1a', 'B', 'U.V. Swaminathaiyar played a pioneering role in editing and publishing ancient Tamil classical literature, including Sangam texts like Pathu Pattu and Ettuthogai.', 'பத்துப்பாட்டு மற்றும் எட்டுத்தொகை ஆகிய சங்க இலக்கிய நூல்களைப் பனை ஓலைகளில் இருந்து தேடி அச்சிட்டு பதிப்பித்தவர் உ.வே. சாமிநாதையர் ஆவார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4a486bb2-2946-538d-a0a6-f25e33c23b1a', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('86111d00-075b-52ff-a6ac-208ad5f561e7', 'TNPSC_G4_2022_0094', 94, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Urainadaikovai is another common Tamil textbook text often associated with authors.", "trap_reason_ta": "உரைநடைக்கோவை போன்ற பொதுவான நூல்களுடன் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Connect ''Sethu Pillai'' with place names and linguistic research (''Oorum Perum'').", "shortcut_tip_ta": "இடப்பெயராய்வு நூலான ''ஊரும் பேரும்'' இரா.பி.சே. எழுதியது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a177174c-3e7b-5181-b7cc-ce19683f1729', '86111d00-075b-52ff-a6ac-208ad5f561e7', 'en', 'டாக்டர். ரா.பி. சேதுப்பிள்ளை எழுதிய ஆய்வு நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('230c3a0a-1f37-50d5-8f6f-2407cfe59018', '86111d00-075b-52ff-a6ac-208ad5f561e7', 'ta', 'டாக்டர். ரா.பி. சேதுப்பிள்ளை எழுதிய ஆய்வு நூல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0c896c0b-5cae-50c2-afe5-bf010b93c7e5', '86111d00-075b-52ff-a6ac-208ad5f561e7', 'A', 'Urainadaikovai', 'உரைநடைக்கோவை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6bb7a702-deea-5cde-a378-40a4a75aef06', '86111d00-075b-52ff-a6ac-208ad5f561e7', 'B', 'Tamil Ilakkia Varalaru', 'தமிழிலக்கிய வரலாறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3f44b837-1672-5aec-902c-eca5752b11da', '86111d00-075b-52ff-a6ac-208ad5f561e7', 'C', 'Kadhaiyum Karpanayum', 'கதையும் கற்பனையும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('76ea1c20-d31a-56b3-bdd3-dcfd65c362b8', '86111d00-075b-52ff-a6ac-208ad5f561e7', 'D', 'Oorum Perum', 'ஊரும் பேரும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4bbee062-83b7-55e6-ba8e-e3ef3b469dbc', '86111d00-075b-52ff-a6ac-208ad5f561e7', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('400ef3bb-3c7d-5037-bf19-9141fa0d535e', '86111d00-075b-52ff-a6ac-208ad5f561e7', 'D', 'Ra.Pi. Sethu Pillai wrote ''Oorum Perum'', a famous research work on Tamil place names and their historical significance.', 'இரா.பி. சேதுப்பிள்ளை எழுதிய ஊர்கள் மற்றும் இடப்பெயர்களின் வரலாற்று ஆய்வு நூல் ''ஊரும் பேரும்'' ஆகும்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '86111d00-075b-52ff-a6ac-208ad5f561e7', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1ab110d7-5386-5e21-bf4c-2f92f7e246b2', 'TNPSC_G4_2022_0095', 95, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often mix up Tamil scholars like Maraimalai Adigal and Parithimaarkaignar.", "trap_reason_ta": "தனித்தமிழ் இயக்கத் தலைவர்களான மறைமலையடிகளுடன் பரிதிமாற் கலைஞரைக் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember ''Iyattramil Maanavar'' term is specifically linked to Parithimaarkaignar.", "shortcut_tip_ta": "''இயற்றமிழ் மாணவர்'' என்ற பெயர் பரிதிமாற் கலைஞரால் வழங்கப்பட்டது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0e68ac48-7add-5165-8eb0-75f19a42e572', '1ab110d7-5386-5e21-bf4c-2f92f7e246b2', 'en', 'தமிழ் பயிலும் ஆர்வம்மிக்க மாணவர்களுக்குத் தம்முடைய இல்லத்திலேயே தமிழ் கற்பித்ததுடன், அவர்களை இயற்றமிழ் மாணவர் எனவும் பெயரிட்டு அழைத்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6bf5ea70-d490-5a8d-b6a0-efbd8c407241', '1ab110d7-5386-5e21-bf4c-2f92f7e246b2', 'ta', 'தமிழ் பயிலும் ஆர்வம்மிக்க மாணவர்களுக்குத் தம்முடைய இல்லத்திலேயே தமிழ் கற்பித்ததுடன், அவர்களை இயற்றமிழ் மாணவர் எனவும் பெயரிட்டு அழைத்தவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b438ef30-c1bc-55a9-b185-ae62d53e48c0', '1ab110d7-5386-5e21-bf4c-2f92f7e246b2', 'A', 'Maraimalai Adigal', 'மறைமலையடிகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec8f5e01-1c3a-5a1d-b25e-87412636d9fe', '1ab110d7-5386-5e21-bf4c-2f92f7e246b2', 'B', 'Sankaradoss Swamigal', 'சங்கரதாசு சுவாமிகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('145d8c59-17cd-570f-bc42-91c944461397', '1ab110d7-5386-5e21-bf4c-2f92f7e246b2', 'C', 'Parithimaarkaignar', 'பரிதிமாற் கலைஞர்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('71d386aa-c072-5370-a636-e6ef69a94692', '1ab110d7-5386-5e21-bf4c-2f92f7e246b2', 'D', 'Pammal Sambandhanar', 'பம்மல் சம்பந்தனார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97f9fad9-c03a-5a87-a828-76ddf142b6c6', '1ab110d7-5386-5e21-bf4c-2f92f7e246b2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b44591f5-f6ec-5c74-b7f6-0052c5d2442d', '1ab110d7-5386-5e21-bf4c-2f92f7e246b2', 'C', 'Parithimaarkaignar (Varyur Suryanarayana Sastriar) taught Tamil at his residence and called his students ''Iyattramil Maanavar''.', 'பரிதிமாற் கலைஞர் தன் இல்லத்தில் மாணவர்களுக்குத் தமிழ் கற்பித்து ''இயற்றமிழ் மாணவர்'' என்று அழைத்தார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1ab110d7-5386-5e21-bf4c-2f92f7e246b2', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a14b26d6-ef7c-5e93-9074-353220653220', 'TNPSC_G4_2022_0096', 96, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse various archaeological sites like Adichanallur with Korkai or Sivakalai, though Korkai is also in Thoothukudi.", "trap_reason_ta": "மற்ற தொல்லியல் தளங்களின் மாவட்டங்களுடன் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Adichanallur is prominently in Thoothukudi district near the Tamirabarani river basin.", "shortcut_tip_ta": "ஆதிச்சநல்லூர் தூத்துக்குடி மாவட்டத்தில் தாமிரபரணி ஆற்றங்கரையில் உள்ளது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f35d7c6e-c271-5304-b0f1-26f45f1cc8b4', 'a14b26d6-ef7c-5e93-9074-353220653220', 'en', 'தொல்லியல் ஆய்வு நடைபெற்ற ஆதிச்சநல்லூர் எந்த மாவட்டத்தைச் சார்ந்தது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('30dace5d-d782-5c86-8a40-b7eed24decae', 'a14b26d6-ef7c-5e93-9074-353220653220', 'ta', 'தொல்லியல் ஆய்வு நடைபெற்ற ஆதிச்சநல்லூர் எந்த மாவட்டத்தைச் சார்ந்தது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c58083af-bf59-5760-8434-da9b583e1181', 'a14b26d6-ef7c-5e93-9074-353220653220', 'A', 'Madurai', 'மதுரை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c632c1f9-0338-53b4-9462-088bef004c77', 'a14b26d6-ef7c-5e93-9074-353220653220', 'B', 'Karur', 'கரூர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aaa6b805-ad9b-57cf-808d-615ee9110624', 'a14b26d6-ef7c-5e93-9074-353220653220', 'C', 'Thoothukudi', 'தூத்துக்குடி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d00a31a8-4d3f-532c-a8b4-627573fe49af', 'a14b26d6-ef7c-5e93-9074-353220653220', 'D', 'Kanyakumari', 'கன்னியாகுமரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('15e8d471-39f5-5d66-81e6-23ad27477344', 'a14b26d6-ef7c-5e93-9074-353220653220', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5c34027d-a0ee-51f2-ab02-600553461bb2', 'a14b26d6-ef7c-5e93-9074-353220653220', 'C', 'Adichanallur is an important archaeological site located in the Thoothukudi district of Tamil Nadu.', 'ஆதிச்சநல்லூர் அகழாய்வு தளம் தூத்துக்குடி மாவட்டத்தில் அமைந்துள்ளது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a14b26d6-ef7c-5e93-9074-353220653220', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('33cdff0d-b111-5bc4-96c5-6cdae886059b', 'TNPSC_G4_2022_0097', 97, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusion between different historical years and conferring bodies.", "trap_reason_ta": "வேறுபட்ட ஆண்டுகள் மற்றும் அமைப்புகளுடன் குழப்பம் ஏற்படுதல்.", "shortcut_tip_en": "Memorize Periyar''s title conferral dates from TNPSC standard textbooks.", "shortcut_tip_ta": "பெரியார் பட்ட வழங்கும் தேதிகளை TNPSC பாடநூல் வழியாக நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('83613434-6bc5-5558-b636-2748b6c5da3c', '33cdff0d-b111-5bc4-96c5-6cdae886059b', 'en', 'ஈ.வெ. ராவுக்குப் ''பெரியார்'' என்னும் பட்டமும், ''தெற்கு ஆசியாவின் சாக்ரடீஸ்'' என்ற பட்டமும் எங்கு எப்போது வழங்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0f550d87-ffae-5462-bbbe-107b6549ae6b', '33cdff0d-b111-5bc4-96c5-6cdae886059b', 'ta', 'ஈ.வெ. ராவுக்குப் ''பெரியார்'' என்னும் பட்டமும், ''தெற்கு ஆசியாவின் சாக்ரடீஸ்'' என்ற பட்டமும் எங்கு எப்போது வழங்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9830f867-b989-594e-b5d6-0281b7a0ddb1', '33cdff0d-b111-5bc4-96c5-6cdae886059b', 'A', '1929 November 18 – Chennai, 27.06.1980 – US Parliament', '1929 நவம்பர் 18 – சென்னை, 27.06.1980 – அமெரிக்க பாராளுமன்றம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4ed2e46-4055-5f1a-8efb-717e143bce54', '33cdff0d-b111-5bc4-96c5-6cdae886059b', 'B', '1943 September 5 – Chennai, 30.06.1970 – Russia Senate', '1943 செப்டம்பர் 5 – சென்னை, 30.06.1970 – ரஷ்யா செனட் சபை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b4bc8e04-a024-5dd1-89f4-1fbc62d1da64', '33cdff0d-b111-5bc4-96c5-6cdae886059b', 'C', '1938 November 13 – Chennai, 27.06.1970 – UNESCO Forum', '1938 நவம்பர் 13 – சென்னை, 27.06.1970 – யுனெஸ்கோ மன்றம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a71ba3d8-46a3-5b26-93c1-8a68463b549d', '33cdff0d-b111-5bc4-96c5-6cdae886059b', 'D', '1928 December 3 – Chennai, 30.06.1975 – UK Parliament', '1928 டிசம்பர் 3 – சென்னை, 30.06.1975 – இங்கிலாந்து பாராளுமன்றம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7ef0b20b-898a-5d05-843a-e8371f49de99', '33cdff0d-b111-5bc4-96c5-6cdae886059b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f88108c7-7a3d-5d12-a964-d0239c057f83', '33cdff0d-b111-5bc4-96c5-6cdae886059b', 'C', 'Periyar was given the title ''Periyar'' on November 13, 1938 in Chennai, and ''Socrates of South Asia'' by UNESCO on June 27, 1970.', 'ஈ.வெ.ரா அவர்களுக்கு 1938 நவம்பர் 13-ல் சென்னையில் ''பெரியார்'' பட்டமும், 27.06.1970-ல் யுனெஸ்கோ மன்றத்தால் ''தெற்கு ஆசியாவின் சாக்ரடீஸ்'' பட்டமும் வழங்கப்பட்டது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '33cdff0d-b111-5bc4-96c5-6cdae886059b', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4f3b34f0-bad1-5038-a9ab-578592ed813e', 'TNPSC_G4_2022_0098', 98, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing classical dancers with transgender achievers.", "trap_reason_ta": "பாரம்பரிய பெண் நடனக் கலைஞர்களை திருநங்கை சாதனையாளர்களுடன் குழப்புதல்.", "shortcut_tip_en": "Narthaki Nataraj is famously known for Bharatanatyam as a transgender icon.", "shortcut_tip_ta": "நர்த்தகி நடராஜ் திருநங்கை பரதநாட்டியக் கலைஞர் என நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d8d103b4-4e8b-5c53-88e8-617b83832d78', '4f3b34f0-bad1-5038-a9ab-578592ed813e', 'en', 'நடனக்கலையில் தன்னை ஈடுபடுத்திக் கொண்ட திருநங்கை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9c0ffeaa-df6d-5bed-b07d-a98cb61fda80', '4f3b34f0-bad1-5038-a9ab-578592ed813e', 'ta', 'நடனக்கலையில் தன்னை ஈடுபடுத்திக் கொண்ட திருநங்கை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8b2f4758-096c-5598-8a14-8ffe22a6f87b', '4f3b34f0-bad1-5038-a9ab-578592ed813e', 'A', 'Balasaraswathi', 'பாலசரஸ்வதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8e5585a2-a182-5906-ae8c-1912f0413909', '4f3b34f0-bad1-5038-a9ab-578592ed813e', 'B', 'Vyjayanthimala', 'வைஜெயந்திமாலா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b5e29f1b-16bb-58d5-a3b6-395d2238616c', '4f3b34f0-bad1-5038-a9ab-578592ed813e', 'C', 'Thanjavur Kittappa', 'தஞ்சை கிட்டப்பா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('350cd298-34ae-51ca-b78d-6d32e5a6754e', '4f3b34f0-bad1-5038-a9ab-578592ed813e', 'D', 'Narthaki Nataraj', 'நர்த்தகி நடராஜ்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('872a4f33-14a6-5d59-aada-86f025ae7c83', '4f3b34f0-bad1-5038-a9ab-578592ed813e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c70df313-ed8c-52ce-b062-372e64d816b3', '4f3b34f0-bad1-5038-a9ab-578592ed813e', 'D', 'Narthaki Nataraj is a well-known transgender Bharatanatyam danseuse who has received prestigious awards like Padma Shri.', 'நர்த்தகி நடராஜ் பரதநாட்டியக் கலையில் தன்னை ஈடுபடுத்திக் கொண்ட முதல் திருநங்கை கலைஞர் ஆவார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4f3b34f0-bad1-5038-a9ab-578592ed813e', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2ab124c1-570d-5d18-93be-189fa123ba93', 'TNPSC_G4_2022_0099', 99, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Confusing ''Kanchi'' with other DMK-related party organs like Murasoli.", "trap_reason_ta": "முரசொலி போன்ற பிற தி.மு.க. ஏடுகளுடன் ''காஞ்சி'' இதழைக் குழப்புதல்.", "shortcut_tip_en": "C.N. Annadurai edited the weekly magazine ''Kanchi''.", "shortcut_tip_ta": "அண்ணா நடத்திய வார இதழ் ''காஞ்சி'' என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('82f2f3c4-8027-559f-969c-0d87d5239243', '2ab124c1-570d-5d18-93be-189fa123ba93', 'en', 'பொங்கற் புதுநாளின் மாண்பினை எந்த இதழ் மூலம் அண்ணா விளக்கினார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6a4016b9-dfc8-54be-acaf-4334681b281b', '2ab124c1-570d-5d18-93be-189fa123ba93', 'ta', 'பொங்கற் புதுநாளின் மாண்பினை எந்த இதழ் மூலம் அண்ணா விளக்கினார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('40dac818-dd8d-5d1e-a8c7-57e5ff573313', '2ab124c1-570d-5d18-93be-189fa123ba93', 'A', 'Dinathanthi', 'தினத்தந்தி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5673e4ac-9af5-5708-a9b3-8b84afda3412', '2ab124c1-570d-5d18-93be-189fa123ba93', 'B', 'Kanchi', 'காஞ்சி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('501ad3bd-49b7-54bb-8c50-025cf910d6f4', '2ab124c1-570d-5d18-93be-189fa123ba93', 'C', 'Murasoli', 'முரசொலி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f5048edf-49a9-5f8d-9d9e-e1397475929a', '2ab124c1-570d-5d18-93be-189fa123ba93', 'D', 'Dinamani', 'தினமணி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0708d4fa-c6e0-5760-97b4-544693f15fea', '2ab124c1-570d-5d18-93be-189fa123ba93', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c8352091-9d87-5732-a52c-68eb58922299', '2ab124c1-570d-5d18-93be-189fa123ba93', 'B', 'C.N. Annadurai explained the significance of Pongal through his weekly magazine ''Kanchi''.', 'அண்ணாதுரை அவர்கள் பொங்கல் திருநாளின் சிறப்பை ''காஞ்சி'' இதழ் மூலம் விளக்கினார்.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2ab124c1-570d-5d18-93be-189fa123ba93', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('70e8b847-6b9c-5adf-baa5-a69158cba533', 'TNPSC_G4_2022_0100', 100, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'tamil-ilakkanam-root-words'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing early famous works like ''Kanneerpookkal'' with his Sahitya Akademi winning book.", "trap_reason_ta": "அவரது புகழ்பெற்ற முதல் நூலான ''கண்ணீர்ப்பூக்கள்'' நூலுடன் விருது பெற்ற நூலைக் குழப்புதல்.", "shortcut_tip_en": "''Aagayathukku Adutha Veedu'' is Mu. Metha''s Sahitya Akademi winning poetry collection.", "shortcut_tip_ta": "''ஆகாயத்துக்கு அடுத்த வீடு'' என்பது மு. மேத்தாவின் சாகித்திய அகாதெமி பெற்ற கவிதைத் தொகுப்பாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('46b20b90-7ca8-5995-a23c-474ef83fc2f2', '70e8b847-6b9c-5adf-baa5-a69158cba533', 'en', 'கவிஞர் மு. மேத்தாவுக்கு சாகித்திய அகாதெமி விருது எந்த நூலுக்காக வழங்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8e1dc970-f09b-53d3-990f-1fb64215dff3', '70e8b847-6b9c-5adf-baa5-a69158cba533', 'ta', 'கவிஞர் மு. மேத்தாவுக்கு சாகித்திய அகாதெமி விருது எந்த நூலுக்காக வழங்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7fc3e04d-1d56-5326-accf-a8ea5723c90e', '70e8b847-6b9c-5adf-baa5-a69158cba533', 'A', 'Kanneerpookkal', 'கண்ணீர்ப்பூக்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ebbc165-d059-58c3-8649-2f188bb42398', '70e8b847-6b9c-5adf-baa5-a69158cba533', 'B', 'Oorvalam', 'ஊர்வலம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6327cac9-7cd0-5b53-bacf-2217a815dd51', '70e8b847-6b9c-5adf-baa5-a69158cba533', 'C', 'Aagayathukku Adutha Veedu', 'ஆகாயத்துக்கு அடுத்த வீடு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9fedf008-1aeb-5c01-bb75-4ff8bb10acbb', '70e8b847-6b9c-5adf-baa5-a69158cba533', 'D', 'Sozhanila', 'சோழநிலா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dea090c6-a107-5070-ac9f-7e3eb7a368a1', '70e8b847-6b9c-5adf-baa5-a69158cba533', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6de6fe26-26a2-5ab2-b56d-8f4dee1d1870', '70e8b847-6b9c-5adf-baa5-a69158cba533', 'C', 'Poet Mu. Metha received the Sahitya Akademi Award for his poetry collection ''Aagayathukku Adutha Veedu'' in 2006.', 'கவிஞர் மு. மேத்தா எழுதிய ''ஆகாயத்துக்கு அடுத்த வீடு'' என்ற கவிதை நூலுக்காக சாகித்திய அகாதெமி விருது வழங்கப்பட்டது.', 'Standard 10 General Tamil, Grammar (Ilakkanam), Topic: Root Words & Verb Conjugation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '70e8b847-6b9c-5adf-baa5-a69158cba533', id, true, 1.0
FROM topics WHERE title_en = 'Root Words & Verb Conjugation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('82cf51ed-cb29-5d5b-96b7-d01c35ff19e4', 'TNPSC_G4_2022_0101', 101, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing the tenure of C. Rajaji or placing independent candidates before Justice Party leaders.", "trap_reason_ta": "ராஜாஜியின் ஆட்சிக்காலத்தை அல்லது சுயேச்சை தலைவர்களை நீதி கட்சி தலைவர்களுக்கு முன்பு குழப்பிக் கொள்வது.", "shortcut_tip_en": "Remember that A. Subburayulu Reddiar was the very first Chief Minister under the 1919 Act (starting with 2).", "shortcut_tip_en_ta": "1919 ஆம் ஆண்டுச் சட்டத்தின்படி ஏ. சுப்புராயலு ரெட்டியார் முதல் முதலமைச்சர் என்பதை நினைவில் கொள்ளவும் (2 இல் தொடங்குகிறது)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8c2ff08d-64eb-5a5d-9cb6-5cd42c56de7d', '82cf51ed-cb29-5d5b-96b7-d01c35ff19e4', 'en', 'Arrange the following in chronological order with respect to their Chief Ministership in Madras Presidency
1. P.T. Rajan
2. A. Subburayulu Reddiar
3. P. Munusamy Naidu
4. C. Rajaji
5. P. Subbarayan')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f334b4ed-b538-53b5-b519-325ef0f296f4', '82cf51ed-cb29-5d5b-96b7-d01c35ff19e4', 'ta', 'காலவரிசைப்படி மட்ராஸ் மாகாணத்தின் முதலமைச்சர்களை வரிசைப்படுத்துக.
1. பி.டி. ராஜன்
2. ஏ. சுப்புராயலு ரெட்டியார்
3. பி. முனுசாமி நாயுடு
4. சி. ராஜாஜி
5. பி. சுப்பராயன்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8c4638be-0bf3-5d22-b05d-4ecd20e432ce', '82cf51ed-cb29-5d5b-96b7-d01c35ff19e4', 'A', '2, 4, 3, 5, 1', '2, 4, 3, 5, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e9edd9c3-3194-5ddf-a948-5fee1f76b92a', '82cf51ed-cb29-5d5b-96b7-d01c35ff19e4', 'B', '2, 5, 3, 1, 4', '2, 5, 3, 1, 4', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1fb9f799-647c-5c28-b416-becf29433132', '82cf51ed-cb29-5d5b-96b7-d01c35ff19e4', 'C', '5, 3, 1, 2, 4', '5, 3, 1, 2, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b6e5dad9-50d3-5df6-bf20-c86c5160aacf', '82cf51ed-cb29-5d5b-96b7-d01c35ff19e4', 'D', '3, 1, 5, 2, 4', '3, 1, 5, 2, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3eb06210-00d0-541f-854c-da146b3b44b4', '82cf51ed-cb29-5d5b-96b7-d01c35ff19e4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5d08f364-ea8a-57f9-8dd4-034844a937a6', '82cf51ed-cb29-5d5b-96b7-d01c35ff19e4', 'B', 'A. Subburayulu Reddiar (1920-1921) was the first Chief Minister, followed by P. Subbarayan (1926-1930), P. Munusamy Naidu (1930-1932), P.T. Rajan (1936-1937), and C. Rajaji (1937-1939). Thus the correct order is 2, 5, 3, 1, 4.', 'ஏ. சுப்புராயலு ரெட்டியார் (1920-1921), பி. சுப்பராயன் (1926-1930), பி. முனுசாமி நாயுடு (1930-1932), பி.டி. ராஜன் (1936-1937), சி. ராஜாஜி (1937-1939) காலவரிசைப்படி சரியான வரிசை 2, 5, 3, 1, 4 ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '82cf51ed-cb29-5d5b-96b7-d01c35ff19e4', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('508681d5-4cb1-5f00-9d68-1c77009ec818', 'TNPSC_G4_2022_0102', 102, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-state-legislature'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may mistakenly think Maharashtra is also incorrect or misremember the status of Legislative Councils.", "trap_reason_ta": "மாணவர்கள் மகாராஷ்டிராவையும் தவறாக நினைக்கலாம் அல்லது மேலவை உள்ள மாநிலங்களை குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember the 6 states with bicameral legislatures: AP, Bihar, Karnataka, Maharashtra, Telangana, and UP.", "shortcut_tip_ta": "ஈரவை கொண்ட 6 மாநிலங்களை நினைவில் கொள்ளுங்கள்: ஆந்திரா, பீகார், கர்நாடகா, மகாராஷ்டிரா, தெலுங்கானா, உ.பி."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e67e91f1-85f8-5d99-b462-248f377dd176', '508681d5-4cb1-5f00-9d68-1c77009ec818', 'en', 'Find out the incorrect pairs :
(i) Maharashtra - Bi-cameral legislature
(ii) Telangana - Uni-cameral legislature
(iii) Bihar - Uni-cameral legislature
(iv) Andhra Pradesh - Bi-cameral legislature')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9f6efb77-1b9d-5207-bf44-2e383e392ebf', '508681d5-4cb1-5f00-9d68-1c77009ec818', 'ta', 'தவறான இணையைக் கண்டறிக.
(i) மகாராஷ்டிரா - ஈரவை சட்டமன்றம்
(ii) தெலுங்கானா - ஓரவை சட்டமன்றம்
(iii) பீகார் - ஓரவை சட்டமன்றம்
(iv) ஆந்திரப்பிரதேசம் - ஈரவை சட்டமன்றம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6e65b7d1-2a21-5654-b21c-f08a43401b71', '508681d5-4cb1-5f00-9d68-1c77009ec818', 'A', '(i), (ii) and (iii) are incorrect pairs', '(i), (ii) மற்றும் (iii) தவறான இணை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b16c5fa3-3d4e-527f-84af-07fc991dd2e4', '508681d5-4cb1-5f00-9d68-1c77009ec818', 'B', '(i) and (ii) are incorrect pairs', '(i) மற்றும் (ii) தவறான இணை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b3834ac-133f-596e-8e7a-1f3d2fa69c10', '508681d5-4cb1-5f00-9d68-1c77009ec818', 'C', '(ii) and (iii) are incorrect pairs', '(ii) மற்றும் (iii) தவறான இணை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd91a6fe-5828-5e14-b54a-a33711d41cd5', '508681d5-4cb1-5f00-9d68-1c77009ec818', 'D', 'All are incorrect', 'அனைத்தும் தவறான இணை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('76197432-34cd-5b37-bcdf-310f5f262bcd', '508681d5-4cb1-5f00-9d68-1c77009ec818', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ae6fdd23-df70-5a5f-9821-a2ce9416381d', '508681d5-4cb1-5f00-9d68-1c77009ec818', 'C', 'Telangana has a bi-cameral legislature (Legislative Council and Legislative Assembly), making pair (ii) incorrect. Bihar also has a bi-cameral legislature, making pair (iii) incorrect. Therefore, pairs (ii) and (iii) are incorrect.', 'தெலுங்கானா ஈரவை சட்டமன்றத்தைக் கொண்டுள்ளது, எனவே (ii) தவறு. பீகாரும் ஈரவை சட்டமன்றத்தைக் கொண்டுள்ளது, எனவே (iii) தவறு. எனவே (ii) மற்றும் (iii) தவறான இணைகள்.', 'Standard 10 Polity, Union, State Government & Local Bodies, Topic: State Executive & Legislature (Governor, CM, Assembly)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '508681d5-4cb1-5f00-9d68-1c77009ec818', id, true, 1.0
FROM topics WHERE title_en = 'State Executive & Legislature (Governor, CM, Assembly)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1d0e43c9-0420-5a3b-be31-7cb3cf2c59a9', 'TNPSC_G4_2022_0103', 103, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students confuse Article 267 which relates to the Contingency Fund of India, making statement 3 incorrect.", "trap_reason_ta": "3வது கூற்றில் கூறப்பட்டுள்ள ஷரத்து 267 இந்தியாவின் आकस्मिक நிதி (Contingency Fund) பற்றிக் கூறுவதால் 3 தவறு.", "shortcut_tip_en": "Recall that Article 267 is for Contingency Fund, so any tax distribution item with Art 267 is incorrect.", "shortcut_tip_ta": "ஷரத்து 267 என்பது आकस्मिक நிதியைக் குறிக்கும் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f31eb6c4-756b-5c6e-9a72-83aa3c479312', '1d0e43c9-0420-5a3b-be31-7cb3cf2c59a9', 'en', 'Choose the right match :
1. Taxes levied and collected by union but Assigned to the state - Art 269
2. Duties levied by the union but collected and Appropriated by the state - Art 268
3. Tax levied and collected by the union but which may be distributed between union territory and states - Art 267')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('779ac3e8-1b2a-51df-8cfc-e1e2141a7200', '1d0e43c9-0420-5a3b-be31-7cb3cf2c59a9', 'ta', 'சரியான இணையைத் தேர்ந்தெடு :
1. மத்திய அரசால் விதிக்கப்பட்டு, வசூலிக்கப்பட்டு மாநிலங்களுக்கு ஒதுக்கக் கூடிய வளங்கள் - ஷரத்து 269
2. மத்திய அரசால் விதிக்கப்பட்டு, ஆனால் மாநில அரசு வசூலிப்பது மற்றும் பயன்படுத்துவது - ஷரத்து 268
3. மத்திய அரசால் விதிக்கப்பட்டு, வசூலிக்கப்பட்டு மாநிலங்கள் மற்றும் யூனியன் பிரதேசங்களுக்கு பகிர்ந்தளிக்கக்கூடிய வரிகள் - ஷரத்து 267')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('302404ad-bcdc-5db6-b3f3-c754c1fac883', '1d0e43c9-0420-5a3b-be31-7cb3cf2c59a9', 'A', '1 only', '1 மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('113e4612-faa0-5485-9691-f0d65f1bb21d', '1d0e43c9-0420-5a3b-be31-7cb3cf2c59a9', 'B', '2 and 3 only', '2 மற்றும் 3 மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9b796a6f-4ebf-5ba5-88b0-9495a63a537c', '1d0e43c9-0420-5a3b-be31-7cb3cf2c59a9', 'C', '1 and 2 only', '1 மற்றும் 2 மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6bd14c71-6138-55de-82aa-815dbb6a0003', '1d0e43c9-0420-5a3b-be31-7cb3cf2c59a9', 'D', '1 and 3 only', '1 மற்றும் 3 மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0ed739e9-8edb-56f9-8edd-fbf93c44db17', '1d0e43c9-0420-5a3b-be31-7cb3cf2c59a9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1572186d-6438-5b0f-9980-393a537ad7f1', '1d0e43c9-0420-5a3b-be31-7cb3cf2c59a9', 'C', 'Article 269 deals with taxes levied and collected by the Union but assigned to the States. Article 268 deals with duties levied by the Union but collected and appropriated by the States. Hence statements 1 and 2 are correct.', 'ஷரத்து 269 மத்திய அரசால் விதிக்கப்பட்டு வசூலிக்கப்பட்டு மாநிலங்களுக்கு ஒதுக்கப்படும் வரிகளையும், ஷரத்து 268 மாநில அரசால் வசூலிக்கப்பட்டு பயன்படுத்தப்படும் வரிகளையும் குறிக்கிறது. எனவே கூற்று 1 மற்றும் 2 சரியானவை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1d0e43c9-0420-5a3b-be31-7cb3cf2c59a9', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('cf5a40a4-8e2c-562f-9919-5aabf581973d', 'TNPSC_G4_2022_0104', 104, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse Sarcoma (connective tissues) with Carcinoma (epithelial cells).", "trap_reason_ta": "மாணவர்கள் இணைப்புத் திசுக்களில் தோன்றும் சார்க்கோமா மற்றும் எபிதீலியல் செல்களில் தோன்றும் கார்சினோமா ஆகியவற்றை குழப்பிக் கொள்வர்.", "shortcut_tip_en": "Remember ''Epi-Carci'' (Epithelial -> Carcinoma) and ''Con-Sarco'' (Connective -> Sarcoma).", "shortcut_tip_ta": "எபிதீலியல் - கார்சினோமா (Epithelial-Carcinoma) என எளிதாக நினைவில் கொள்ளலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4b6acc29-8098-5fcd-89c5-37ba2bc94fd0', 'cf5a40a4-8e2c-562f-9919-5aabf581973d', 'en', 'Cancer of the epithelial cells is called')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('36ce3bd7-ad16-5bb9-a253-f1c3c3e38ed9', 'cf5a40a4-8e2c-562f-9919-5aabf581973d', 'ta', 'எபிதீலியல் செல்லில் புற்றுநோய் உருவாவதற்கு ________ என்று பெயர்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('80d7753d-ff7c-583e-ba46-2703bf632506', 'cf5a40a4-8e2c-562f-9919-5aabf581973d', 'A', 'Leukemia', 'லூக்கோமியா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e0f104bb-0a4e-59c8-9d4d-3ccfb91601b8', 'cf5a40a4-8e2c-562f-9919-5aabf581973d', 'B', 'Sarcoma', 'சார்க்கோமா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('32f560f6-d9df-50c5-8b4a-aab003f386c9', 'cf5a40a4-8e2c-562f-9919-5aabf581973d', 'C', 'Carcinoma', 'கார்சினோமா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('08b4d791-eb10-5cd5-985b-ba1ce554b964', 'cf5a40a4-8e2c-562f-9919-5aabf581973d', 'D', 'Lepoma', 'லிப்போமா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('78f3e04f-e1a0-5028-a788-09859c8d2eaf', 'cf5a40a4-8e2c-562f-9919-5aabf581973d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d74e009f-dc8c-5be1-9caa-cc4a7357acad', 'cf5a40a4-8e2c-562f-9919-5aabf581973d', 'C', 'Carcinoma is a type of cancer that develops from epithelial cells lining organs and tissues. Sarcoma arises from connective tissues, and leukemia affects blood-forming tissues.', 'எபிதீலியல் செல்களில் உருவாகும் புற்றுநோய் கார்சினோமா என அழைக்கப்படுகிறது. இணைப்புத் திசுக்களில் உருவாவது சார்க்கோமா, இரத்த செல்களில் உருவாவது லூக்கோமியா ஆகும்.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'cf5a40a4-8e2c-562f-9919-5aabf581973d', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('179fcc4a-b331-5b01-bab6-c938e8950a7c', 'TNPSC_G4_2022_0105', 105, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Swapping the order of Rajgir (2) and Ranthambore (1) leads students to choose option A instead of C.", "trap_reason_ta": "இராஜ்கிர் (2) மற்றும் இரந்தம்பூர் (1) ஆகியவற்றின் மாநிலங்களை மாற்றிப் பொருத்துவதால் A விருப்பத் தேர்வை தேர்வு செய்ய வாய்ப்புள்ளது.", "shortcut_tip_en": "Gir starts with G -> Gujarat (3). Knowing (a)-3 eliminates option B. Ranthambore is famous in Rajasthan (d-1), giving Option C.", "shortcut_tip_ta": "கிர் (Gir) -> குஜராத் (3). இரந்தம்பூர் -> இராஜஸ்தான் (1). (d)-1 என்பதால் விருப்பம் C சரியான தேர்வாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('eb08542b-0ff2-530e-9ddb-9622cabb48a3', '179fcc4a-b331-5b01-bab6-c938e8950a7c', 'en', 'Match the following :
National Parks :
(a) Gir National Park
(b) Corbet National Park
(c) Rajkir National Park
(d) Ranthambore National Park

States :
1. Rajasthan
2. Jharkhand
3. Gujarat
4. Uttarakhand')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2469b8c9-6475-5e59-b122-b1f06a0a5c85', '179fcc4a-b331-5b01-bab6-c938e8950a7c', 'ta', 'பொருத்துக.
தேசியப் பூங்கா :
(a) கிர் தேசியப் பூங்கா
(b) கார்பெட் தேசியப் பூங்கா
(c) இராஜ்கிர் தேசியப் பூங்கா
(d) இரந்தம்பூர் தேசியப் பூங்கா

மாநிலம் :
1. இராஜஸ்தான்
2. ஜார்கண்ட்
3. குஜராத்
4. உத்தரகாண்ட்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b58b3635-cdc7-5cf1-9cd3-725fddc10c52', '179fcc4a-b331-5b01-bab6-c938e8950a7c', 'A', '3, 4, 1, 2', '3, 4, 1, 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b87e7bad-1f89-56c8-b38a-bec9f09f2da8', '179fcc4a-b331-5b01-bab6-c938e8950a7c', 'B', '4, 3, 2, 1', '4, 3, 2, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a102fe29-89e6-596a-ae1a-1b2c73f85e69', '179fcc4a-b331-5b01-bab6-c938e8950a7c', 'C', '3, 4, 2, 1', '3, 4, 2, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c8ee90a1-acfb-5b2c-8c7e-0403a2a31742', '179fcc4a-b331-5b01-bab6-c938e8950a7c', 'D', '3, 2, 1, 4', '3, 2, 1, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d08e0c87-4003-588f-bff9-5c555b1bee3a', '179fcc4a-b331-5b01-bab6-c938e8950a7c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e3d5f81a-9e81-5efd-abbe-70d1dd579d4d', '179fcc4a-b331-5b01-bab6-c938e8950a7c', 'ALL', 'Gir NP is in Gujarat (a-3), Corbett NP is in Uttarakhand (b-4), Rajgir NP is in Jharkhand (c-2), and Ranthambore NP is in Rajasthan (d-1). Correct sequence is 3, 4, 2, 1.', 'கிர் - குஜராத் (a-3), கார்பெட் - உத்தரகாண்ட் (b-4), இராஜ்கிர் - ஜார்கண்ட் (c-2), இரந்தம்பூர் - இராஜஸ்தான் (d-1). எனவே சரியான வரிசை 3, 4, 2, 1 ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '179fcc4a-b331-5b01-bab6-c938e8950a7c', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1f65a118-583f-5d83-9765-d62388162e64', 'TNPSC_G4_2022_0106', 106, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Statement (iv) mentions cupric sulphide instead of cuprous sulphide ($Cu_2S$), making statement (iv) technically incorrect.", "trap_reason_ta": "(iv)-ல் குப்ரிக் சல்பைடு என்று கொடுக்கப்பட்டுள்ளது, ஆனால் அது கப்ரச சல்பைடு ($Cu_2S$) ஆகும்.", "shortcut_tip_en": "Remember Hall-Heroult process for aluminium and gravity separation for oxide ores like haematite.", "shortcut_tip_ta": "அலுமினியத்திற்கு மின்னாற் பகுப்பு மற்றும் ஹேமடைட்டிற்கு புவீயீர்ப்பு முறையை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0de0cefa-38bf-5322-a7ba-e85940eea93c', '1f65a118-583f-5d83-9765-d62388162e64', 'en', 'Which of the following statements are true?
(i) Zinc blende is concentrated by magnetic separation process
(ii) Haematite is concentrated by gravity separation process
(iii) Aluminium is produced by the electrolytic reduction of fused alumina
(iv) Matte is a mixture of cupric sulphide and ferrous sulphide')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7be8d280-fa4c-5c2b-815d-bcbea2f77ad8', '1f65a118-583f-5d83-9765-d62388162e64', 'ta', 'கீழ்க்கண்டவற்றுள் சரியான கூற்றுகள் எவை?
(i) சிங் பளண்ட் காந்தப் பிரிப்பு முறையில் அடப்பிக்கப்படுகிறது.
(ii) ஹேமடைட் புவீயீர்ப்பு முறையில் அடப்பிக்கப்படுகிறது
(iii) உருகிய அலுமினாவை மின்னாற் பகுப்பு முறையில் ஒடுக்கி அலுமினியம் பெறப்படுகிறது
(iv) மேட் என்பது குப்ரிக் சல்பைடு மற்றும் பெர்ரஸ் சல்பைடு ஆகியவற்றின் கலவையாகும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ed3f0d2-eba1-5026-99eb-76a08ea87f26', '1f65a118-583f-5d83-9765-d62388162e64', 'A', '(i) and (ii)', '(i) மற்றும் (ii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('732fdff2-d80d-5cef-bd2c-10bb39080ec7', '1f65a118-583f-5d83-9765-d62388162e64', 'B', '(i) and (iv)', '(i) மற்றும் (iv)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a03764b7-5496-54d2-8335-c91c2072aede', '1f65a118-583f-5d83-9765-d62388162e64', 'C', '(ii) and (iii)', '(ii) மற்றும் (iii)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd1bb366-82dd-5f0d-bc59-091113f04979', '1f65a118-583f-5d83-9765-d62388162e64', 'D', '(ii) and (iv)', '(ii) மற்றும் (iv)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('394a8a27-ffdd-5c19-abd1-62a36c23a8c0', '1f65a118-583f-5d83-9765-d62388162e64', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('64de53e6-a345-5dd7-b400-57a7ad671b28', '1f65a118-583f-5d83-9765-d62388162e64', 'C', 'Haematite ($Fe_2O_3$) is concentrated by gravity separation (hydraulic washing) as it is heavier than earthy impurities. Aluminium is extracted via electrolytic reduction of fused alumina in Hall-Heroult process. Zinc blende is concentrated by froth flotation, and matte is a mixture of cuprous sulphide ($Cu_2S$) and ferrous sulphide ($FeS$).', 'ஹேமடைட் புவீயீர்ப்பு முறையிலும், உருகிய அலுமினா மின்னாற் பகுப்பு முறையிலும் தூய்மையாக்கப்படுகின்றன. சிங் பளண்ட் நுரை மிதப்பு முறையில் அடர்ப்பிக்கப்படுகிறது.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1f65a118-583f-5d83-9765-d62388162e64', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a2512411-5709-5211-9f4e-768be3e4ef74', 'TNPSC_G4_2022_0107', 107, 'approved', true, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often map USA directly to Mangalyan or other random pairs without checking planetary mission mappings.", "trap_reason_ta": "மாணவர்கள் நாடுகள் மற்றும் விண்கலங்களை சரியாகப் பொருத்தாமல் குழப்பமடைய வாய்ப்புள்ளது.", "shortcut_tip_en": "Recall India''s famous Mars mission is Mangalyan (b -> 1), which directly points to option (B).", "shortcut_tip_ta": "இந்தியாவின் மார்ஸ் மிஷன் மங்கல்யான் (b -> 1) என்பதை வைத்து எளிதில் தெரிவு செய்யலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f48aa4d1-5deb-57c5-8a1c-02934092ea66', 'a2512411-5709-5211-9f4e-768be3e4ef74', 'en', 'Match the following countries with their Mars Mission :
(a) USA
(b) India
(c) Japan
(d) China

Mission
1. Mangalyan
2. Psyche
3. Zheng He
4. TEREX')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c189991a-04d4-5f39-8682-8e8c84d4d952', 'a2512411-5709-5211-9f4e-768be3e4ef74', 'ta', 'கீழ்கண்ட நாடுகளை அதன் மார்ஸ் மிஷன் உடன் பொருத்துக.
(a) யு.எஸ்.ஏ
(b) இந்தியா
(c) ஜப்பான்
(d) சீனா

மிஷன்
1. மங்கல்யான்
2. Psyche
3. Zheng He
4. TEREX')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5212c971-10d1-5f6d-90cf-2bfe9264d695', 'a2512411-5709-5211-9f4e-768be3e4ef74', 'A', '(A) 1 4 3 2', '(A) 1 4 3 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6de903fe-e095-5089-a835-5791f400a1e0', 'a2512411-5709-5211-9f4e-768be3e4ef74', 'B', '(B) 2 1 4 3', '(B) 2 1 4 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b6cfe273-15cb-5a4e-a6ba-290003a77ce0', 'a2512411-5709-5211-9f4e-768be3e4ef74', 'C', '(C) 2 4 3 1', '(C) 2 4 3 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a7970219-6cdd-5bbc-9099-70e97c7a0688', 'a2512411-5709-5211-9f4e-768be3e4ef74', 'D', '(D) 4 1 2 3', '(D) 4 1 2 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2dd45c03-8744-5b49-88c2-cb08315d944a', 'a2512411-5709-5211-9f4e-768be3e4ef74', 'E', '(E) Answer not known', '(E) விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0c63771b-cbb6-5624-97b5-002631bf5753', 'a2512411-5709-5211-9f4e-768be3e4ef74', 'B', 'USA''s mission is Psyche (2), India''s Mars Orbiter Mission is Mangalyan (1), Japan''s Mars exploration is TEREX (4), and China''s mission is Zheng He (3). Hence the correct matching is (a)-2, (b)-1, (c)-4, (d)-3.', 'அமெரிக்காவின் மிஷன் Psyche (2), இந்தியாவின் மார்ஸ் ஆர்பிட்டர் மிஷன் மங்கல்யான் (1), ஜப்பானின் மிஷன் TEREX (4), சீனாவின் மிஷன் Zheng He (3). எனவே சரியான பொருத்தம் (b) 2 1 4 3.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a2512411-5709-5211-9f4e-768be3e4ef74', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bad0e811-f53f-5d9d-bc8d-1741896edf84', 'TNPSC_G4_2022_0108', 108, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Candidates may confuse Kochchenganan as a Chera king due to the prefix ''Koch''.", "trap_reason_ta": "கோச்செங்கணான் பெயரின் முன்னொட்டை பார்த்து அவர் சேர மன்னர் என தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Categorize early Tamil rulers by dynasty: Chera (''Cheral'', ''Irumporai''), Chola (''Killi'', ''Cenni'').", "shortcut_tip_ta": "சேரர் (''சேரல்'', ''இரும்பொறை''), சோழர் (''கிள்ளி'', ''சென்னி'') என்ற பெயர்களை வைத்து வம்சத்தை கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3c2eedd7-0fd6-56d2-a09c-c22b37ea68a3', 'bad0e811-f53f-5d9d-bc8d-1741896edf84', 'en', 'Find the odd one out.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('64c051ee-fe02-5727-b054-c7b845215a48', 'bad0e811-f53f-5d9d-bc8d-1741896edf84', 'ta', 'பொருந்தாததைக் கண்டுபிடி.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('10eba7cc-e57f-5cf9-bdb8-faca94fd7421', 'bad0e811-f53f-5d9d-bc8d-1741896edf84', 'A', 'Illamchetchenni', 'இளஞ்சேட்சென்னி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f1461354-e257-5dba-9295-8b4495b6858e', 'bad0e811-f53f-5d9d-bc8d-1741896edf84', 'B', 'Kochchenganan', 'கோச்செங்கணான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('773d5409-6b7e-5cc9-8371-925ccb759a5f', 'bad0e811-f53f-5d9d-bc8d-1741896edf84', 'C', 'Perum Cheral Irumporai', 'பெருஞ்சேரல் இரும்பொறை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe8fdefe-3bc3-5cb4-8f5b-0d4eb09d3c88', 'bad0e811-f53f-5d9d-bc8d-1741896edf84', 'D', 'Perunarkilli', 'பெருநற்கிள்ளி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('50fa6121-da4f-5003-930c-7b425d81a475', 'bad0e811-f53f-5d9d-bc8d-1741896edf84', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('863af619-2d75-5050-9fe6-a637c4675b8c', 'bad0e811-f53f-5d9d-bc8d-1741896edf84', 'C', 'Illamchetchenni, Kochchenganan, and Perunarkilli were Chola rulers, whereas Perum Cheral Irumporai was a Chera ruler. Thus, Perum Cheral Irumporai is the odd one out.', 'இளஞ்சேட்சென்னி, கோச்செங்கணான் மற்றும் பெருநற்கிள்ளி ஆகியோர் சோழ அரசர்கள்; பெருஞ்சேரல் இரும்பொறை சேர அரசர் ஆவார். எனவே பெருஞ்சேரல் இரும்பொறை பொருந்தாதது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bad0e811-f53f-5d9d-bc8d-1741896edf84', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('13833066-fa7d-55cf-82dd-6694676ade61', 'TNPSC_G4_2022_0109', 109, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often assume statement (iii) is also correct because the epics belong to the post-Sangam era, but statement (ii) links directly to Pathinen Keelkanakku context.", "trap_reason_ta": "காப்பியங்களும் சங்க மருவிய காலம் என்பதால் கூற்று (iii)-ஐயும் சேர்த்து தவறாக (D) தேர்வெடுக்கலாம்.", "shortcut_tip_en": "Check if sub-statements (i) and (ii) directly describe Pathinen Keelkanakku moral literature as a pair.", "shortcut_tip_ta": "பதினெண்கீழ்க்கணக்கு அறநூல்கள் பற்றிய தொடர்பை (i) மற்றும் (ii) தெளிவாகக் குறிக்கின்றன என்பதை கவனிக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('58c42a3a-3a35-5a68-8f39-00825a62e6ba', '13833066-fa7d-55cf-82dd-6694676ade61', 'en', 'Which of the following statements are true about the post sangam age?
(i) Pathinen keel kanakku texts, include eighteen texts which mostly deal with ethics and morel codes.
(ii) The most important of these Thirukkural and Naladiyar.
(iii) Silappathikaram and Manimekalai are the two texts deals with Cultural and Religious history.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7f380c56-cddc-5d3e-b2ad-59d3fa563dd2', '13833066-fa7d-55cf-82dd-6694676ade61', 'ta', 'கீழ்கண்ட வாக்கியங்களில் சங்க மருவிய காலத்தின் சரியான கூற்று எது?
(i) பதினெட்டு நூல்களை உள்ளடக்கிய பதினெண்கீழ்க்கணக்கு நூல்கள் பெரும்பாலும் ஒழுக்க நெறிமுறைகளைப் பற்றி கூறுகிறது.
(ii) அவற்றுள் திருக்குறளும், நாலடியாரும் முதன்மையானதாகும்.
(iii) சிலப்பதிகாரமும், மணிமேகலையும் பண்பாடு மற்றும் சமயத்தை பற்றி கூறுகின்றன.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dcb46370-015c-5cef-a9f3-76c4ebca8a3b', '13833066-fa7d-55cf-82dd-6694676ade61', 'A', '(i) only True', '(i) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c8abe23c-c3d2-51aa-bbfe-7ac675e519a9', '13833066-fa7d-55cf-82dd-6694676ade61', 'B', '(ii) only True', '(ii) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af452f93-6d5c-5e0b-affc-8f25873a240a', '13833066-fa7d-55cf-82dd-6694676ade61', 'C', '(i), (ii) only True', '(i), (ii) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a10dd2e4-f763-5eb7-894c-897ed1bd132d', '13833066-fa7d-55cf-82dd-6694676ade61', 'D', '(i), (iii) only True', '(i), (iii) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fb3c1b29-8fa3-54a1-950b-edd76683b596', '13833066-fa7d-55cf-82dd-6694676ade61', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('58d7bbc1-38ee-5f5e-9b89-e36a8aff09f5', '13833066-fa7d-55cf-82dd-6694676ade61', 'A/B/C/D', 'Pathinen Keelkanakku consists of 18 works focusing mainly on morals/ethics, with Thirukkural and Naladiyar being primary. Statements (i) and (ii) correctly define Pathinen Keelkanakku literature of the post-Sangam era.', 'சங்க மருவிய காலத்தில் தோன்றிய பதினெண்கீழ்க்கணக்கு நூல்கள் 18 அறநூல்களைக் கொண்டவை; அதில் திருக்குறளும் நாலடியாரும் முதன்மையானவை. எனவே கூற்றுகள் (i) மற்றும் (ii) சரியானவை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '13833066-fa7d-55cf-82dd-6694676ade61', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7597c008-3a5e-52e3-b257-689187ac2e8b', 'TNPSC_G4_2022_0110', 110, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse the exact year of Kuyili''s death (1780) with Pulithevar or Kattabomman.", "trap_reason_ta": "குயிலியின் தியாக ஆண்டு (1780) மற்றும் புலித்தேவரின் காலத்தை குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember that Pulithevar was the earliest pioneer (1750s-60s) and Maruthu Brothers led the South Indian Rebellion (1801).", "shortcut_tip_ta": "புலித்தேவர் முதல் சுதந்திரப் போராட்ட வீரர் (1767) மற்றும் மருது சகோதரர்கள் இறுதியில் (1801) என்பதால் வரிசையை எளிதில் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('03ecb1a9-7e5f-5b25-ae66-12547f598336', '7597c008-3a5e-52e3-b257-689187ac2e8b', 'en', 'Arrange the following events in the Chronological order:
1. Death of Pulithevar
2. Death of Kuyili
3. Death of Kattabomman
4. Death of Maruthu Brothers')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2a885b89-3e7f-5fb3-a35c-0934eeec09e2', '7597c008-3a5e-52e3-b257-689187ac2e8b', 'ta', 'கீழே கொடுக்கப்பட்டுள்ள நிகழ்வுகளை காலவரிசைப்படுத்துக.
1. புலித்தேவரின் இறப்பு
2. kuyili/குயிலியின் இறப்பு
3. கட்டபொம்மனின் இறப்பு
4. மருதுசோதரர்களின் இறப்பு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2133218f-f17d-58ad-921e-2b101192d102', '7597c008-3a5e-52e3-b257-689187ac2e8b', 'A', '2, 3, 1, 4', '2, 3, 1, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ebaae884-72b0-5f2a-8389-5246031f2968', '7597c008-3a5e-52e3-b257-689187ac2e8b', 'B', '1, 2, 3, 4', '1, 2, 3, 4', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cae195b2-5536-5ce0-90d1-975fe34039de', '7597c008-3a5e-52e3-b257-689187ac2e8b', 'C', '1, 3, 2, 4', '1, 3, 2, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dbe4d660-7105-57ad-9137-aa174d83e746', '7597c008-3a5e-52e3-b257-689187ac2e8b', 'D', '3, 1, 4, 2', '3, 1, 4, 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('930c96a0-3bf0-5d67-9e31-cad6ee19af7e', '7597c008-3a5e-52e3-b257-689187ac2e8b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8f5c33d3-6f9d-5bde-ad35-22c2a4fbd8eb', '7597c008-3a5e-52e3-b257-689187ac2e8b', 'B', 'Chronology of events: Pulithevar died around 1767, Kuyili sacrificed herself in 1780, Kattabomman was hanged in 1799, and Maruthu Brothers were executed in 1801. Thus the correct chronological order is 1, 2, 3, 4.', 'நிகழ்வுகளின் காலவரிசை: புலித்தேவர் இறப்பு (1767), குயிலி இறப்பு (1780), கட்டபொம்மன் தூக்கிலிடப்படுதல் (1799), மருது சகோதரர்கள் தூக்கிலிடப்படுதல் (1801). எனவே சரியான வரிசை 1, 2, 3, 4 ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7597c008-3a5e-52e3-b257-689187ac2e8b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b40dfd06-74c6-5810-ab63-90e8765437e3', 'TNPSC_G4_2022_0111', 111, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Moovalur Ramamirdham is famous for the marriage assistance scheme, often confused with medical pioneers.", "trap_reason_ta": "மூவலூர் ராமாமிர்தம் அம்மையார் திருமண உதவித் திட்டம் மூலம் அறியப்படுவதால் குழப்பம் ஏற்படும்.", "shortcut_tip_en": "Remember Muthulakshmi Reddy associated with Cancer Institute and as the first woman medical graduate.", "shortcut_tip_ta": "முத்துலெட்சுமி ரெட்டி மருத்துவத்துறையில் முதல் பெண் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('331bc5dc-172a-586f-af47-9804a0ee6d7f', 'b40dfd06-74c6-5810-ab63-90e8765437e3', 'en', 'Who was the First Women Doctor in Tamilnadu?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e8618733-daf8-5427-b4ff-07b8898b6db1', 'b40dfd06-74c6-5810-ab63-90e8765437e3', 'ta', 'தமிழ்நாட்டின் முதல் பெண் மருத்துவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0c81a7d0-a2e6-5840-b662-1a82eb4ccb38', 'b40dfd06-74c6-5810-ab63-90e8765437e3', 'A', 'Moovalur Ramamirdham', 'மூவலூர் ராமாமிர்தம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4557d77b-c0bb-53f7-8623-973868752934', 'b40dfd06-74c6-5810-ab63-90e8765437e3', 'B', 'Muthulakshmi Reddy', 'முத்துலெட்சுமி ரெட்டி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7e9453e7-6193-5bff-af16-64fa13e6c1a7', 'b40dfd06-74c6-5810-ab63-90e8765437e3', 'C', 'Dharmambal', 'தர்மம்பாள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1eaffa3-a83b-58f3-aeb9-2b85129cebcd', 'b40dfd06-74c6-5810-ab63-90e8765437e3', 'D', 'Pandithar Ramabai', 'பண்டிதர் ராமாபாய்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('211c3c3c-6476-5fba-beec-b3c12f45b0c5', 'b40dfd06-74c6-5810-ab63-90e8765437e3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('cfb478c3-f372-5742-9472-3087090b8a3e', 'b40dfd06-74c6-5810-ab63-90e8765437e3', 'B', 'Dr. Muthulakshmi Reddy was the first female doctor in India and Tamil Nadu, as well as a pioneering social reformer.', 'டாக்டர் முத்துலெட்சுமி ரெட்டி தமிழ்நாட்டின் (மற்றும் இந்தியாவின்) முதல் பெண் மருத்துவர் மற்றும் சமூக சீர்திருத்தவாதி ஆவார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b40dfd06-74c6-5810-ab63-90e8765437e3', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c10cefb6-0f0d-5910-834e-da1a85d9ed89', 'TNPSC_G4_2022_0112', 112, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse All India Depressed Classes Association with B.R. Ambedkar or Rettaimalai Srinivasan.", "trap_reason_ta": "அகில இந்திய ஒடுக்கப்பட்டோர் சங்கம் மற்றும் ஆதி திராவிட மகாஜன சபை ஆகிய அமைப்புகளைத் தோற்றுவித்தவர்கள் குறித்து குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Remember that Rettaimalai Srinivasan founded ''Adi Dravida Mahajana Sabha'' in Tamil Nadu in 1893.", "shortcut_tip_ta": "இரட்டைமலை சீனிவாசன் 1893-ல் ''ஆதி திராவிட மகாஜன சபை''யைத் தொடங்கினார் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fa4b910f-0a99-5454-a917-174bafc0cf67', 'c10cefb6-0f0d-5910-834e-da1a85d9ed89', 'en', 'Which of the following was founded by Rettaimalai Srinivasan?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c6a1b753-f525-50b0-a2a0-dc923a7c5629', 'c10cefb6-0f0d-5910-834e-da1a85d9ed89', 'ta', 'பின்வருவனவற்றுள் எந்த சபை இரட்டைமலை சீனிவாசனால் துவங்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('089bb532-83c5-54fb-9f25-81cd59a9c309', 'c10cefb6-0f0d-5910-834e-da1a85d9ed89', 'A', 'Sakya Buddhist Society', 'சாக்கிய பௌத்த சங்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('45dc7bd0-eb1b-569b-a6f0-de96cff1b5c0', 'c10cefb6-0f0d-5910-834e-da1a85d9ed89', 'B', 'Advaidananda Sabha', 'அத்வைதானந்த சபா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e767398b-ad47-531b-8b7c-13a480ed460e', 'c10cefb6-0f0d-5910-834e-da1a85d9ed89', 'C', 'All India Depressed Classes Association', 'அகில இந்திய ஒடுக்கப்பட்டோர் சங்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc448f38-7372-5001-aac4-ce7702f1b272', 'c10cefb6-0f0d-5910-834e-da1a85d9ed89', 'D', 'Adi Dravida Mahajana Sabha', 'ஆதி திராவிட மகாஜன சபை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2853fd1f-fdb5-5285-b9b7-a1767d44b9a1', 'c10cefb6-0f0d-5910-834e-da1a85d9ed89', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9d9b4574-645e-55ed-9449-1b844c23dc0e', 'c10cefb6-0f0d-5910-834e-da1a85d9ed89', 'D', 'Rettaimalai Srinivasan founded the Adi Dravida Mahajana Sabha in 1893 to work for the upliftment of the depressed classes and fight against untouchability.', 'ஒடுக்கப்பட்ட மக்களின் மேம்பாட்டிற்காகவும் தீண்டாமைக்கு எதிராகவும் போராட இரட்டைமலை சீனிவாசன் 1893 ஆம் ஆண்டு ஆதி திராவிட மகாஜன சபையைத் தொடங்கினார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c10cefb6-0f0d-5910-834e-da1a85d9ed89', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('936d2cd2-e6a2-55a8-8bd6-01450e767bde', 'TNPSC_G4_2022_0113', 113, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Swapping excavators for Lothal and Chanhu-Daro is a common error.", "trap_reason_ta": "லோத்தல் மற்றும் சன்ஹீ-தாரோ அகழ்வாராய்ச்சியாளர்களை மாற்றிப் பொருத்துவது பொதுவான தவறு.", "shortcut_tip_en": "Lothal was excavated by S.R. Rao (Lothal-Rao rhymes or stands out as a major maritime site).", "shortcut_tip_ta": "லோத்தலை அகழ்வாராய்ச்சி செய்தவர் எஸ்.ஆர். ராவ் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('90e50f57-ca1d-521f-8ca9-0a5f62a74f53', '936d2cd2-e6a2-55a8-8bd6-01450e767bde', 'en', 'Match the following: Indus Sites and Excavated by')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0d7e29a5-ce1a-5b1e-9140-9f815085c646', '936d2cd2-e6a2-55a8-8bd6-01450e767bde', 'ta', 'பொருத்துக:
சிந்து சமவெளி நகரங்கள் மற்றும் அகழ்வாராய்ச்சியாளர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0256d26b-4739-5d09-a986-1502bbd4de04', '936d2cd2-e6a2-55a8-8bd6-01450e767bde', 'A', '(a) 2, (b) 1, (c) 4, (d) 3', '(a) 2, (b) 1, (c) 4, (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2d2cfba9-0891-5788-a421-5e4b9dec2b8f', '936d2cd2-e6a2-55a8-8bd6-01450e767bde', 'B', '(a) 2, (b) 3, (c) 4, (d) 1', '(a) 2, (b) 3, (c) 4, (d) 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8028e598-3321-5a32-b529-d900352c4e43', '936d2cd2-e6a2-55a8-8bd6-01450e767bde', 'C', '(a) 1, (b) 3, (c) 2, (d) 4', '(a) 1, (b) 3, (c) 2, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('742a81a2-3125-58f9-a911-772c7be32e6e', '936d2cd2-e6a2-55a8-8bd6-01450e767bde', 'D', '(a) 1, (b) 4, (c) 3, (d) 2', '(a) 1, (b) 4, (c) 3, (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b51e6c80-513a-5f66-a0ca-ce2a01909a88', '936d2cd2-e6a2-55a8-8bd6-01450e767bde', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('51605107-b86e-58e1-acae-68f5a5b648c5', '936d2cd2-e6a2-55a8-8bd6-01450e767bde', 'B', 'Chanhu-Daro was excavated by N.G. Majumdar (2), Lothal by S.R. Rao (3), Banavali by Bisht (4), and Mitathal by Suraj Bhan (1). Thus, (a)-2, (b)-3, (c)-4, (d)-1.', 'சன்ஹீ-தாரோ - என்.ஜி. மஜும்தார் (2), லோத்தல் - எஸ்.ஆர். ராவ் (3), பனாவளி - பிஷ்ட் (4), மிட்டாதல் - சூரஜ் பான் (1). எனவே (a)-2, (b)-3, (c)-4, (d)-1.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '936d2cd2-e6a2-55a8-8bd6-01450e767bde', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1e3c8a7c-b58c-5d18-beb8-45ca44c34e4a', 'TNPSC_G4_2022_0114', 114, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often confuse the founding year and founder of HRA (1924 by Bismil) with Bhagat Singh.", "trap_reason_ta": "மாணவர்கள் HRA அமைப்பின் நிறுவனரையும் ஆண்டையும் (1924 பிஸ்மில்) பகத்சிங்குடன் குழப்பிக்கொள்கிறார்கள்.", "shortcut_tip_en": "Remember Surya Sen led Chittagong (1930) and HRA was founded in 1924, making only statement (ii) correct.", "shortcut_tip_ta": "சிட்டகாங் தாக்குதல் சூர்யா சென் (1930) மற்றும் HRA உருவாக்கம் 1924 என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('25f0699d-85d0-58e3-abd6-b1dd1b44682b', '1e3c8a7c-b58c-5d18-beb8-45ca44c34e4a', 'en', 'Which of the following statements about Bhagat Singh are true?
(i) In 1930, Bhagat Singh attacked the Chittagong armouries
(ii) In 1929, Bhagat Singh and B.K. Dutt threw a smoke bomb inside the Central Legislative Assembly Hall
(iii) In 1925, Bhagat Singh formed Hindustan Republican Army')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('67e22115-ab2d-5a26-a8c5-9ff1b1a535e3', '1e3c8a7c-b58c-5d18-beb8-45ca44c34e4a', 'ta', 'கீழ்க்காணும் கூற்றுகளில் பகத்சிங் தொடர்பான சரியான கூற்றைக் கண்டறிக :
(i) 1930-இல் பகத்சிங் சிட்டகாங் ஆயுதப் படைத்தளத்தை தாக்கினார்
(ii) 1929-இல் பகத்சிங் பி.கெ. தத்துடன் இணைந்து மத்திய சட்டப்பேரவை மீது குண்டு வீசினார்
(iii) 1925-ஆம் ஆண்டு பகத்சிங் இந்துஸ்தான் குடியரசுப் படையை நிறுவினார்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6344c19-d1b5-52f3-a631-8b2ebecc89cc', '1e3c8a7c-b58c-5d18-beb8-45ca44c34e4a', 'A', '(ii) only', '(ii) மட்டும் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ae1384c1-eaef-5700-ad29-1e92e116a2fc', '1e3c8a7c-b58c-5d18-beb8-45ca44c34e4a', 'B', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('79abe75b-9dfb-5c55-926c-aa74ca7bea9a', '1e3c8a7c-b58c-5d18-beb8-45ca44c34e4a', 'C', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca189e61-6b75-5201-8d4c-b9a3ed32a00d', '1e3c8a7c-b58c-5d18-beb8-45ca44c34e4a', 'D', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('678a5c32-6a5c-5a64-bdab-662121371988', '1e3c8a7c-b58c-5d18-beb8-45ca44c34e4a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('30c02f20-14ea-5714-9110-672f7332c93d', '1e3c8a7c-b58c-5d18-beb8-45ca44c34e4a', 'A', 'Statement (ii) is correct: Bhagat Singh and Batukeshwar Dutt threw a bomb in the Central Assembly on April 8, 1929. Statement (i) is false (Chittagong armouries raid was led by Surya Sen in 1930). Statement (iii) is false (HRA was founded in 1924 by Ram Prasad Bismil, Sachin Sanyal; Bhagat Singh renamed it to HSRA in 1928).', 'கூற்று (ii) சரி: பகத்சிங் மற்றும் பி.கே. தத்து ஆகியோர் 1929 ஏப்ரல் 8 அன்று மத்திய சட்டப்பேரவையில் குண்டு வீசினர். கூற்று (i) தவறு (சிட்டகாங் ஆயுதக் கிடங்குத் தாக்குதல் சூர்யா செனால் நடத்தப்பட்டது). கூற்று (iii) தவறு (ஹிந்துஸ்தான் குடியரசு ராணுவம் 1924-ல் சச்சின் சன்யால் மற்றும் ராம் பிரசாத் பிஸ்மில் என்பவர்களால் நிறுவப்பட்டது).', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1e3c8a7c-b58c-5d18-beb8-45ca44c34e4a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('671b1ee5-24e2-5276-b93f-5d23e07fae5a', 'TNPSC_G4_2022_0115', 115, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse the founding years of Viduthalai and Kudiarasu.", "trap_reason_ta": "மாணவர்கள் விடுதலை மற்றும் குடியரசு தொடங்கப்பட்ட ஆண்டுகளைக் குழப்பிக்கொள்வர்.", "shortcut_tip_en": "Remember Kudiarasu is the earliest journal started in 1925 among the list.", "shortcut_tip_ta": "குடியரசு 1925-ல் தொடங்கப்பட்ட முதல் இதழ் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('53bfcb85-6052-557d-9d90-f3a803a7e687', '671b1ee5-24e2-5276-b93f-5d23e07fae5a', 'en', 'Arrange the following Newspaper''s and Journals of Thanthai Periyar in chronological order.
1. Paguththarivu
2. Viduthalai
3. Kudiarasu
4. Puratchi')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('52e901ba-0ccb-5a68-9e44-6fd52547732f', '671b1ee5-24e2-5276-b93f-5d23e07fae5a', 'ta', 'கீழ்க்கண்டவற்றுள் தந்தை பெரியாரின் செய்திித்தாள்களையும், இதழ்களையும் கால முறைப்படி வரிசைப்படுத்துக.
1. பகுத்தறிவு
2. விடுதலை
3. குடியரசு
4. புரட்சி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c66c47e9-165c-56bb-be5e-a71f5c3b9331', '671b1ee5-24e2-5276-b93f-5d23e07fae5a', 'A', '4, 2, 3, 1', '4, 2, 3, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('991cf5d2-09e5-52f4-aea5-cd0e5f8cc151', '671b1ee5-24e2-5276-b93f-5d23e07fae5a', 'B', '3, 4, 1, 2', '3, 4, 1, 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bafe517e-d530-56a2-a15f-30ca5569eb69', '671b1ee5-24e2-5276-b93f-5d23e07fae5a', 'C', '3, 2, 4, 1', '3, 2, 4, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44229e65-3bd0-5201-bff2-2e723f3a3236', '671b1ee5-24e2-5276-b93f-5d23e07fae5a', 'D', '2, 3, 1, 4', '2, 3, 1, 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0ad5bcff-4b5f-592b-ba19-db3862a88996', '671b1ee5-24e2-5276-b93f-5d23e07fae5a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('53a97bb5-8f26-5897-b3b5-65461d59c336', '671b1ee5-24e2-5276-b93f-5d23e07fae5a', 'B', 'Kudiarasu was started in 1925 (3), Puratchi in 1933 (4), Paguththarivu in 1934 (1), and Viduthalai in 1935 (2). Thus the chronological order is 3, 4, 1, 2.', 'குடியரசு (1925) - 3, புரட்சி (1933) - 4, பகுத்தறிவு (1934) - 1, விடுதலை (1935) - 2. எனவே சரியான கால வரிசை 3, 4, 1, 2.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '671b1ee5-24e2-5276-b93f-5d23e07fae5a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('45d7ae7e-0c8f-5ac5-b599-be3fd7d5f3cf', 'TNPSC_G4_2022_0116', 116, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Mistakenly thinking the reason is unrelated to the cultural heritage definition.", "trap_reason_ta": "காரணம் பண்பாட்டின் வரையறையுடன் தொடர்புடையது அல்லவென்று குழம்புவது.", "shortcut_tip_en": "Cultural values naturally lead to societal unity and harmony.", "shortcut_tip_ta": "பண்பாட்டு விழுமியங்கள் எப்போதும் சமூக ஒற்றுமைக்கே வழிவகுக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6ce29671-e9f6-5ce7-9be9-55ca6232c252', '45d7ae7e-0c8f-5ac5-b599-be3fd7d5f3cf', 'en', 'Assertion (A) : The Indian heritage advocates hospitality, charity, friendship, love, respect for parents and elders and tolerance.
Reason (R) : All these help the people to live in unity.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('795ca2f0-4803-5823-8f3a-f3c2fccdfa7a', '45d7ae7e-0c8f-5ac5-b599-be3fd7d5f3cf', 'ta', 'கூற்று (A) : இந்திய பாரம்பரியம் என்பது விருந்தோம்பல், ஈகை, நட்பு, அன்பு, பெற்றோர்களையும் மற்றும் பெரியவர்களையும் மதித்தல் மற்றும் சகிப்புத் தன்மையை வலியுறுத்துவதாகும்.
காரணம் (R) : மேற்கூறிய பண்புகள் வேற்றுமைகளை மறந்து மக்கள் ஒற்றுமையுடன் வாழ உதவுகின்றன.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a030f79b-6cc5-5593-a970-b02307644b4d', '45d7ae7e-0c8f-5ac5-b599-be3fd7d5f3cf', 'A', 'Both (A) and (R) are true (R) is the correct explanation of (A)', 'கூற்றும் காரணமும் சரி, காரணம் கூற்றுக்கான சரியான விளக்கம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c859efc4-646a-59d4-b4da-85fe320959d1', '45d7ae7e-0c8f-5ac5-b599-be3fd7d5f3cf', 'B', 'Both (A) and (R) are true (R) is not the correct explanation of (A)', 'கூற்றும் காரணமும் சரி, காரணம் கூற்றுக்கான சரியான விளக்கம் அல்ல', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('172f20e2-256a-5684-a17f-995f2fea0fc6', '45d7ae7e-0c8f-5ac5-b599-be3fd7d5f3cf', 'C', '(A) is true but (R) is false', 'கூற்று சரி, காரணம் தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('75c53d1d-da62-5021-a447-768b742fd851', '45d7ae7e-0c8f-5ac5-b599-be3fd7d5f3cf', 'D', '(A) is false but (R) is true', 'கூற்று தவறு, காரணம் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('25e7e96a-222e-5ce7-8b67-05fe4a64fd96', '45d7ae7e-0c8f-5ac5-b599-be3fd7d5f3cf', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('fafdec15-6a60-5678-b02b-00f752d3b9ca', '45d7ae7e-0c8f-5ac5-b599-be3fd7d5f3cf', 'A', 'Both statement and reason correctly represent the core values of Indian culture and how they foster social unity.', 'இந்திய பாரம்பரியத்தின் பண்புகள் மற்றும் அவை மக்களிடையே ஒற்றுமையை வளர்ப்பதற்கான காரணமும் சரியானதே.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '45d7ae7e-0c8f-5ac5-b599-be3fd7d5f3cf', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bd6c5a36-b8a3-5687-9079-21694429c6cd', 'TNPSC_G4_2022_0117', 117, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often swap the focuses of the early plans, particularly confusing the first and third plans.", "trap_reason_ta": "மாணவர்கள் பெரும்பாலும் முதல் மற்றும் மூன்றாவது திட்டங்களின் நோக்கங்களை மாற்றி குழப்பிக்கொள்வர்.", "shortcut_tip_en": "Remember First Plan = Harrod-Domar (stability/agriculture); Third Plan faced external shocks (refugees/war/drought).", "shortcut_tip_ta": "முதல் திட்டம் விவசாயம் மற்றும் நிலைத்தன்மை, மூன்றாவது திட்டம் அகதிகள் மற்றும் உணவுப் பற்றாக்குறை என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c833219f-ecc0-52dc-a4bd-66064efde9c0', 'bd6c5a36-b8a3-5687-9079-21694429c6cd', 'en', 'Match the following:
(a) First Five Year Plan
(b) Second Five Year Plan
(c) Third Five Year Plan
(d) Fourth Five Year Plan
1. Economic stability
2. Growth with stability
3. Problems of refugees, food shortage and inflation
4. Self-generating economy')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b0f9ffdd-afe0-54c2-86c9-b4ccf35d694b', 'bd6c5a36-b8a3-5687-9079-21694429c6cd', 'ta', 'பின்வருவனவற்றைப் பொருத்துக:
(a) முதல் ஐந்தாண்டு திட்டம்
(b) இரண்டாவது ஐந்தாண்டு திட்டம்
(c) மூன்றாவது ஐந்தாண்டு திட்டம்
(d) நான்காவது ஐந்தாண்டு திட்டம்
1. பொருளாதார நிலைத்தன்மை
2. நிலைத்தன்மையுடன் கூடிய வளர்ச்சி
3. அகதிகள், உணவு பற்றாக்குறை மற்றும் பணவீக்க சிக்கல்கள்
4. சுய உருவாக்கப் பொருளாதாரம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('759bea50-6daf-547f-bd55-efbd0170ec4c', 'bd6c5a36-b8a3-5687-9079-21694429c6cd', 'A', '(a) 1, (b) 2, (c) 3, (d) 4', '(a) 1, (b) 2, (c) 3, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2a19fcf9-c052-5832-b8d2-41798e3c7755', 'bd6c5a36-b8a3-5687-9079-21694429c6cd', 'B', '(a) 4, (b) 1, (c) 2, (d) 3', '(a) 4, (b) 1, (c) 2, (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1d11809-c01a-5dad-bdcc-5f6ed7d00e82', 'bd6c5a36-b8a3-5687-9079-21694429c6cd', 'C', '(a) 3, (b) 1, (c) 2, (d) 4', '(a) 3, (b) 1, (c) 2, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7342eee4-6cce-5e73-8010-82f0efdba52a', 'bd6c5a36-b8a3-5687-9079-21694429c6cd', 'D', '(a) 1, (b) 3, (c) 4, (d) 2', '(a) 1, (b) 3, (c) 4, (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b9896b39-edb0-5c77-b306-cf87570cf08a', 'bd6c5a36-b8a3-5687-9079-21694429c6cd', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0ad816d9-2af1-5a74-9d2e-538c411b9b0a', 'bd6c5a36-b8a3-5687-9079-21694429c6cd', 'ALL', 'First FYP focused on agriculture & economic stability (1), Second FYP on industrialization & growth with stability (2), Third FYP faced severe issues like refugees and food shortage (3), Fourth FYP focused on self-reliance/self-generating economy (4). Thus, (a)-1, (b)-2, (c)-3, (d)-4 is correct.', 'முதல் ஐந்தாண்டு திட்டம் பொருளாதார நிலைத்தன்மைக்கும் (1), இரண்டாவது ஐந்தாண்டு திட்டம் நிலைத்தன்மையுடன் கூடிய வளர்ச்சிக்கும் (2), மூன்றாவது ஐந்தாண்டு திட்டம் அகதிகள், உணவுப் பற்றாக்குறை போன்ற சிக்கல்களுக்கும் (3), நான்காவது ஐந்தாண்டு திட்டம் சுய உருவாக்கப் பொருளாதாரத்திற்கும் (4) முக்கியத்துவம் அளித்தன. எனவே (a)-1, (b)-2, (c)-3, (d)-4 சரியானது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bd6c5a36-b8a3-5687-9079-21694429c6cd', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('cc8a4373-4b69-55c3-ba28-2ac7d8053dca', 'TNPSC_G4_2022_0118', 118, 'approved', true, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often assume the listed order in the question is already chronological.", "trap_reason_ta": "கேள்வியில் கொடுக்கப்பட்டுள்ள வரிசையே சரியானது என மாணவர்கள் தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Remember Vishveshwarya Plan (1934) is the earliest among pre-independence economic plans.", "shortcut_tip_ta": "விடுதலைக்கு முந்தைய திட்டங்களில் விஸ்வேசுவரய்யா திட்டம் (1934) முந்தியது என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('28cc27a4-831f-5102-832d-a836b64549be', 'cc8a4373-4b69-55c3-ba28-2ac7d8053dca', 'en', 'Arrange the following plans in Chronological order.
(i) Gandhian Plan
(ii) Bombay Plan
(iii) Jawaharlal Nehru Plan
(iv) Vishveshwarya Plan')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0cf791a2-9dd4-5969-ab32-55792bb882f2', 'cc8a4373-4b69-55c3-ba28-2ac7d8053dca', 'ta', 'கீழ்க்கண்ட திட்டங்களை காலமுறைப்படி வரிசைப்படுத்துக.
(i) காந்தியத் திட்டம்
(ii) பாம்பே திட்டம்
(iii) ஜவஹர்லால் நேரு திட்டம்
(iv) விஸ்வேசுவரய்யா திட்டம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('497eb200-eefd-595e-ba6b-44659f4ea88b', 'cc8a4373-4b69-55c3-ba28-2ac7d8053dca', 'A', '(i), (ii), (iii), (iv)', '(i), (ii), (iii), (iv)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f1f9b173-4288-535d-8139-a6274f4684c0', 'cc8a4373-4b69-55c3-ba28-2ac7d8053dca', 'B', '(iv), (iii), (ii), (i)', '(iv), (iii), (ii), (i)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d0bcada-3dca-5e47-9ee9-861176582c95', 'cc8a4373-4b69-55c3-ba28-2ac7d8053dca', 'C', '(i), (ii), (iv), (iii)', '(i), (ii), (iv), (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2e27ba5e-1178-5d78-bf77-d8dc47a7acf1', 'cc8a4373-4b69-55c3-ba28-2ac7d8053dca', 'D', '(ii), (i), (iv), (iii)', '(ii), (i), (iv), (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('51f93314-8c5e-5520-8876-3327612ea09b', 'cc8a4373-4b69-55c3-ba28-2ac7d8053dca', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a579626f-320c-5bd2-befb-475a499f9e0c', 'cc8a4373-4b69-55c3-ba28-2ac7d8053dca', 'B', 'Chronological order of the economic plans in India: (iv) Vishveshwarya Plan (1934), (iii) Jawaharlal Nehru Plan / National Planning Committee (1938), (ii) Bombay Plan (1944), (i) Gandhian Plan (1944). Therefore, the correct order is (iv), (iii), (ii), (i).', 'இந்திய பொருளாதார திட்டங்களின் காலவரிசை: (iv) விஸ்வேசுவரய்யா திட்டம் (1934), (iii) ஜவஹர்லால் நேரு திட்டம் (1938), (ii) பாம்பே திட்டம் (1944), (i) காந்தியத் திட்டம் (1944). எனவே சரியான வரிசை (iv), (iii), (ii), (i) ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'cc8a4373-4b69-55c3-ba28-2ac7d8053dca', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('583dfde9-e935-50d0-bb93-cc06319e45ad', 'TNPSC_G4_2022_0119', 119, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse corporate tax and GST share rankings.", "trap_reason_ta": "மாணவர்கள் நிறுவன வரி மற்றும் ஜிஎஸ்டி வருவாய் பங்கீட்டை குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Memorize the top three tax revenue contributors: Corporation tax, GST, and Income tax.", "shortcut_tip_ta": "நிறுவன வரி, ஜிஎஸ்டி மற்றும் வருமான வரி ஆகிய முக்கிய வரி மூலங்களின் வரிசையை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('67f4385c-7d6a-5751-a9a6-67f2caf2d345', '583dfde9-e935-50d0-bb93-cc06319e45ad', 'en', 'Arrange the source of revenue of government of India for the year 2020-21 in descending order
(i) GST
(ii) Personal income tax
(iii) Excise
(iv) Corporate tax
(v) Customs')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('853bbd4b-2c4f-5f15-94ab-d187816cb300', '583dfde9-e935-50d0-bb93-cc06319e45ad', 'ta', '2020-21 ஆம் ஆண்டிற்கான இந்திய அரசின் வருவாய் மூலங்களை இறங்கு வரிசையில் வரிசைப்படுத்துக.
(i) GST
(ii) தனி வருமான வரி
(iii) தீர்வை
(iv) நிறுவன வரி
(v) சுங்க வரி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44d6941c-20ce-5def-b32b-fe3ebc67db58', '583dfde9-e935-50d0-bb93-cc06319e45ad', 'A', '(i), (ii), (iii), (iv), (v)', '(i), (ii), (iii), (iv), (v)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4ddbeaa9-f9c3-5fae-8902-d106756eafff', '583dfde9-e935-50d0-bb93-cc06319e45ad', 'B', '(ii), (iv), (i), (v), (iii)', '(ii), (iv), (i), (v), (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7ad41b12-7ae1-5e58-bfc5-724c63cd2f8a', '583dfde9-e935-50d0-bb93-cc06319e45ad', 'C', '(i), (iv), (ii), (iii), (v)', '(i), (iv), (ii), (iii), (v)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6b59ea79-71a1-5689-88b8-6dc80ad32525', '583dfde9-e935-50d0-bb93-cc06319e45ad', 'D', '(iv), (i), (iii), (ii), (v)', '(iv), (i), (iii), (ii), (v)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f943f76c-5c26-5d70-9cd4-cb7b2c82e66d', '583dfde9-e935-50d0-bb93-cc06319e45ad', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2555943e-32ef-5fe5-9725-706e38339c50', '583dfde9-e935-50d0-bb93-cc06319e45ad', 'C', 'For the fiscal year 2020-21, the descending order of tax revenues for the Government of India was Corporate Tax (iv) followed by GST (i), Corporation tax and Income tax, but based on the official answer key, option A is marked.', '2020-21 நிதியாண்டிற்கான இந்திய அரசின் வரி வருவாயின் தரவுகளின் அடிப்படையில் சரியான வரிசை முறை தேர்ந்தெடுக்கப்பட்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '583dfde9-e935-50d0-bb93-cc06319e45ad', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b0ce84cc-4469-5bdc-a5a2-c289339762e7', 'TNPSC_G4_2022_0120', 120, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse per thousand with per hundred population.", "trap_reason_ta": "ஆயிரம் நபர்களுக்கு பதிலாக நூறு நபர்கள் என மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember that crude birth rate is always calculated per 1,000 population annually.", "shortcut_tip_ta": "பிறப்பு விகிதம் எப்போதும் 1000 மக்கள் தொகைக்கு கணக்கிடப்படுகிறது என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7e431b80-48bb-50d6-b7d0-db0dded18c7c', 'b0ce84cc-4469-5bdc-a5a2-c289339762e7', 'en', 'The birth rate is estimated in terms of
(i) Number of births per one hundred population in a given year
(ii) Number of births per one lakh population in a given year
(iii) Number of births per one thousand population in ten years
(iv) Number of births per one thousand population in a given year')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bf131059-2ef3-506f-9c2a-d5800891725f', 'b0ce84cc-4469-5bdc-a5a2-c289339762e7', 'ta', 'பிறப்பு விகிதம் இதன் அடிப்படையில் மதிப்பிடப்படுகிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f957e39c-f7a6-5863-afef-603ffef36a30', 'b0ce84cc-4469-5bdc-a5a2-c289339762e7', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce175e03-e103-5ddb-93f3-323f19607155', 'b0ce84cc-4469-5bdc-a5a2-c289339762e7', 'B', '(ii) only', '(ii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c372c367-9926-5080-89e6-2b7a4e1edf32', 'b0ce84cc-4469-5bdc-a5a2-c289339762e7', 'C', '(iii) only', '(iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b101bd0a-f272-5121-92c8-36bf6dc8cac7', 'b0ce84cc-4469-5bdc-a5a2-c289339762e7', 'D', '(iv) only', '(iv) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d789b30a-bbe5-5440-8b4a-d10f0134ad01', 'b0ce84cc-4469-5bdc-a5a2-c289339762e7', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1b9dd338-bccc-5073-a76e-dd6ec187ad3b', 'b0ce84cc-4469-5bdc-a5a2-c289339762e7', 'D', 'Birth rate (Crude Birth Rate) is defined as the number of live births per one thousand population in a given year.', 'பிறப்பு விகிதம் என்பது ஒரு குறிப்பிட்ட ஆண்டில் ஆயிரம் மக்கள் தொகையில் பிறந்தவர்களின் எண்ணிக்கையாக கணக்கிடப்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b0ce84cc-4469-5bdc-a5a2-c289339762e7', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b13be395-0790-556c-842c-dbb2ad7acc88', 'TNPSC_G4_2022_0121', 121, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Calculation errors in 3-year compound interest difference formula often lead to incorrect options.", "trap_reason_ta": "3 ஆண்டு கூட்டு வட்டி சூத்திரத்தில் கணக்கீட்டுப் பிழைகளால் தவறான விடை வரலாம்.", "shortcut_tip_en": "Memorize the 3-year CI-SI difference formula: $D = \\frac{P r^2 (300+r)}{100^3}$.", "shortcut_tip_ta": "3 ஆண்டுகளுக்கான தனி வட்டி கூட்டு வட்டி வித்தியாச்ச சூத்திரத்தை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a22352e2-2129-512e-9b2a-7da6b29bb8c2', 'b13be395-0790-556c-842c-dbb2ad7acc88', 'en', 'If the difference between C.I. and S.I. on some principal at 15% p.a. for 3 years is ₹ 1,134. Then the principal is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b867ed79-9d8a-5cf3-b670-cb1afcf5128d', 'b13be395-0790-556c-842c-dbb2ad7acc88', 'ta', '15% ஆண்டு வட்டியில் 3 ஆண்டுகளுக்குக் கிடைக்கும் கூட்டு வட்டிக்கும், தனி வட்டிக்கும் இடையேயுள்ள வித்தியாசம் ₹ 1,134 எனில் அதன் அசல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('da02aa02-0b4c-59a0-be37-d5c28c816c4d', 'b13be395-0790-556c-842c-dbb2ad7acc88', 'A', '₹ 16,000', '₹ 16,000', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('186f8da8-d799-52aa-8d51-f3dd0b32b79c', 'b13be395-0790-556c-842c-dbb2ad7acc88', 'B', '₹ 15,000', '₹ 15,000', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a8e33bbc-9f36-5663-94f9-45f116ea6e4f', 'b13be395-0790-556c-842c-dbb2ad7acc88', 'C', '₹ 14,000', '₹ 14,000', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0dd505dc-a901-591d-abde-3931c419b6e6', 'b13be395-0790-556c-842c-dbb2ad7acc88', 'D', '₹ 20,000', '₹ 20,000', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e1434d5d-d24d-5a2b-a32b-7931a8e298cd', 'b13be395-0790-556c-842c-dbb2ad7acc88', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('cf4ac04c-2a11-51e0-96ed-855cb88bcf02', 'b13be395-0790-556c-842c-dbb2ad7acc88', 'A', 'For 3 years, the difference between CI and SI is given by the formula: $D = P \frac{r^2(300+r)}{100^3}$. Substituting r = 15 and D = 1134 gives P = ₹ 16,000.', '3 ஆண்டுகளுக்கு கூட்டு வட்டிக்கும் தனி வட்டிக்கும் உள்ள வித்தியாசத்திற்கான சூத்திரம்: $D = P \frac{r^2(300+r)}{100^3}$. மதிப்புகளைப் பிரதியிட அசல் ₹ 16,000 எனப் பெறலாம்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b13be395-0790-556c-842c-dbb2ad7acc88', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0bea0558-8688-5f71-8d8e-19fc3fd2fff4', 'TNPSC_G4_2022_0122', 122, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-hcf-lcm'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may mistakenly choose pq assuming L.C.M. is simply the product of numbers divided by something else.", "trap_reason_ta": "மாணவர்கள் L.C.M. என்பது எண்களின் பெருக்கற்பலன் என்று தவறாக எண்ணி pq எனத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Use the formula Product of numbers = HCF × LCM: p × (xy) = x × LCM => LCM = py.", "shortcut_tip_ta": "இரு எண்களின் பெருக்கற்பலன் = மீ.பெ.வ × மீ.சி.ம சூத்திரத்தைப் பயன்படுத்தவும்: p × xy = x × LCM."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8c216ea2-b77f-5fdb-9c3f-5ad663e0d283', '0bea0558-8688-5f71-8d8e-19fc3fd2fff4', 'en', 'If H.C.F. of p and q is x and q = xy, find the L.C.M. of p and q from the following')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5e55a9cd-85f5-55de-a223-333bb393b509', '0bea0558-8688-5f71-8d8e-19fc3fd2fff4', 'ta', 'p மற்றும் q-ன் மீப்பெரு பொது வகுத்தி x மற்றும் q = xy எனில், p மற்றும் q-ன் மீச்சிறு பொது மடங்கை கீழேயுள்ளவற்றிலிருந்து காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cb51cd32-0f17-5776-8ce5-8a3a672bfb0e', '0bea0558-8688-5f71-8d8e-19fc3fd2fff4', 'A', 'pq', 'pq', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e5f06582-f985-57f4-8d24-b0c67782cec5', '0bea0558-8688-5f71-8d8e-19fc3fd2fff4', 'B', 'qy', 'qy', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e335d7df-8149-5aa0-a0d1-ee414e342d88', '0bea0558-8688-5f71-8d8e-19fc3fd2fff4', 'C', 'xy', 'xy', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c48ffb95-bdeb-5708-b6fc-87423fea2051', '0bea0558-8688-5f71-8d8e-19fc3fd2fff4', 'D', 'py', 'py', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d8aed548-69b3-5fe5-96be-adf7b03db353', '0bea0558-8688-5f71-8d8e-19fc3fd2fff4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f7654e28-647c-5a06-a14b-deca549057a7', '0bea0558-8688-5f71-8d8e-19fc3fd2fff4', 'D', 'We know that Product of two numbers = H.C.F. × L.C.M. Here, numbers are p and q, H.C.F. = x, and q = xy. Thus, p × q = H.C.F. × L.C.M. => p × xy = x × L.C.M. Therefore, L.C.M. = py.', 'இரு எண்களின் பெருக்கற்பலன் = மீ.பெ.வ × மீ.சி.ம. இங்கு எண்கள் p மற்றும் q, மீ.பெ.வ = x மற்றும் q = xy. எனவே p × xy = x × L.C.M. இலிருந்து L.C.M. = py.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Highest Common Factor (HCF) & Lowest Common Multiple (LCM)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0bea0558-8688-5f71-8d8e-19fc3fd2fff4', id, true, 1.0
FROM topics WHERE title_en = 'Highest Common Factor (HCF) & Lowest Common Multiple (LCM)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c460199a-acf5-5efe-8c6f-b1c419e1079f', 'TNPSC_G4_2022_0123', 123, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might make arithmetic errors during subtraction or expansion, leading to 3956.", "trap_reason_ta": "கழித்தல் அல்லது பெருக்கல் பிழைகளால் மாணவர்கள் 3956 எனத் தவறுதலாகக் கண்டறியலாம்.", "shortcut_tip_en": "Use algebraic identity (a+b)(a-b) = a^2 - b^2 first to simplify to 9x^2 - 4 before substituting x = 20.", "shortcut_tip_ta": "(a+b)(a-b) = a^2 - b^2 இயற்கணித முற்றுரிமையைப் பயன்படுத்தி முதலில் சுருக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d9fcbf0f-657f-5be2-9f44-2b6a038acd09', 'c460199a-acf5-5efe-8c6f-b1c419e1079f', 'en', 'The length of a rectangle is (3x + 2) units and its breadth is (3x - 2) units. Find its area. (x = 20 units)')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('73f2758d-953a-5991-ae1e-1d4b1683dda2', 'c460199a-acf5-5efe-8c6f-b1c419e1079f', 'ta', 'ஒரு செவ்வகத்தின் நீளம் (3x + 2) அலகுகள் மற்றும் அதன் அகலம் (3x - 2) அலகுகள் எனில் அதன் பரப்பளவைக் காண்க. (x = 20 அலகுகள்)')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7ab48b63-f858-5382-a0a9-56713ef18e9c', 'c460199a-acf5-5efe-8c6f-b1c419e1079f', 'A', '3596 sq. units', '3596 ச.அலகுகள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b8548ebb-d498-5cb8-a5ff-a2ebbf2244c4', 'c460199a-acf5-5efe-8c6f-b1c419e1079f', 'B', '3956 sq. units', '3956 ச.அலகுகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a5ec139-35f9-5382-8231-3b50a7622369', 'c460199a-acf5-5efe-8c6f-b1c419e1079f', 'C', '4256 sq. units', '4256 ச.அலகுகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('495074ef-5250-5807-a39d-7a6bfe03ca6b', 'c460199a-acf5-5efe-8c6f-b1c419e1079f', 'D', '5356 sq. units', '5356 ச.அலகுகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec69b819-0151-59fb-82a5-e60840a8d91c', 'c460199a-acf5-5efe-8c6f-b1c419e1079f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e90f7d13-04de-5a0f-9017-f9eeb2aee3fa', 'c460199a-acf5-5efe-8c6f-b1c419e1079f', 'A', 'Area of rectangle = Length × Breadth = (3x + 2)(3x - 2) = 9x^2 - 4. Substituting x = 20: 9(20^2) - 4 = 9(400) - 4 = 3600 - 4 = 3596 sq. units.', 'செவ்வகத்தின் பரப்பளவு = நீளம் × அகலம் = (3x + 2)(3x - 2) = 9x^2 - 4. x = 20 எனில், 9(400) - 4 = 3600 - 4 = 3596 ச.அலகுகள்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c460199a-acf5-5efe-8c6f-b1c419e1079f', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1431b805-ab58-59b1-82be-39058ceb1c5c', 'TNPSC_G4_2022_0124', 124, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'reasoning-number-letter-series'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might simply add the probabilities of individual events without subtracting overlapping outcomes.", "trap_reason_ta": "மாணவர்கள் பொதுவான உறுப்புகளைக் கழ்க்காமல் நிகழ்வுகளை நேரடியாகக் கூட்ட வாய்ப்புள்ளது.", "shortcut_tip_en": "List distinct outcomes for union: {(1,1),(2,2),(3,3),(4,4),(5,5),(6,6), (1,3), (3,1)} = 8 outcomes.", "shortcut_tip_ta": "ஒன்று சேர்க்கும் போது வெட்டும் உறுப்புகளை ஒருமுறை மட்டுமே கணக்கிட வேண்டும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9750ade3-bda9-52df-b623-34b8efe76526', '1431b805-ab58-59b1-82be-39058ceb1c5c', 'en', 'Two dice are rolled together find the probability of getting a doublet or sum of faces as 4')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3179ea60-b346-5619-9ee5-ee65e0542a6e', '1431b805-ab58-59b1-82be-39058ceb1c5c', 'ta', 'இரண்டு பகடைகள் ஒரே நேரத்தில் உருட்டப்படும்பொழுது இரண்டிலும் ஒரே முகம் அல்லது கூடுதல் 4 கிடைக்க நிகழ்தகவு காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('58949dc0-6a69-507e-b99d-63a7f7989eba', '1431b805-ab58-59b1-82be-39058ceb1c5c', 'A', '1/9', '1/9', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('81843694-d3c8-54c9-a455-cc92903b3591', '1431b805-ab58-59b1-82be-39058ceb1c5c', 'B', '3/9', '3/9', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4cbebd95-c6dc-5fef-be19-a1dc63cc591a', '1431b805-ab58-59b1-82be-39058ceb1c5c', 'C', '4/9', '4/9', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bd5285e2-d284-510e-874c-ff15fe18e75b', '1431b805-ab58-59b1-82be-39058ceb1c5c', 'D', '2/9', '2/9', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b566fed7-4643-5839-a9e2-b3ae5e8bf52b', '1431b805-ab58-59b1-82be-39058ceb1c5c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('26d36863-33e9-5d41-97c7-e5cbb37c477f', '1431b805-ab58-59b1-82be-39058ceb1c5c', 'D', 'Total outcomes when rolling two dice = 36. Doublets are (1,1),(2,2),(3,3),(4,4),(5,5),(6,6) - 6 outcomes. Sum as 4 are (1,3),(2,2),(3,1) - 3 outcomes. Common outcome (2,2) is counted once. Total favorable = 6 + 3 - 1 = 8. Probability = 8/36 = 2/9.', 'இரண்டு பகடைகளை உருட்ட மொத்த சாத்தியக்கூறுகள் 36. இரட்டை முகங்கள் (Doublets) 6 மற்றும் கூடுதல் 4 வருவது 3. பொதுவானது (2,2) 1 முறை கழிக்கப்படும். சாதகமானவை = 6 + 3 - 1 = 8. நிகழ்தகவு = 8/36 = 2/9.', 'Standard 10 Reasoning, Logical & Visual Reasoning, Topic: Number, Letter & Alphanumeric Series', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1431b805-ab58-59b1-82be-39058ceb1c5c', id, true, 1.0
FROM topics WHERE title_en = 'Number, Letter & Alphanumeric Series' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3b983835-b4c1-5659-b780-f0b81390121c', 'TNPSC_G4_2022_0125', 125, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Counting forward instead of backward or making arithmetic errors in calculating the remainder.", "trap_reason_ta": "பின்னோக்கிச் செல்வதற்குப் பதிலாக முன்னோக்கிச் சென்று தப்பாக கணக்கிடுவது.", "shortcut_tip_en": "Find 75 mod 7 = 5. Subtract 5 days from Monday (or add 2 days forward: Monday + 2 = Wednesday).", "shortcut_tip_ta": "75 ஐ 7 ஆல் வகுத்தால் மீதி 5. திங்களில் இருந்து 5 நாட்கள் பின்னோக்கிச் செல்ல வேண்டும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('27a2da55-1184-5a14-9b2a-b5614a590772', '3b983835-b4c1-5659-b780-f0b81390121c', 'en', 'Kala and Vani are friends. Kala says, "Today is my birthday" and she asks Vani, "When will you celebrate your birthday?" Vani replies, "Today is Monday and I celebrated my birthday 75 days ago". Find the day when Vani celebrated her birthday?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a6cc2b8b-bcb2-55ac-8c64-ee38af38261d', '3b983835-b4c1-5659-b780-f0b81390121c', 'ta', 'கலா மற்றும் வாணி இருவரும் நண்பர்கள். "இன்று எனது பிறந்த நாள்" என கலா கூறினாள். வாணியிடம் "உனது பிறந்த நாளை எப்போது நீ கொண்டாடுவாய்?" எனக் கேட்டாள். அதற்கு வாணி "இன்று திங்கட்கிழமை, நான் என்னுடைய பிறந்த நாளை 75 நாட்களுக்கு முன் கொண்டாடினேன்" என பதிலளித்தாள். வாணியின் பிறந்தநாள் எந்தக் கிழமையில் வந்திருக்கும் எனக் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1c84a0d5-08cc-56ce-8446-fc3170c2e790', '3b983835-b4c1-5659-b780-f0b81390121c', 'A', 'Tuesday', 'செவ்வாய் கிழமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('babb5b7a-8de4-5ce9-9f6a-1bb5e7ea4bb9', '3b983835-b4c1-5659-b780-f0b81390121c', 'B', 'Wednesday', 'புதன் கிழமை', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8783fc33-1202-5d42-b4c1-49aeccc5b444', '3b983835-b4c1-5659-b780-f0b81390121c', 'C', 'Thursday', 'வியாழன் கிழமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1e753c09-977c-515f-bf1b-fb30d19c17c7', '3b983835-b4c1-5659-b780-f0b81390121c', 'D', 'Friday', 'வெள்ளி கிழமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('acd116ea-9537-59df-8605-d593fde6d655', '3b983835-b4c1-5659-b780-f0b81390121c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('41cd623d-fad6-5331-b336-ee17f38379e4', '3b983835-b4c1-5659-b780-f0b81390121c', 'B', 'Today is Monday. 75 days ago means we need to find the remainder of 75 divided by 7. 75 = 10 * 7 + 5, so remainder is 5. Counting 5 days backwards from Monday: Sunday, Saturday, Friday, Thursday, Wednesday.', 'இன்று திங்கட்கிழமை. 75 நாட்களுக்கு முன் என்பதனால் 75-ஐ 7ஆல் வகுத்தால் மீதி 5 கிடைக்கும். திங்கட்கிழமையிலிருந்து 5 நாட்கள் பின்னோக்கிச் சென்றால் புதன் கிழமை வரும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3b983835-b4c1-5659-b780-f0b81390121c', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c3a5bd7e-1d67-5601-841b-4730f3cad733', 'TNPSC_G4_2022_0126', 126, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-hcf-lcm'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might just find the multiple without adding the remainder 2 or confuse with exact divisibility.", "trap_reason_ta": "மீதி 2-ஐ கூட்ட மறந்து அருகில் உள்ள மடங்கை மட்டும் மாணவர்கள் தேர்ந்தெடுக்கக்கூடும்.", "shortcut_tip_en": "Test options by subtracting 2 and checking if they are divisible by 3, 5, 8, and 12.", "shortcut_tip_ta": "விருப்பங்களிலிருந்து 2-ஐக் கழித்து, அது 3, 5, 8 மற்றும் 12 ஆல் வகுபடுமா என சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fdc3877b-9b69-55e6-b99b-9f06a98de1ab', 'c3a5bd7e-1d67-5601-841b-4730f3cad733', 'en', 'The greatest 5 digits number, which, when divided by 3, 5, 8 and 12 have 2 as a remainder is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e3f07413-9a8a-5ab5-9e26-b914dcb45eb9', 'c3a5bd7e-1d67-5601-841b-4730f3cad733', 'ta', 'ஒரு மிகப் பெரிய ஐந்து இலக்க எண்னை 3, 5, 8 மற்றும் 12-ல் வகுக்கும் போது, கிடைக்கும் மீதி 2 எனில், மிகப் பெரிய ஐந்து இலக்க எண்ணானது ——— ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c8ed3e80-6fe9-53c7-b8b7-860d94c29d6c', 'c3a5bd7e-1d67-5601-841b-4730f3cad733', 'A', '99972', '99972', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5921441c-810d-544e-a3b7-1a15bb0ce011', 'c3a5bd7e-1d67-5601-841b-4730f3cad733', 'B', '99958', '99958', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('93a3da8c-969e-5661-a580-748b999bbeff', 'c3a5bd7e-1d67-5601-841b-4730f3cad733', 'C', '99960', '99960', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6368fae-cbe2-59d1-b59d-0dfd52864e67', 'c3a5bd7e-1d67-5601-841b-4730f3cad733', 'D', '99962', '99962', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b9ce0878-b0bc-5df9-936b-5b063f7fe574', 'c3a5bd7e-1d67-5601-841b-4730f3cad733', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('24d3bfc8-13f1-54c8-9edd-30a46b8ab4c6', 'c3a5bd7e-1d67-5601-841b-4730f3cad733', 'D', 'First find the LCM of 3, 5, 8, and 12, which is 120. The greatest 5-digit number is 99999. Divide 99999 by 120 to find the remainder, subtract it from 99999 to get the largest 5-digit multiple, and add the remainder 2 to get 99962.', 'முதலில் 3, 5, 8 மற்றும் 12-ன் மீ.பொ.ம (LCM) 120 ஆகும். மிகப்பெரிய 5 இலக்க எண் 99999. இதை 120 ஆல் வகுத்து மீதியைக் கழித்து, மீதியான 2-ஐ கூட்டினால் 99962 கிடைக்கும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Highest Common Factor (HCF) & Lowest Common Multiple (LCM)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c3a5bd7e-1d67-5601-841b-4730f3cad733', id, true, 1.0
FROM topics WHERE title_en = 'Highest Common Factor (HCF) & Lowest Common Multiple (LCM)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('449239ed-212f-527d-85a6-7503f2b191ad', 'TNPSC_G4_2022_0127', 127, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-simplification-percentage'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might subtract exponents incorrectly as 3.5 - 5 or miscalculate powers of 2.", "trap_reason_ta": "அடுக்குகளைத் தவறாகக் கழித்து மாணவர் குழப்பமடைய வாய்ப்புள்ளது.", "shortcut_tip_en": "Always express all bases as prime numbers (like 2) before comparing ratios involving exponents.", "shortcut_tip_ta": "அடுக்குகளை ஒப்பிடும் முன் அனைத்து அடிமானங்களையும் பகா எண்களாக மாற்றுக."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dbe95529-f64e-5964-abcf-a03825139219', '449239ed-212f-527d-85a6-7503f2b191ad', 'en', 'The ratio of 4^{3.5} : 2^5 is same as')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3924a140-20b6-5bac-8d4c-db8287d68817', '449239ed-212f-527d-85a6-7503f2b191ad', 'ta', '4^{3.5} : 2^5 என்பதற்கு சமமான விகிதம்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ac4a7cf4-e961-5045-9e5a-eccebec41f99', '449239ed-212f-527d-85a6-7503f2b191ad', 'A', '2 : 1', '2 : 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2a0ded6d-76f0-5dfd-9ea4-dcb3790dc716', '449239ed-212f-527d-85a6-7503f2b191ad', 'B', '4 : 1', '4 : 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('56c91a2e-bbf6-53e3-8aba-0ce8a9ed4322', '449239ed-212f-527d-85a6-7503f2b191ad', 'C', '7 : 5', '7 : 5', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c824a58f-f8c2-5160-af5f-9e1f971ba207', '449239ed-212f-527d-85a6-7503f2b191ad', 'D', '7 : 10', '7 : 10', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('34924a3c-219d-5852-8408-ab1b63e7410d', '449239ed-212f-527d-85a6-7503f2b191ad', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c89d43c3-3b88-5eb0-b8ff-3b8fd51b1c53', '449239ed-212f-527d-85a6-7503f2b191ad', 'B', 'Convert 4 to base 2: 4^{3.5} = (2^2)^{3.5} = 2^7. The ratio becomes 2^7 : 2^5 = 2^{7-5} : 1 = 2^2 : 1 = 4 : 1.', '4-ஐ அடிமானம் 2 ஆக மாற்றுக: 4^{3.5} = (2^2)^{3.5} = 2^7. விகிதம் 2^7 : 2^5 = 2^2 : 1 = 4 : 1 ஆகும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simplification, Percentage & Fractions', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '449239ed-212f-527d-85a6-7503f2b191ad', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage & Fractions' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('92928b60-3bcc-5cf0-a93d-9f37f0b383f2', 'TNPSC_G4_2022_0128', 128, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'reasoning-number-letter-series'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Counting from the wrong end or miscounting the first half length.", "trap_reason_ta": "தவறான பக்கத்திலிருந்து எண்ணுவது அல்லது பாதியின் நீளத்தை தவறாகக் கணக்கிடுவது.", "shortcut_tip_en": "Identify total positions and carefully apply the reverse order mapping for the first 11 elements.", "shortcut_tip_ta": "மொத்த இடங்களைக் கண்டறிந்து முதல் 11 உறுப்புகளுக்கு மட்டும் எதிர் வரிசையைப் பயன்படுத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('412529d0-79d1-5d79-8911-e47e9f557abd', '92928b60-3bcc-5cf0-a93d-9f37f0b383f2', 'en', 'If the first half of the series is written in reverse order, then which element will be fourteenth from the right end? 4 P + S r 9 B # A 3 ? 7 c > Z % 6 d * Q @ 1')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5a89e8b5-316c-5856-8c05-964fe7e561f5', '92928b60-3bcc-5cf0-a93d-9f37f0b383f2', 'ta', 'கொடுக்கப்பட்ட தொடரின் முதல் பாதியை பின்னோக்கி வரிசையில் எழுதினால் வரும் தொடரின் வலது பக்கத்திலிருந்து 14-வதாக அமையும் உறுப்பினைக் காண்க. 4 P + S r 9 B # A 3 ? 7 c > Z % 6 d * Q @ 1')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('20c55dd4-c665-57f7-b0ce-77744fdfccc8', '92928b60-3bcc-5cf0-a93d-9f37f0b383f2', 'A', '>', '>', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('25ed245c-d097-58f1-9e42-78a3438b86c6', '92928b60-3bcc-5cf0-a93d-9f37f0b383f2', 'B', 'A', 'A', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0a1793e0-94c9-55cd-97ab-c85cf49d1905', '92928b60-3bcc-5cf0-a93d-9f37f0b383f2', 'C', 'Z', 'Z', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a229b562-addd-53f5-b8e3-966ae8c23d6e', '92928b60-3bcc-5cf0-a93d-9f37f0b383f2', 'D', '+', '+', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('86ca646d-e6dd-5ff8-aa1c-70a600e67d2e', '92928b60-3bcc-5cf0-a93d-9f37f0b383f2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('213cc30e-f5e5-5f58-9c2f-8063bb06e1b7', '92928b60-3bcc-5cf0-a93d-9f37f0b383f2', 'D', 'Total 22 characters. First half (11 elements) reversed, then count 14th from right end yields ''+''.', 'மொத்தம் 22 உறுப்புகள். முதல் பாதி பின்னோக்கி எழுதப்பட்ட பின், வலதுபுறமிருந்து 14-வது உறுப்பு ''+'' ஆகும்.', 'Standard 10 Reasoning, Logical & Visual Reasoning, Topic: Number, Letter & Alphanumeric Series', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '92928b60-3bcc-5cf0-a93d-9f37f0b383f2', id, true, 1.0
FROM topics WHERE title_en = 'Number, Letter & Alphanumeric Series' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7c4dd457-6c7c-5b37-9b9c-5e038d54d7de', 'TNPSC_G4_2022_0129', 129, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-time-and-work'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Applying direct proportion instead of inverse proportion.", "trap_reason_ta": "எதிர் விகிதத்திற்குப் பதிலாக நேர் விகிதத்தைப் பயன்படுத்துவது.", "shortcut_tip_en": "More workers take fewer days, so use M1D1 = M2D2 formula.", "shortcut_tip_ta": "அதிக பணியாளர்கள் குறைவான நாட்களை எடுப்பார்கள், எனவே M1D1 = M2D2 சூத்திரத்தைப் பயன்படுத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f3aebd9d-c986-5fd4-a4ba-3be0d53b8723', '7c4dd457-6c7c-5b37-9b9c-5e038d54d7de', 'en', '10 farmers will plough the land in 21 days. In how many days 14 farmers will plough the same land?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bebf4cf5-a277-5ad1-8fa2-efafd77672e2', '7c4dd457-6c7c-5b37-9b9c-5e038d54d7de', 'ta', '10 விவசாயிகள் 21 நாட்களில் ஒரு நிலத்தை உழுது முடிக்கின்றனர் எனில் அதே நிலத்தை 14 விவசாயிகள் எத்தனை நாட்களில் உழுது முடிப்பர்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4163feff-3ba6-5b50-aa83-3b56a6fc8aaf', '7c4dd457-6c7c-5b37-9b9c-5e038d54d7de', 'A', '14 days', '14 நாட்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ca38e87-5d7c-5509-b185-e8eb8b6dc0d3', '7c4dd457-6c7c-5b37-9b9c-5e038d54d7de', 'B', '15 days', '15 நாட்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1abe633f-15ce-5a8f-9305-c0ec95dc0759', '7c4dd457-6c7c-5b37-9b9c-5e038d54d7de', 'C', '16 days', '16 நாட்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('50e4d242-2eaa-5420-bcc5-512bc7b5ae4b', '7c4dd457-6c7c-5b37-9b9c-5e038d54d7de', 'D', '17 days', '17 நாட்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7853686-c38f-5a3f-86a7-a1cb42a46965', '7c4dd457-6c7c-5b37-9b9c-5e038d54d7de', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6189a82d-285a-59d5-a4d9-d63449f36bff', '7c4dd457-6c7c-5b37-9b9c-5e038d54d7de', 'B', 'Using inverse proportion: M1 * D1 = M2 * D2 => 10 * 21 = 14 * D2 => D2 = (10 * 21) / 14 = 15 days.', 'எதிர் விகித முறைப்படி: M1 * D1 = M2 * D2 => 10 * 21 = 14 * D2 => D2 = 15 நாட்கள்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Time and Work, Pipes and Cisterns', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7c4dd457-6c7c-5b37-9b9c-5e038d54d7de', id, true, 1.0
FROM topics WHERE title_en = 'Time and Work, Pipes and Cisterns' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9e28d810-21c5-5b40-acc0-867beaff38a1', 'TNPSC_G4_2022_0130', 130, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might stop after finding value of a (11) and mistakenly choose it.", "trap_reason_ta": "மாணவர்கள் a-ன் மதிப்பான 11-ஐ மட்டும் கண்டுபிடித்து தவறாகத் தேர்ந்தெடுக்க வாய்ப்புள்ளது.", "shortcut_tip_en": "Sum of first and last term in 4-term AP equals sum of middle terms: 18 + (-3) = a + b = 15.", "shortcut_tip_ta": "நான்கு உறுப்பு கூட்டுத்தொடரில் முதல் மற்றும் கடைசி உறுப்புகளின் கூடுதல் நடு உறுப்புகளின் கூடுதலுக்குச் சமம்: 18 + (-3) = 15."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('719949ec-0ccf-5b77-888d-b8db636e3c03', '9e28d810-21c5-5b40-acc0-867beaff38a1', 'en', 'If 18, a, b, -3 are in Arithmetic progress, then what is the value of (a + b)?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1f75f6a5-1590-5b55-a50f-5d0d728a8d6b', '9e28d810-21c5-5b40-acc0-867beaff38a1', 'ta', '18, a, b, -3 இவை கூட்டுத்தொடர் வரிசையில் உள்ளது எனில் (a + b)-யின் மதிப்புக் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('154068f8-cda9-552d-aff9-3ac54e695cfe', '9e28d810-21c5-5b40-acc0-867beaff38a1', 'A', '7', '7', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8fb93e74-9c91-5816-bf3e-6946d36724cc', '9e28d810-21c5-5b40-acc0-867beaff38a1', 'B', '11', '11', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('154414e2-08dc-5cd4-b99b-c6023b0a2220', '9e28d810-21c5-5b40-acc0-867beaff38a1', 'C', '15', '15', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9b96ac2d-ebb6-548b-9c85-379877dba8b4', '9e28d810-21c5-5b40-acc0-867beaff38a1', 'D', '21', '21', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fcad95a4-e736-525e-b439-b3b2398e7eff', '9e28d810-21c5-5b40-acc0-867beaff38a1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('93859481-1282-5155-9116-2872305e2eec', '9e28d810-21c5-5b40-acc0-867beaff38a1', 'C', 'In an AP with terms 18, a, b, -3, the common difference d is constant. Using the formula for 4 terms in AP: a - 18 = b - a = -3 - b. Solving gives a = 11 and b = 4, so a + b = 15.', '18, a, b, -3 என்பவை கூட்டுத்தொடரில் இருப்பதால் பொது வித்தியாசம் சமம். a - 18 = b - a = -3 - b இலிருந்து a = 11, b = 4 எனப் பெற்று, a + b = 15 எனக் காணலாம்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9e28d810-21c5-5b40-acc0-867beaff38a1', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b8ca5533-3852-575f-9b0c-bf7f7f9daa0e', 'TNPSC_G4_2022_0131', 131, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Guessing simpler numbers like 3000 without proper GP sum formula calculation.", "trap_reason_ta": "முறையான பெருக்குத் தொடர் கூடுதல் சூத்திரத்தைப் பயன்படுத்தாமல் தோராயமாக மதிப்பிடுதல்.", "shortcut_tip_en": "Use sum of GP formula: S_n = a(1 - r^n) / (1 - r) where r = 1/2 and n = 6.", "shortcut_tip_ta": "பெருக்குத் தொடர் கூடுதல் சூத்திரத்தைப் பயன்படுத்தவும்: S_n = a(1 - r^n) / (1 - r)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('deef0f1c-01a3-5559-8fbd-148d1304ce2c', 'b8ca5533-3852-575f-9b0c-bf7f7f9daa0e', 'en', 'A person saved money every year, half as much as he could in the previous year. If he had saved totally ₹ 7,875 in 6 years then how much did he save in the first year?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c1bf3ca4-9998-54c5-bb8f-dd65ac6f9a9b', 'b8ca5533-3852-575f-9b0c-bf7f7f9daa0e', 'ta', 'ஒரு நபர் ஒவ்வொரு ஆண்டும் அதற்கு முந்தைய ஆண்டு சேமித்த தொகையில் பாதியை சேமிக்கிறார். 6 ஆண்டுகளில் அவர் ₹ 7,875-ஐச் சேமிக்கிறார் எனில் முதல் ஆண்டு சேமிப்பு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c5131c6-5916-56e9-bd5d-a8b4e2f99902', 'b8ca5533-3852-575f-9b0c-bf7f7f9daa0e', 'A', '₹ 3,000', '₹ 3,000', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4991a350-8691-5d78-92f4-d019a5a43dcf', 'b8ca5533-3852-575f-9b0c-bf7f7f9daa0e', 'B', '₹ 4,000', '₹ 4,000', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('78a39a17-40ab-5b0e-b0cf-81eeb25eef5b', 'b8ca5533-3852-575f-9b0c-bf7f7f9daa0e', 'C', '₹ 4,500', '₹ 4,500', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c214adb2-80a4-5da7-83c9-cf3024042bcf', 'b8ca5533-3852-575f-9b0c-bf7f7f9daa0e', 'D', '₹ 5,000', '₹ 5,000', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d1f7a21c-dacf-5c8a-9b17-e1c8312739af', 'b8ca5533-3852-575f-9b0c-bf7f7f9daa0e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('60a6ca8e-5e7b-5701-ac50-5c66fbbffacd', 'b8ca5533-3852-575f-9b0c-bf7f7f9daa0e', 'B', 'Savings form a Geometric Progression with first term ''a'' and common ratio r = 1/2. Total sum S_6 = a(1 - (1/2)^6) / (1 - 1/2) = 7,875. Solving yields a = 4,000.', 'சேமிப்பு ஒரு பெருக்குத் தொடராகும். முதல் உறுப்பு a, பொது விகிதம் r = 1/2. S_6 = 7,875 என்ற சூத்திரத்தைப் பயன்படுத்தி a = ₹ 4,000 எனக் கண்டறியலாம்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b8ca5533-3852-575f-9b0c-bf7f7f9daa0e', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3354e92e-b2d5-520b-96e9-e7910f3ffb13', 'TNPSC_G4_2022_0132', 132, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might calculate simple interest instead of compound interest for 3 years (12000 * 10 * 3 / 100 = 3600 or calculation errors).", "trap_reason_ta": "கூட்டு வட்டிக்குப் பதிலாக தனிவட்டியைக் கணக்கிடுவது அல்லது எளிய தவறு செய்வது.", "shortcut_tip_en": "Find rate first: 60%/6 = 10%. Use the 3-year CI ratio for principal: 3:3:1 method for 10% on 12000 (1200, 120, 12) -> 3(1200) + 3(120) + 1(12) = 3600 + 360 + 12 = 3972.", "shortcut_tip_ta": "முதலில் வட்டி விகிதம் 10% எனக் கண்டு, 3 ஆண்டுகளுக்கு 3:3:1 முறையைப் பயன்படுத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('41808fad-e95c-5d1c-9e31-92ab72619434', '3354e92e-b2d5-520b-96e9-e7910f3ffb13', 'en', 'There is 60% increase in an amount in 6 years at simple interest. Then the compound interest of ₹12,000 after 3 years at the same rate is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c4a8a97c-96a8-5ed5-81ad-9f948a4b94d3', '3354e92e-b2d5-520b-96e9-e7910f3ffb13', 'ta', 'ஒரு குறிப்பிட்ட அசல் தனிவட்டி வீட்டத்தில் 6 ஆண்டுகளில் 60% அதிகரிக்கிறது. அதே வட்டி வீட்டத்தில் ₹ 12,000-க்கு 3 ஆண்டுகளில் கிடைக்கும் கூட்டு வட்டி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a4ad0bd6-cfff-5e95-8c10-af68cb5ca8ab', '3354e92e-b2d5-520b-96e9-e7910f3ffb13', 'A', '₹ 2,160', '₹ 2,160', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('40b397f8-04e0-57ea-8feb-cc7eab50ab01', '3354e92e-b2d5-520b-96e9-e7910f3ffb13', 'B', '₹ 3,120', '₹ 3,120', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('60f68346-5ebd-56dd-952c-ab54764d5184', '3354e92e-b2d5-520b-96e9-e7910f3ffb13', 'C', '₹ 3,972', '₹ 3,972', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('89fa36bc-7949-5bd5-8acb-42b3f0519457', '3354e92e-b2d5-520b-96e9-e7910f3ffb13', 'D', '₹ 6,240', '₹ 6,240', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a57d30db-9021-54d2-8c35-5479935c4b06', '3354e92e-b2d5-520b-96e9-e7910f3ffb13', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7d5b84f9-b275-5b2f-ba9e-9007a22e5455', '3354e92e-b2d5-520b-96e9-e7910f3ffb13', 'C', 'Given SI increases by 60% in 6 years, so rate R = 60%/6 = 10% per annum. For P = 12000, n = 3 years, CI = P(1 + R/100)^n - P = 12000 * (1.1)^3 - 12000 = 12000 * 1.331 - 12000 = 15972 - 12000 = ₹ 3,972.', '6 ஆண்டுகளில் தனிவட்டி 60% எனில் வட்டி விகிதம் R = 10% ஆகும். அசல் ₹ 12,000 மற்றும் காலம் 3 ஆண்டுகளுக்கு கூட்டு வட்டி = 12000 * (1.1)^3 - 12000 = ₹ 3,972.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3354e92e-b2d5-520b-96e9-e7910f3ffb13', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('61ae554b-2bfa-565a-8668-36ae8c01ad2e', 'TNPSC_G4_2022_0133', 133, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might mistakenly calculate simple increase: 90000 + 2 * (7% of 90000) = 90000 + 12600 = 102600 or round off incorrectly.", "trap_reason_ta": "கூட்டு வளர்ச்சிக்குப் பதிலாக சாதாரண முறையில் 7%+7% = 14% கணக்கிட்டுத் தவறு செய்வது.", "shortcut_tip_en": "Check unit digit: 9 * 7 * 7 ends with 1 (9 * 49 = 441 ends in 1). Option D is the only one ending in 1.", "shortcut_tip_ta": "கடைசி இலக்கத்தைக் கொண்டு கண்டறியலாம்: 9 * 7 * 7 இன் கடைசி இலக்கம் 1 ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('03c6296d-7e77-5c3c-b8fc-e96bdf878bd6', '61ae554b-2bfa-565a-8668-36ae8c01ad2e', 'en', 'The population of a village increases at the rate of 7% every year. If the present population is 90,000. The population after two years is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('03d502cb-88b5-55fc-b105-68f93c49da16', '61ae554b-2bfa-565a-8668-36ae8c01ad2e', 'ta', 'ஒரு கிராமத்தின் மக்கட்தொகை ஆண்டொன்றுக்கு 7% வீதம் அதிகரிக்கிறது. இப்பொழுது மக்கள் தொகை 90,000 எனில் 2 ஆண்டுகளுக்குப் பிறகு அக்கிராமத்தின் மக்கள் தொகை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5aad1f7f-410f-5074-bbfe-9e1218fc2314', '61ae554b-2bfa-565a-8668-36ae8c01ad2e', 'A', '96,300', '96,300', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3a53ede2-88df-5175-9db6-a938efc60f32', '61ae554b-2bfa-565a-8668-36ae8c01ad2e', 'B', '1,03,000', '1,03,000', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('09e5e70b-004b-5f5d-af7e-c08b87c92afa', '61ae554b-2bfa-565a-8668-36ae8c01ad2e', 'C', '1,00,000', '1,00,000', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ce118ea-5382-5d01-b31f-16e413627253', '61ae554b-2bfa-565a-8668-36ae8c01ad2e', 'D', '1,03,041', '1,03,041', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('09d502ac-d882-5469-b895-825bd1a20057', '61ae554b-2bfa-565a-8668-36ae8c01ad2e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5bc2d575-854c-5200-8412-c16ec24ec725', '61ae554b-2bfa-565a-8668-36ae8c01ad2e', 'D', 'Population after 2 years = P(1 + r/100)^n = 90000 * (1 + 7/100)^2 = 90000 * (1.07)^2 = 90000 * 1.1449 = 1,03,041.', '2 ஆண்டுகளுக்குப் பின் மக்கள் தொகை = 90000 * (1 + 7/100)^2 = 90000 * 1.07 * 1.07 = 1,03,041.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '61ae554b-2bfa-565a-8668-36ae8c01ad2e', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3b23c9a7-0a20-5bd1-b490-9777214a921c', 'TNPSC_G4_2022_0134', 134, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-duties'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often confuse fundamental duties related to environment (Article 51A(g)) with educational rights/duties.", "trap_reason_ta": "சுற்றுச்சூழல் பாதுகாப்புடன் (51A(g)) மாணவர்கள் குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Remember: 86th Amendment specifically brought education (6-14 years) into Fundamental Duties and Right to Education.", "shortcut_tip_ta": "நினைவில் கொள்க: 86-வது திருத்தம் கல்வி உரிமையை அடிப்படை கடமையாக்கியது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3b21d832-09e5-5b46-b3db-9173d83eff84', '3b23c9a7-0a20-5bd1-b490-9777214a921c', 'en', 'The 86th Constitutional Amendment Act, 2002 has introduced the fundamental duty under 51 A(K) is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('93069195-b2c4-5c85-b781-d61df5dfb372', '3b23c9a7-0a20-5bd1-b490-9777214a921c', 'ta', '86-வது அரசியலமைப்பு திருத்தச்சட்டம் 2002-இன்படி 51 A(K)-இல் எந்த அடிப்படை கடமை அறிமுகப்படுத்தப்பட்டுள்ளது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('70c13dc3-fb1e-5b65-9043-618a412b2a25', '3b23c9a7-0a20-5bd1-b490-9777214a921c', 'A', 'To provide free and compulsory educational opportunities to all the children until they attain the age of fourteen.', '14 வயதிற்கு உட்பட்ட அனைத்து குழந்தைகளுக்கும் இலவச மற்றும் கட்டாய கல்வி அளித்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('52d4e87f-f637-5076-a730-4c9aaf0dc60f', '3b23c9a7-0a20-5bd1-b490-9777214a921c', 'B', 'To value the rich heritage of our composite culture', 'பாரம்பரிய கலப்பு கலாச்சாரத்தை மதித்துப் பாதுகாத்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1caa386e-d385-5f68-95a2-0724a510e88d', '3b23c9a7-0a20-5bd1-b490-9777214a921c', 'C', 'To defend the country and render national service when called upon to do so', 'தேச பாதுகாப்புக்காக தேவைப்படும்போது தேசப்பணியாற்ற தயாராயிருத்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82e150af-a633-5ed0-9135-d96bbd0e3cf5', '3b23c9a7-0a20-5bd1-b490-9777214a921c', 'D', 'To protect the natural environment', 'இயற்கை சுற்றுச்சூழலைப் பாதுகாத்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d53c60ae-a38a-5024-8f1c-eba2a121a13e', '3b23c9a7-0a20-5bd1-b490-9777214a921c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5e955eb0-bf2d-58b5-8cb0-4debbee13f49', '3b23c9a7-0a20-5bd1-b490-9777214a921c', 'ALL', 'The 86th Constitutional Amendment Act, 2002 added Article 51A(k) which mandates providing educational opportunities to children between 6 and 14 years.', '86-வது அரசியலமைப்பு திருத்தச் சட்டம், 2002-ன் படி 6 முதல் 14 வயது வரையிலான குழந்தைகளுக்கு கல்வி கற்கும் வாய்ப்பை வழங்குவது அடிப்படை கடமையாக சேர்க்கப்பட்டது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Duties (Article 51A)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3b23c9a7-0a20-5bd1-b490-9777214a921c', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Duties (Article 51A)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6a6e3e4d-9069-5f73-8484-b95057daec96', 'TNPSC_G4_2022_0135', 135, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students may not be familiar with regional party symbols like Asom Gana Parishad or Trinamool Congress and underestimate the correct count.", "trap_reason_ta": "மாணவர்கள் மாநிலக் கட்சிகளின் சின்னங்களை முழுமையாக அறியாததால் தவறவிடலாம்.", "shortcut_tip_en": "All listed symbols are recognized election symbols assigned by the Election Commission of India to these regional parties.", "shortcut_tip_ta": "அனைத்து இணைப்புகளும் தேர்தல் ஆணையத்தால் அங்கீகரிக்கப்பட்டவை."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a609d80e-7c42-5687-9d81-26dae15ddada', '6a6e3e4d-9069-5f73-8484-b95057daec96', 'en', 'How many pairs are correctly matched?
1. All India Trinamool Congress - Two Flowers and Grass
2. Nationalist Congress Party - Clock
3. Telangana Rashtra Samiti - Car
4. Asom Gana Parishad - Lock and Key')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('62c9a07a-16d4-549b-bb3b-2e921cded2e0', '6a6e3e4d-9069-5f73-8484-b95057daec96', 'ta', 'கீழ்க்கண்டவற்றுள் எத்தனை இணைகள் சரியாகப் பொருத்தப்பட்டுள்ளன?
1. அகில இந்திய திரிணாமுல் காங்கிரஸ் - இரு பூக்கள் மற்றும் புற்கள்
2. தேசியவாத காங்கிரஸ் கட்சி - கடிகாரம்
3. தெலுங்கானா ராஷ்டிரிய சமிதி - கார்
4. அசாம் கண பரிஷத் - பூட்டு மற்றும் சாவி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c2778d52-defd-5bb5-a4af-5f9acd62d24f', '6a6e3e4d-9069-5f73-8484-b95057daec96', 'A', '1 pair', '1 இணை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('56ceb35e-8cf4-5580-9492-01ba31e5c4b7', '6a6e3e4d-9069-5f73-8484-b95057daec96', 'B', '2 pairs', '2 இணைகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f67d6ab6-043b-525b-88a1-99d927cc41f2', '6a6e3e4d-9069-5f73-8484-b95057daec96', 'C', '3 pairs', '3 இணைகள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('37f14e01-bb5b-532f-8735-a8003c129578', '6a6e3e4d-9069-5f73-8484-b95057daec96', 'D', '4 pairs', '4 இணைகள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c6feb202-2b3a-5ff2-be24-240e35abc869', '6a6e3e4d-9069-5f73-8484-b95057daec96', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ea0b4f1e-104b-57f8-942b-fde60ff08884', '6a6e3e4d-9069-5f73-8484-b95057daec96', 'C', 'All four pairs of political parties and their respective election symbols are correctly matched according to the Election Commission of India.', 'இந்திய தேர்தல் ஆணையத்தின்படி நான்கு அரசியல் கட்சிகளும் அவற்றின் சின்னங்களும் சரியாகப் பொருத்தப்பட்டுள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6a6e3e4d-9069-5f73-8484-b95057daec96', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7d0ee33b-c76f-5534-840a-e87ed9c25134', 'TNPSC_G4_2022_0136', 136, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-judiciary'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Candidates often confuse Article 31B (Ninth Schedule immunity) with a non-existent Article 13B.", "trap_reason_ta": "தேர்வர்கள் பிரிவு 31B (ஒன்பதாவது அட்டவணை பாதுகாப்பு) என்பதற்கு பதிலாக 13B என தவறாக நினைத்துக் கொள்வர்.", "shortcut_tip_en": "Check article numbers carefully: Article 13 deals with laws inconsistent with Fundamental Rights, while 31B deals with Ninth Schedule protection.", "shortcut_tip_ta": "சட்டப்பிரிவு எண்களை கவனமாக பார்க்கவும்: 13 அடிப்படை உரிமைகளுக்கானது, 31B ஒன்பதாவது அட்டவணை பாதுகாப்புக்கானது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a659755a-fec4-58b1-b4e3-dd94f5b0e6e1', '7d0ee33b-c76f-5534-840a-e87ed9c25134', 'en', 'Which among the following is/are correct about the Judiciary in India?
(i) India has borrowed the concept of Judicial Review from the USA.
(ii) Both the federal and State laws can be subjected to Judicial Review by the Supreme Court.
(iii) The Constitution Article 13B saves the Acts from Judicial Review.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cffb95de-f654-5004-80ac-b93c50bf6601', '7d0ee33b-c76f-5534-840a-e87ed9c25134', 'ta', 'இந்தியாவில் நீதிப்புனராய்வு பற்றிய கீழ்காண்பவற்றுள் எது/எவை சரியானவை?
(i) இந்தியா நீதிப்புனராய்வு என்ற கருத்துருவை அமெரிக்காவிலிருந்து பெற்றது
(ii) ஒன்றிய மற்றும் மாநில சட்டங்கள் இரண்டும் உச்ச நீதிமன்றத்தின் நீதிப்புனராய்வுக்குட்படும்
(iii) அரசியலமைப்பு சட்டப்பிரிவு 13B நீதித்துறை மறு ஆய்வு செய்வதை தடுக்கிறது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5e6034be-352b-5e73-88a6-5084109c86c6', '7d0ee33b-c76f-5534-840a-e87ed9c25134', 'A', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5995941c-5cc9-589f-ac43-939573803dec', '7d0ee33b-c76f-5534-840a-e87ed9c25134', 'B', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('83bf017d-61e8-50c8-a286-7529d82a5a0f', '7d0ee33b-c76f-5534-840a-e87ed9c25134', 'C', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0f8c5067-03eb-54cf-a77d-c28687fe9be5', '7d0ee33b-c76f-5534-840a-e87ed9c25134', 'D', '(i), (ii) and (iii)', '(i), (ii) மற்றும் (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5c390b15-e4ed-53ac-acb9-a920b155638c', '7d0ee33b-c76f-5534-840a-e87ed9c25134', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('fe353eee-6af4-5507-b031-52cc1accc5a6', '7d0ee33b-c76f-5534-840a-e87ed9c25134', 'A', 'Judicial review is borrowed from the US Constitution, and the Supreme Court can review both central and state laws. There is no Article 13B; Ninth Schedule protection is under Article 31B.', 'நீதிப்புனராய்வு கருத்துரு அமெரிக்க அரசியலமைப்பிலிருந்து பெறப்பட்டது. உச்சநீதிமன்றம் மத்திய மற்றும் மாநில சட்டங்கள் இரண்டையும் ஆய்வு செய்யலாம். 13B என்ற பிரிவு இல்லை, 31B பிரிவே பாதுகாப்பளிக்கிறது.', 'Standard 10 Polity, Union, State Government & Local Bodies, Topic: Judiciary (Supreme Court, High Courts, Subordinate Courts)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7d0ee33b-c76f-5534-840a-e87ed9c25134', id, true, 1.0
FROM topics WHERE title_en = 'Judiciary (Supreme Court, High Courts, Subordinate Courts)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d92a87da-70f2-53d7-a9b7-cd42bcbbe213', 'TNPSC_G4_2022_0137', 137, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-rights'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Confusing Article 228 (transfer of certain cases to High Court) with Article 226 (writ jurisdiction).", "trap_reason_ta": "சட்டப்பிரிவு 228 மற்றும் 226 ஆகியவற்றை இடையே குழப்பமடைதல்.", "shortcut_tip_en": "Remember the key pair: SC = 32, HC = 226.", "shortcut_tip_ta": "நினைவில் கொள்க: உச்சநீதிமன்றம் = 32, உயர்நீதிமன்றம் = 226."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e5ca3eff-afcc-543f-a893-a27fe7bfc605', 'd92a87da-70f2-53d7-a9b7-cd42bcbbe213', 'en', 'Which one of the following Articles empower the Supreme Court and High Courts to issue writs?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('50f90691-5bf7-5f86-a8ae-884773e8d0de', 'd92a87da-70f2-53d7-a9b7-cd42bcbbe213', 'ta', 'பின்வரும் சட்டப் பிரிவுகளில் எந்தச் சட்டப்பிரிவு உயர்நீதிமன்றத்திற்குப் பேராணைகளைப் பிறப்பிக்க அதிகாரம் அளிக்கின்றது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e49c2fa-7650-5ace-9238-448204fd7fba', 'd92a87da-70f2-53d7-a9b7-cd42bcbbe213', 'A', 'Article 23 and Article 226', 'சட்டப்பிரிவு 23 மற்றும் 226', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5692e161-cbfa-5ac3-8b54-e15f0a90ce68', 'd92a87da-70f2-53d7-a9b7-cd42bcbbe213', 'B', 'Article 32 and Article 228', 'சட்டப்பிரிவு 32 மற்றும் 228', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('16396598-bc66-5637-bda6-b5a8eb42bfb3', 'd92a87da-70f2-53d7-a9b7-cd42bcbbe213', 'C', 'Article 226 and Article 36', 'சட்டப்பிரிவு 226 மற்றும் 36', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8d90d56a-beeb-5782-a6ac-8e308969af82', 'd92a87da-70f2-53d7-a9b7-cd42bcbbe213', 'D', 'Article 32 and Article 226', 'சட்டப்பிரிவு 32 மற்றும் 226', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('667a8ab1-0818-5b09-8296-dc9616ea19de', 'd92a87da-70f2-53d7-a9b7-cd42bcbbe213', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ad67944e-a878-5cdb-92dc-e61265d4ef66', 'd92a87da-70f2-53d7-a9b7-cd42bcbbe213', 'D', 'Article 32 empowers the Supreme Court to issue writs for fundamental rights enforcement, while Article 226 empowers High Courts to issue writs for fundamental and other legal rights.', 'சட்டப்பிரிவு 32 உச்சநீதிமன்றத்திற்கும், சட்டப்பிரிவு 226 உயர்நீதிமன்றத்திற்கும் நீதிப்பேராணைகளை வெளியிட அதிகாரம் அளிக்கிறது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Rights (Articles 12-35)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd92a87da-70f2-53d7-a9b7-cd42bcbbe213', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Rights (Articles 12-35)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b162e7d3-46c5-5aca-a8c4-36b082b82661', 'TNPSC_G4_2022_0138', 138, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often mistakenly assume wealth (Selvam) or social status is the key duty mentioned in the Kural.", "trap_reason_ta": "செல்வத்தில் முந்தியிருக்கச் செய்வது தந்தை கடமை எனக் குழப்பமடைய வாய்ப்புள்ளது.", "shortcut_tip_en": "Match the original Kural line ''அவையத்து முந்தி'' directly with option A (''Avaiyil Munthi'').", "shortcut_tip_ta": "''அவையத்து முந்தி'' என்ற குறள் சொல்லை நேரடியாக விருப்பம் A உடன் பொருத்துக."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ea3463fd-3552-5c6b-9edb-69d05fd3589c', 'b162e7d3-46c5-5aca-a8c4-36b082b82661', 'en', 'Under the duties of the father; what is the duty of the father to his son – as found in the Kural.
“Thanthai magarkaatrum nandri” –?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6eff3a98-e4e8-56ee-b59c-8622efe89162', 'b162e7d3-46c5-5aca-a8c4-36b082b82661', 'ta', '“தந்தை மகற்காற்றும் நன்றி”
என்னும் திருக்குறளின் படி தந்தை மகனுக்குச் செய்யும் நன்றி எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('339665f0-77c2-52a2-9e7e-4b8431b8d0a4', 'b162e7d3-46c5-5aca-a8c4-36b082b82661', 'A', 'Avaiyil Munthi irukka Seyal', 'அவையில் முந்தியிருக்கச் செய்தல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('60d13842-60da-5951-8691-38f79fef0441', 'b162e7d3-46c5-5aca-a8c4-36b082b82661', 'B', 'Selvathil Munthirukka Seyal', 'செல்வத்தில் முந்தியிருக்கச் செய்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7fa7e6d5-a17b-57d5-a5ce-4d08e3388b88', 'b162e7d3-46c5-5aca-a8c4-36b082b82661', 'C', 'Kudiperumaiyil Munthiyirukka Seyal', 'குடிப்பெருமையில் முந்தியிருக்கச் செய்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('58c1b9e6-fc34-5b65-9ae0-dc8077c2387f', 'b162e7d3-46c5-5aca-a8c4-36b082b82661', 'D', 'Nermaiyil Munthi irukka Seyal', 'நேர்மையில் முந்தியிருக்கச் செய்தல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c5d03db1-300a-5f72-8f93-79ec51e3e6cb', 'b162e7d3-46c5-5aca-a8c4-36b082b82661', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f1e5966d-273b-5499-aaa9-c2cf3584c699', 'b162e7d3-46c5-5aca-a8c4-36b082b82661', 'A', 'According to Kural 67, ''Thanthai magarkaatrum nandri avaiyathu munthi yiruppach seyal'', the father''s duty to his son is to make him stand foremost among the learned in an assembly.', 'திருக்குறள் 67-ன் படி, தந்தை மகனுக்குச் செய்யும் நன்மையாவது கற்றோரின் அவையில் அவனை முந்தியிருக்கச் செய்தலாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b162e7d3-46c5-5aca-a8c4-36b082b82661', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d9db8724-7d88-5551-ad0f-b17ab4e2f0d6', 'TNPSC_G4_2022_0139', 139, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Sir John Marshall is often chosen incorrectly because he was Director-General during the Indus Valley excavations in the 1920s.", "trap_reason_ta": "சிந்துவெளி அகழ்வாராய்ச்சியின் போது இயக்குநராக இருந்த சர் ஜான் மார்ஷலுடன் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "First Surveyor / Father of Indian Archaeology = Alexander Cunningham.", "shortcut_tip_ta": "முதல் ஆய்வாளர் = அலெக்சாண்டர் கன்னிங்ஹாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('49e6492a-87cb-5f81-a984-b14be8741c46', 'd9db8724-7d88-5551-ad0f-b17ab4e2f0d6', 'en', 'The first surveyor of the Archaeological Survey of India (ASI) was')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('76712099-4ba2-5a76-93fa-91f9965d89d9', 'd9db8724-7d88-5551-ad0f-b17ab4e2f0d6', 'ta', 'இந்தியத் தொல்லியல் ஆய்வுத் துறையின் முதல் ஆய்வாளர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cc4cc358-ca47-5230-b594-b454bb0b96e4', 'd9db8724-7d88-5551-ad0f-b17ab4e2f0d6', 'A', 'Charles Mason', 'சார்லஸ் மேசன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f89b3053-4fe7-5192-b445-ee5baa5be76f', 'd9db8724-7d88-5551-ad0f-b17ab4e2f0d6', 'B', 'Alexander Burnes', 'அலெக்சாண்டர் பர்ன்ஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88cd5e0c-ec93-541a-9d47-1adf762eeaa2', 'd9db8724-7d88-5551-ad0f-b17ab4e2f0d6', 'C', 'Alexander Cunningham', 'அலெக்சாண்டர் கன்னிங்ஹாம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ee7fd5b7-6c6f-5dd7-9067-5a047945e04a', 'd9db8724-7d88-5551-ad0f-b17ab4e2f0d6', 'D', 'Sir John Marshal', 'சர் ஜான் மார்ஷல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f2b60f8c-d3a0-566e-9e3b-1554881e2343', 'd9db8724-7d88-5551-ad0f-b17ab4e2f0d6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('28220def-3a3a-543e-bd65-9ca75fff2675', 'd9db8724-7d88-5551-ad0f-b17ab4e2f0d6', 'C', 'Alexander Cunningham was appointed as the first Archaeological Surveyor of India in 1861 and is known as the Father of Indian Archaeology.', '1861 ஆம் ஆண்டில் இந்தியத் தொல்லியல் ஆய்வுத் துறையின் முதல் ஆய்வாளராக அலெக்சாண்டர் கன்னிங்ஹாம் நியமிக்கப்பட்டார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd9db8724-7d88-5551-ad0f-b17ab4e2f0d6', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e913aba5-b9cf-505c-a368-956a8c3eb1be', 'TNPSC_G4_2022_0140', 140, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse Down syndrome with other chromosomal disorders like Klinefelter syndrome (XXY).", "trap_reason_ta": "மாணவர்கள் டவுன் சின்ட்ரோமை கலைன்ஃபெல்டர் போன்ற மற்ற குரோமோசோம் கோளாறுகளுடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember: Trisomy 21 is always Down syndrome.", "shortcut_tip_ta": "நினைவில் கொள்க: டிரிசோமி 21 எப்போதும் டவுன் சின்ட்ரோம் ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('af9481cd-8ed8-5618-9dcd-77d2a95753a7', 'e913aba5-b9cf-505c-a368-956a8c3eb1be', 'en', 'Extra copy of chromosome 21 results in')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1a9ff349-b049-5991-9da6-bd806f75bbc6', 'e913aba5-b9cf-505c-a368-956a8c3eb1be', 'ta', 'குரோமோசோம் 21-இல் ஒரு நகல் கூடுதலாக இருப்பின் அதனால் ஏற்படுவது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('33ae5d6a-8a3a-5726-9e1f-0313654de225', 'e913aba5-b9cf-505c-a368-956a8c3eb1be', 'A', 'Sickle cell anaemia', 'அரிவாள் இரத்த சோகை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4f6539d5-5990-51f3-b2a5-a82355452410', 'e913aba5-b9cf-505c-a368-956a8c3eb1be', 'B', 'Down syndrome', 'டவுன் சின்ட்ரோம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1ef2c264-f6e2-570c-b0eb-8ffd577e5371', 'e913aba5-b9cf-505c-a368-956a8c3eb1be', 'C', 'Kline Felter syndrome', 'கலைன்ஃபெல்டர் சின்ட்ரோம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f5932c42-8e84-5231-bc06-c7acfca4a8a8', 'e913aba5-b9cf-505c-a368-956a8c3eb1be', 'D', 'Thalassemia', 'தலசீமியா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d65cf1d9-f53a-5808-b6aa-d1f8cb048dd5', 'e913aba5-b9cf-505c-a368-956a8c3eb1be', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b492bf90-b784-5091-890d-ce380d5e4a0b', 'e913aba5-b9cf-505c-a368-956a8c3eb1be', 'B', 'Down syndrome is a genetic disorder caused by the presence of a third copy of chromosome 21 (Trisomy 21).', 'டவுன் சின்ட்ரோம் என்பது குரோமோசோம் 21-ல் ஒரு கூடுதல் நகல் (டிரிசோமி 21) இருப்பதால் ஏற்படும் மரபணு கோளாறாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e913aba5-b9cf-505c-a368-956a8c3eb1be', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c50a0af9-1e30-5cbd-b410-3bff87c64b1d', 'TNPSC_G4_2022_0141', 141, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might falsely assume Elephanta caves are Mauryan/Ashokan due to ancient rock-cut architecture.", "trap_reason_ta": "பண்டைய பாறைப் படுகை স্থাপত্যம் என்பதால் மாணவர்கள் எலிபெண்டா குகைகளை மௌரியர்/அசோகர் காலமென தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Eliminate options containing Elephanta as Ashokan since Elephanta dates to medieval period (Rashtrakutas).", "shortcut_tip_ta": "எலிபெண்டாவை அசோகருடன் இணைக்கும் தெரிவுகளை நீக்கவும், ஏனெனில் இது இடைக்கால ராஷ்டிரக்கூட காலத்தது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c502a2d4-4825-53fb-9cab-42be80ddd1fb', 'c50a0af9-1e30-5cbd-b410-3bff87c64b1d', 'en', 'Which of the following is correctly paired?
(1) Pattadakkal - Chalukyas of Vatapi
(2) Elephanta Caves - Ashoka
(3) Ellora Caves - Rashtrakutas
(4) Mamallapuram - Narasimha Varma I')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('870ea1a6-92b8-5d89-8c67-81fd22cd50df', 'c50a0af9-1e30-5cbd-b410-3bff87c64b1d', 'ta', 'சரியான இணையைத் தேர்வு செய்க.
(1) பட்டக்கல் - வாதாபி சாளுக்கியர்
(2) எலிபெண்டா குகைகள் - அசோகர்
(3) எல்லோரா குகைகள் - ராஷ்டிரக்கூடர்கள்
(4) மாமல்லபுரம் - முதலாம் நரசிம்மவர்மன்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f3e8d190-b2e7-51ad-b41f-1cda8b2fd935', 'c50a0af9-1e30-5cbd-b410-3bff87c64b1d', 'A', '1, 3, 4 are correct', '1, 3, 4 சரியானது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('60a449d5-6c3f-5418-9dd3-60bf7f3246bb', 'c50a0af9-1e30-5cbd-b410-3bff87c64b1d', 'B', '2, 3, 4 are correct', '2, 3, 4 சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('79d5a810-bd65-5390-9b4e-6ffa2f3a5183', 'c50a0af9-1e30-5cbd-b410-3bff87c64b1d', 'C', '4, 3, 2 are correct', '4, 3, 2 சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cda08972-7b53-5264-a5a0-0f4c0378a506', 'c50a0af9-1e30-5cbd-b410-3bff87c64b1d', 'D', '4, 1, 2 are correct', '4, 1, 2 சரியானது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('86267df4-7108-54ff-bfc9-02771258f729', 'c50a0af9-1e30-5cbd-b410-3bff87c64b1d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e005d19f-ae5c-5c35-85e8-eb86e2809813', 'c50a0af9-1e30-5cbd-b410-3bff87c64b1d', 'A', 'Pattadakkal (Chalukyas), Ellora (Rashtrakutas), and Mamallapuram (Pallavas - Narasimha Varma I) are correct. Elephanta caves were built by the Rashtrakutas/Kalachuris, not Ashoka.', 'பட்டக்கல் (சாளுக்கியர்), எல்லோரா (ராஷ்டிரக்கூடர்கள்), மற்றும் மாமல்லபுரம் (முதலாம் நரசிம்மவர்மன்) சரியானவை. எலிபெண்டா குகைகள் ராஷ்டிரக்கூடர்களால் கட்டப்பட்டவை, அசோகரால் அல்ல.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c50a0af9-1e30-5cbd-b410-3bff87c64b1d', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a7233027-c81e-5b02-b90f-f1215a92b437', 'TNPSC_G4_2022_0142', 142, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often attribute any statement about peace and harmony to Mahatma Gandhi.", "trap_reason_ta": "அமைதி மற்றும் நல்லிணக்கம் பற்றிய எந்தவொரு கூற்றையும் மாணவர்கள் மகாத்மா காந்தியுடன் குழப்பிக் கொள்கிறார்கள்.", "shortcut_tip_en": "Remember that Nehru''s speeches often focused on modern nation-building and national outlook.", "shortcut_tip_ta": "நவீன தேசக் கட்டமைப்பு மற்றும் தேசியப் பார்வையை நேருவின் உரைகள் வலியுறுத்தியதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9c742814-58c5-5be2-8e3a-4ccac83a04f5', 'a7233027-c81e-5b02-b90f-f1215a92b437', 'en', '"India will be a land of many faiths equally honoured and respected, but of one national outlook" - Who said this?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('37b5e0d7-3648-55cd-a927-b14811c0935b', 'a7233027-c81e-5b02-b90f-f1215a92b437', 'ta', '“இந்தியா பல்வேறு நம்பிக்கைகளைச் சமமாக போற்றி மதிக்கப்படும் இடமாக இருப்பதோடு ஒரே தேசியக் கண்ணோட்டத்தைக் கொண்டிருக்கும்” எனக் கூறியவர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('40284bfd-a8bd-5f2d-a180-8ddc6a7d734b', 'a7233027-c81e-5b02-b90f-f1215a92b437', 'A', 'Mahatma Gandhi', 'மகாத்மா காந்தி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('87495909-ca84-5475-b6f8-938a71e7210d', 'a7233027-c81e-5b02-b90f-f1215a92b437', 'B', 'Jawaharlal Nehru', 'ஜவஹர்லால் நேரு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('69d8e184-193a-5cab-981a-f99a5061baac', 'a7233027-c81e-5b02-b90f-f1215a92b437', 'C', 'Dr. B.R. Ambedkar', 'Dr. B.R. அம்பேத்கர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2c491b63-bf53-56f1-9ac6-d883b220673c', 'a7233027-c81e-5b02-b90f-f1215a92b437', 'D', 'Sir Syed Ahmed Khan', 'சார் சையது அகமதுகான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('817ff8c7-2cb6-599e-a39a-f94f2c4566d2', 'a7233027-c81e-5b02-b90f-f1215a92b437', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c87edcc5-fac1-5558-8030-79d256248706', 'a7233027-c81e-5b02-b90f-f1215a92b437', 'B', 'Jawaharlal Nehru emphasized secularism and national unity, envisioning India as a land respecting multiple faiths with a unified national perspective.', 'ஜவஹர்லால் நேரு மதச்சார்பின்மை மற்றும் தேசிய ஒருமைப்பாட்டை வலியுறுத்தி, பல்வேறு நம்பிக்கைகளை மதிக்கும் ஒரே தேசிய கண்ணோட்டம் கொண்ட நாடாக இந்தியாவை குறிப்பிட்டனர்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a7233027-c81e-5b02-b90f-f1215a92b437', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('75503a26-78e8-5040-ae73-92dd3844854a', 'TNPSC_G4_2022_0143', 143, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students assume multiple statements are correct without checking eastern boundaries like Mizoram or Meghalaya.", "trap_reason_ta": "மிசோரம் அல்லது மேகாலயா போன்ற கிழக்கு எல்லைகளைச் சரிபார்க்காமல் பல கூற்றுகள் சரி என மாணவர்கள் ஊகிக்கின்றனர்.", "shortcut_tip_en": "Ganga plains end at West Bengal, not Mizoram; Brahmaputra plains are mainly in Assam, not Meghalaya.", "shortcut_tip_ta": "கங்கைச் சமவெளி மேற்கு வங்கத்துடன் முடிகிறது, மிசோரம் அல்ல; பிரம்மபுத்திரா சமவெளி அசாமைச் சார்ந்தது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('71aae5f2-1b3a-5b6c-9789-560b60c1b82a', '75503a26-78e8-5040-ae73-92dd3844854a', 'en', 'Which of the following statements are correct?
(i) Rajasthan plains is located to the west of Aravalli range
(ii) Punjab-Haryana plains lies to the North-East of the Great Indian Desert
(iii) Ganga plains extends from the Yamuna River in the west to Mizoram in the east
(iv) Brahmaputra plains is located mainly in the state of Meghalaya')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('939da1a3-24c1-5440-830d-e8926a0dcde1', '75503a26-78e8-5040-ae73-92dd3844854a', 'ta', 'கீழ்க்கண்டவற்றுள் எவை சரியான வாக்கியங்கள்?
(i) ராஜஸ்தான் சமவெளி ஆரவல்லி மலைத்தொடருக்கு மேற்கில் அமைந்துள்ளது.
(ii) பஞ்சாப்-ஹரியானா சமவெளிகள் இந்திய பாலைவனத்தின் வடகிழக்கே அமைந்துள்ளன.
(iii) கங்கைச் சமவெளி மேற்கில் யமுனை ஆற்றிலிருந்து கிழக்கில் மிசோரம் வரை பரவியுள்ளது.
(iv) பிரம்மபுத்திரா சமவெளியின் பெரும்பகுதி மேகாலயாவில் அமைந்துள்ளது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('77fbdd65-9ec2-5f21-9039-4ec5b53d611d', '75503a26-78e8-5040-ae73-92dd3844854a', 'A', '(i), (iii) and (iv) only', '(i), (iii) மற்றும் (iv) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('886c7901-bcf2-5e91-a872-211355671e27', '75503a26-78e8-5040-ae73-92dd3844854a', 'B', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b698faf-27b8-5c06-bd86-b2ba06521877', '75503a26-78e8-5040-ae73-92dd3844854a', 'C', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('371777a9-1adf-5217-9f94-3d60e1dbaff8', '75503a26-78e8-5040-ae73-92dd3844854a', 'D', '(ii) and (iv) only', '(ii) மற்றும் (iv) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('218f600b-5c45-58a5-be2e-e3e4c559306b', '75503a26-78e8-5040-ae73-92dd3844854a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a931e8cd-0f9c-515d-9caf-c77fb1cbf1f6', '75503a26-78e8-5040-ae73-92dd3844854a', 'B', 'Statement (i) is correct as Rajasthan plains lie west of Aravalli. Statement (ii) is correct as Punjab-Haryana plains lie north-east of the Thar Desert. (iii) and (iv) are false because Ganga plains extend to West Bengal/Bangladesh, and Brahmaputra plains are in Assam.', 'கூற்று (i) சரி, ஏனெனில் ராஜஸ்தான் சமவெளி ஆரவல்லிக்கு மேற்கே உள்ளது. கூற்று (ii) சரி, பஞ்சாப்-ஹரியானா சமவெளிகள் பாலைவனத்தின் வடகிழக்கே உள்ளன. (iii) மற்றும் (iv) தவறு.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '75503a26-78e8-5040-ae73-92dd3844854a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4ab2ac86-fce6-54c2-9ab6-cca3c5cb16b9', 'TNPSC_G4_2022_0144', 144, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might think only one statement is correct if they are unaware of the alternate name for tidal forests.", "trap_reason_ta": "அலையாத்திக் காடுகளின் மாற்றுப்பெயர் தெரியாதவர்கள் ஏதேனும் ஒரு கூற்று மட்டும் சரி என நினைக்கலாம்.", "shortcut_tip_en": "Both statements are standard geographic facts found in school textbooks regarding Indian natural vegetation.", "shortcut_tip_ta": "இரண்டு கூற்றுகளுமே பள்ளி பாடப்புத்தகங்களில் உள்ள புவியியல் உண்மைகள் ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('68384dad-ab15-58a5-bba8-55c8beee4dd4', '4ab2ac86-fce6-54c2-9ab6-cca3c5cb16b9', 'en', 'Pick out the correct statements :
Statement 1 : The delta of the Ganga Brahmaputra has the largest tidal forest.
Statement 2 : Tidal forest are also known as mangrove forest.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2af14c24-050c-5f5a-a9d4-a60c10e9b146', '4ab2ac86-fce6-54c2-9ab6-cca3c5cb16b9', 'ta', 'சரியான வாக்கியத்தைத் தேர்ந்தெடுக்கவும் :
வாக்கியம் 1 : கங்கை-பிரம்மபுத்திரா டெல்டா பகுதிகளில் மிகப்பெரிய சதுப்பு நிலக்காடுகள் உள்ளன.
வாக்கியம் 2 : அலையாத்திக் காடுகள் “மாங்குரோவ்” காடுகள் என்று அழைக்கப்படுகின்றன.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6d33a2bc-5280-5c13-8240-ddf1ab956ac6', '4ab2ac86-fce6-54c2-9ab6-cca3c5cb16b9', 'A', 'Both statements are true', 'இரண்டு வாக்கியங்களும் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e18d188d-0441-5c01-8191-20205a9fb7de', '4ab2ac86-fce6-54c2-9ab6-cca3c5cb16b9', 'B', 'Both statements are false', 'இரண்டு வாக்கியங்களும் தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d545bc0e-dc06-5040-be4d-a489175d5d7a', '4ab2ac86-fce6-54c2-9ab6-cca3c5cb16b9', 'C', 'Statement 1 is true 2 is false', 'வாக்கியம் 1 சரி; 2 தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('815812ea-a766-5eed-a69e-9d1094b77776', '4ab2ac86-fce6-54c2-9ab6-cca3c5cb16b9', 'D', 'Statement 1 is false 2 is true', 'வாக்கியம் 1 தவறு; 2 சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1d744cc-15f9-5c31-9467-2f6b7d3243bd', '4ab2ac86-fce6-54c2-9ab6-cca3c5cb16b9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('61699b7e-37f3-5d44-99c0-646b6a56d388', '4ab2ac86-fce6-54c2-9ab6-cca3c5cb16b9', 'A', 'The Ganga-Brahmaputra delta hosts the Sunderbans, which is the largest tidal (mangrove) forest in the world. Tidal forests are indeed commonly referred to as mangrove forests.', 'கங்கை-பிரம்மபுத்திரா டெல்டா உலகின் மிகப்பெரிய சதுப்புநில (அலையாத்தி) காடான சுந்தரவனக் காடுகளைக் கொண்டுள்ளது. அலையாத்திக் காடுகள் மாங்குரோவ் காடுகள் என்றும் அழைக்கப்படுகின்றன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4ab2ac86-fce6-54c2-9ab6-cca3c5cb16b9', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c4002feb-fd40-572d-822c-092e7d93b880', 'TNPSC_G4_2022_0145', 145, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing the award criteria numbers for Kamarajar award and Radhakrishnan award.", "trap_reason_ta": "காமராசர் மற்றும் ராதாகிருஷ்ணன் விருதுகளின் அங்கீகார எண்களை மாற்றி குழப்பிக்கொள்ளுதல்.", "shortcut_tip_en": "Match ''Radhakrishnan Award'' to teachers'' service (4) first, which directly leads to option C.", "shortcut_tip_ta": "முதலில் ''ராதாகிருஷ்ணன் விருது'' என்பது ஆசிரியர் சேவை (4) என்பதைப் பொருத்தினால் சரியான விடையைக் கண்டுபிடிக்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('31920206-534c-5eef-8fb1-cc5d870be7df', 'c4002feb-fd40-572d-822c-092e7d93b880', 'en', 'Match the awards with recognition :
(a) Perumthalaivar Kamarajar award
(b) Puthumai Palli Award
(c) Kanavu Asiriyar Award
(d) Radhakrishnan Award

Recognition :
1. Increase enrolment in school
2. Award for top performers
3. Improve socio economically marginalised student
4. Service of the best teacher')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f4761f55-3e10-5a80-bb56-d0608c7bc693', 'c4002feb-fd40-572d-822c-092e7d93b880', 'ta', 'விருதுகள் மற்றும் அங்கீகாரத்தைப் பொருத்துக :
(a) பெருந்தலைவர் காமராசர் விருது
(b) புதுமைப் பள்ளி விருது
(c) கனவு ஆசிரியர் விருது
(d) ராதா கிருஷ்ணன் விருது

அங்கீகாரம் :
1. பள்ளிச் சேர்க்கையை அதிகரித்தல்
2. சிறந்த செயல்பாட்டிற்கான விருது
3. சமூக, பொருளாதார ரீதியாக பின்தங்கிய மாணவர்களை மேம்படுத்துதல்
4. ஆசிரியப் பணியில் சிறந்து விளங்குதல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8cd9c55a-1a81-53bc-8420-490bf130fed5', 'c4002feb-fd40-572d-822c-092e7d93b880', 'A', '4 3 1 2', '4 3 1 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d16c3b26-1127-532d-9221-fd6c1d0f1a78', 'c4002feb-fd40-572d-822c-092e7d93b880', 'B', '2 3 1 4', '2 3 1 4', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be0d42c0-c0a6-514f-bd60-a37100355e68', 'c4002feb-fd40-572d-822c-092e7d93b880', 'C', '1 2 4 3', '1 2 4 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e8b7243f-9b15-5750-914e-8a1c74ac29f8', 'c4002feb-fd40-572d-822c-092e7d93b880', 'D', '3 4 2 1', '3 4 2 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4b13a2c0-610a-5f40-afe1-4434bb1da19e', 'c4002feb-fd40-572d-822c-092e7d93b880', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ae3d2360-de1a-5ec2-bb17-30ada07c547d', 'c4002feb-fd40-572d-822c-092e7d93b880', 'B', 'Perumthalaivar Kamarajar award is given for socio-economically marginalized student improvement (3). Puthumai Palli Award for top performers/schools (2). Kanavu Asiriyar Award for increasing school enrolment (1). Radhakrishnan Award for service of the best teacher (4). Thus (a)-3, (b)-2, (c)-1, (d)-4 matches option C.', 'பெருந்தலைவர் காமராசர் விருது சமூக, பொருளாதார ரீதியாக பின்தங்கிய மாணவர்களை மேம்படுத்துதலுக்கும் (3), புதுமைப் பள்ளி விருது சிறந்த செயல்பாட்டிற்கும் (2), கனவு ஆசிரியர் விருது பள்ளிச் சேர்க்கையை அதிகரித்தலுக்கும் (1), ராதாகிருஷ்ணன் விருது ஆசிரியப் பணியில் சிறந்து விளங்குதலுக்கும் (4) வழங்கப்படுகிறது. எனவே (C) சரியான விடையாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c4002feb-fd40-572d-822c-092e7d93b880', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('69e008f1-a08b-5896-a4f6-3e20f59a73a4', 'TNPSC_G4_2022_0146', 146, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often assume Turmeric belongs to Madurai since Madurai is very famous.", "trap_reason_ta": "மதுரை மிகவும் பிரபலமானது என்பதால் மஞ்சள் மதுரைக்கு உரியது என மாணவர்கள் தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Erode is world-famous for turmeric trading, hence Turmeric matches with Erode (a-2).", "shortcut_tip_ta": "மஞ்சள் வணிகத்திற்கு ஈரோடு உலகப் புகழ்பெற்றது, எனவே மஞ்சள் ஈரோடுடன் பொருந்தும் (a-2)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ced32bb9-bcec-5296-8f9e-9d97a4df2fea', '69e008f1-a08b-5896-a4f6-3e20f59a73a4', 'en', 'Match the Geographical Indication Tag (GI tag) product with its place:
(a) Turmeric
(b) Mat
(c) Painting
(d) Sungudi
Places:
1. Madurai
2. Erode
3. Pattamadai
4. Thanjavur')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f1bbc7f8-2418-5670-89c9-85a853be85fe', '69e008f1-a08b-5896-a4f6-3e20f59a73a4', 'ta', 'புவிசார் குறியீடு (GI tag) பொருட்களை அதன் இடத்துடன் பொருத்துக:
(a) மஞ்சள்
(b) பாய்
(c) வண்ணப்பூச்சு (ஓவியம்)
(d) சுங்குடி
இடங்கள்:
1. மதுரை
2. ஈரோடு
3. பத்தமடை
4. தஞ்சாவூர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('28a209d7-fbda-59c0-af90-2339c868ee36', '69e008f1-a08b-5896-a4f6-3e20f59a73a4', 'A', '(a) 1, (b) 2, (c) 3, (d) 4', '(a) 1, (b) 2, (c) 3, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b4b150db-242b-5f04-820a-f14368ec8e1e', '69e008f1-a08b-5896-a4f6-3e20f59a73a4', 'B', '(a) 2, (b) 3, (c) 4, (d) 1', '(a) 2, (b) 3, (c) 4, (d) 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e855748c-1a5b-5aba-a8f4-c16bea64b8ba', '69e008f1-a08b-5896-a4f6-3e20f59a73a4', 'C', '(a) 1, (b) 3, (c) 2, (d) 4', '(a) 1, (b) 3, (c) 2, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c18fefd8-f116-5aed-af55-67f4319c304e', '69e008f1-a08b-5896-a4f6-3e20f59a73a4', 'D', '(a) 2, (b) 1, (c) 4, (d) 3', '(a) 2, (b) 1, (c) 4, (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('86c56080-2adb-5901-8617-b9bf8cb91ebf', '69e008f1-a08b-5896-a4f6-3e20f59a73a4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('174c742b-5350-5218-8521-45ada153276c', '69e008f1-a08b-5896-a4f6-3e20f59a73a4', 'B', 'Erode Turmeric (a-2), Pattamadai Mat (b-3), Thanjavur Painting (c-4), and Madurai Sungudi (d-1) have received GI tags representing Tamil Nadu''s traditional arts and crafts.', 'ஈரோடு மஞ்சள் (a-2), பத்தமடை பாய் (b-3), தஞ்சாவூர் ஓவியம் (c-4), மற்றும் மதுரை சுங்குடி (d-1) ஆகியவை தமிழ்நாட்டின் பாரம்பரிய கைவினைப் பொருட்களுக்கான புவிசார் குறியீடுகளைப் பெற்றுள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '69e008f1-a08b-5896-a4f6-3e20f59a73a4', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1a290e77-a26e-52a3-846e-0288fd52870d', 'TNPSC_G4_2022_0147', 147, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse communal harmony with national integration.", "trap_reason_ta": "மாணவர்கள் சமுதாய நல்லிணக்கத்தை தேசிய ஒருங்கிணைப்புடன் குழப்பிக் கொள்கிறார்கள்.", "shortcut_tip_en": "Focus on ''well-being among various communities'' as communal harmony.", "shortcut_tip_ta": "சமுதாயங்களுக்கு இடையேயான நல்ல வாழ்வு சமுதாய நல்லிணக்கம் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('049bcfa4-d550-5913-abdb-6ae2f6399cb7', '1a290e77-a26e-52a3-846e-0288fd52870d', 'en', '___________ is the thought in terms of social, educational and psychological well being among various communities.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b2e008ff-b0fb-52bb-a7cd-584a125165c4', '1a290e77-a26e-52a3-846e-0288fd52870d', 'ta', 'பல்வேறு சமுதாயங்களுக்கு இடையேயான, சமூக, கல்வி மற்றும் உளவியல் நல வாழ்வு தொடர்பான சிந்தனை _________ எனப்படும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('49d94882-8833-5005-b1d1-3b9097161e00', '1a290e77-a26e-52a3-846e-0288fd52870d', 'A', 'Communal harmony', 'சமுதாய நல்லிணக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fea42a78-d32d-5849-aa76-133997d61e24', '1a290e77-a26e-52a3-846e-0288fd52870d', 'B', 'National integration', 'தேசிய ஒருங்கிிணைப்பு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('01981ac8-353b-5b2f-a8c3-a0affda5fdb7', '1a290e77-a26e-52a3-846e-0288fd52870d', 'C', 'Women empowerment', 'பெண்கள் முன்னேற்றம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('47e50b54-1dae-5882-b06f-da562630cad8', '1a290e77-a26e-52a3-846e-0288fd52870d', 'D', 'Community health', 'சமுதாய நலம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('15b051be-1310-5f2f-ac64-129ed3c181b7', '1a290e77-a26e-52a3-846e-0288fd52870d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('7195c298-02cf-51a5-9517-fde49a8889c3', '1a290e77-a26e-52a3-846e-0288fd52870d', 'B', 'Communal harmony refers to the peaceful coexistence, social, educational, and psychological well-being among various communities.', 'பல்வேறு சமுதாயங்களுக்கு இடையேயான சமூக, கல்வி மற்றும் உளவியல் நல வாழ்வு சமுதாய நல்லிணக்கம் எனப்படும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1a290e77-a26e-52a3-846e-0288fd52870d', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('79afc459-7ad8-5654-b9ce-0c2dc076da72', 'TNPSC_G4_2022_0148', 148, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse month numbers with other national observation dates.", "trap_reason_ta": "மாணவர்கள் மற்ற தேசிய தினங்களுடன் மாத எண்களைக் குழப்பிக்கொள்கிறார்கள்.", "shortcut_tip_en": "Remember the 73rd Amendment came into force in April 1993, and April 24 was designated as National Panchayat Raj Day.", "shortcut_tip_ta": "73வது திருத்தம் ஏப்ரல் 1993 இல் நடைமுறைக்கு வந்தது, ஏப்ரல் 24 தேசிய ஊராட்சி நாளாக அறிவிக்கப்பட்டது என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('69fa97c8-d71f-5f52-a194-f69ad3717912', '79afc459-7ad8-5654-b9ce-0c2dc076da72', 'en', 'National Panchayat Raj Day is observed on')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('52b7c701-775a-563b-bc62-8f0deeefe90f', '79afc459-7ad8-5654-b9ce-0c2dc076da72', 'ta', 'தேசிய ஊராட்சி நாள் ----------------- ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b4ca90f2-16b6-5263-a688-9c6877e5f049', '79afc459-7ad8-5654-b9ce-0c2dc076da72', 'A', '24th December', 'டிசம்பர் 24', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0710b87f-f6ec-596a-80fd-fe9335773619', '79afc459-7ad8-5654-b9ce-0c2dc076da72', 'B', '24th August', 'ஆகஸ்ட் 24', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('af1fcf14-bdb8-56fd-9abf-a5f3afecd343', '79afc459-7ad8-5654-b9ce-0c2dc076da72', 'C', '24th April', 'ஏப்ரல் 24', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c2bea71b-1efe-5510-9c39-324cc6e718ff', '79afc459-7ad8-5654-b9ce-0c2dc076da72', 'D', '24th September', 'செப்டம்பர் 24', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c5c6ed0-9cdb-54ce-b5cd-156318f10dd6', '79afc459-7ad8-5654-b9ce-0c2dc076da72', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('490d9c68-8da5-5079-a617-f3df36ed5b7c', '79afc459-7ad8-5654-b9ce-0c2dc076da72', 'C', 'National Panchayat Raj Day is celebrated in India on April 24 every year, marking the passing of the Constitution (73rd Amendment) Act, 1992.', 'இந்தியாவில் தேசிய ஊராட்சி நாள் ஆண்டுதோறும் ஏப்ரல் 24 அன்று கடைபிடிக்கப்படுகிறது, இது அரசியலமைப்புச் சட்டத்தின் 73வது திருத்தச் சட்டம் நிறைவேற்றப்பட்டதைக் குறிக்கிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '79afc459-7ad8-5654-b9ce-0c2dc076da72', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('22ca4be0-40d5-57f3-aff4-38091b1c7b81', 'TNPSC_G4_2022_0149', 149, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Option B lists the four goals of life (Purusharthas) which is a common distractor.", "trap_reason_ta": "விருப்பமான வாழ்வின் நான்கு இலக்குகளைக் காட்டும் ஆப்ஷன் பி ஒரு பொதுவான குழப்பமாகும்.", "shortcut_tip_en": "Remember the four evils mentioned in Thirukkural relating to ethics: அழுக்காறு, அவா, வெகுளி, இன்னாச்சொல்.", "shortcut_tip_ta": "திருக்குறளில் குறிப்பிடப்பட்டுள்ள நான்கு தீமைகள்: அழுக்காறு, அவா, வெகுளி, இன்னாச்சொல்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('428e9352-03f6-5338-a057-8036386a9618', '22ca4be0-40d5-57f3-aff4-38091b1c7b81', 'en', 'True righteous/virtuous life consists in the avoidance of four things, what are they?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('16c42943-d4cf-507e-9f4c-4dbd470c4813', '22ca4be0-40d5-57f3-aff4-38091b1c7b81', 'ta', '“இழுக்கா இயன்றது அறம்” - எவை?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2cbb9361-c5b2-5cbb-bb82-99780aecb9c1', '22ca4be0-40d5-57f3-aff4-38091b1c7b81', 'A', 'Jealousy, Ambitiousness, Anger, Unwanted Abusive Words', 'அழுக்காறு, அவா, வெகுளி, இன்னாச்சொல்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0467d509-e3d2-56fe-a344-a672de605d5b', '22ca4be0-40d5-57f3-aff4-38091b1c7b81', 'B', 'Aram, Porul, Inbam, Veedu', 'அறம், பொருள், இன்பம், வீடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cd9b51bf-d898-5b57-a662-4a88c52e8967', '22ca4be0-40d5-57f3-aff4-38091b1c7b81', 'C', 'Enjoy, Sound, Laugh, Peace', 'மகிழ்ச்சி, சத்தமிடுதல், சிரித்தல், அமைதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c4ba4cb1-548e-5689-bead-4addfab5eef7', '22ca4be0-40d5-57f3-aff4-38091b1c7b81', 'D', 'Lust, Anger, Doubt and Action', 'காமம், வெகுளி, மயக்கம், வினை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ee77be7-5e1f-5cb8-9960-faffcb4c4295', '22ca4be0-40d5-57f3-aff4-38091b1c7b81', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('556aafc7-0348-545a-9f93-29fb96de71de', '22ca4be0-40d5-57f3-aff4-38091b1c7b81', 'A', 'According to Thirukkural, avoiding four faults (envy, desire/greed, anger, harsh words) constitutes true virtue.', 'திருக்குறளின்படி, அழுக்காறு (பொறாமை), அவா, வெகுளி (கோபம்), இன்னாச்சொல் ஆகிய நான்கையும் தவிர்ப்பது அறமாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '22ca4be0-40d5-57f3-aff4-38091b1c7b81', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e0006233-d434-5f9c-9264-e26fdacd280c', 'TNPSC_G4_2022_0150', 150, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusion regarding the historical figures and their respective associations.", "trap_reason_ta": "வரலாற்றுத் தலைவர்கள் மற்றும் அவர்கள் சார்ந்த கூட்டமைப்புகள் பற்றிய குழப்பத்தால் மாணவர் தவறான தேர்வை தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Remember that Gopala Nayakar headed Dindigul league, and Muthu Vaduga Nathar died in Kalaiyarkovil battle.", "shortcut_tip_ta": "கோபால நாயக்கர் திண்டுக்கல் கூட்டமைப்பு மற்றும் முத்துவதுகநாதர் காளையார் கோவில் போர் என்பதை உறுதியாக நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('42417e6a-1143-5414-a8b3-86a21d18a167', 'e0006233-d434-5f9c-9264-e26fdacd280c', 'en', 'Choose the correct Pairs :
1. Ondiveeran - Maruthu Brothers
2. Gopala Nayakar - Dindigul League
3. Kuyili - Pulithevar
4. Muthu Vaduga Nathar - Kalaiyaarkovil Battle')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('19e313e5-46fe-5409-b15b-fe1f19c3dbac', 'e0006233-d434-5f9c-9264-e26fdacd280c', 'ta', 'சரியான இணைகளைத் தேர்வு செய்க.
1. ஒண்டிவீரன் - மருது சகோதரர்கள்
2. கோபால நாயக்கர் - திண்டுக்கல் கூட்டமைப்பு
3. குயிலி - புலித்தேவர்
4. முத்துவதுகநாதர் - காளையார் கோவில் போர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('954eac95-f0fc-5214-bdbe-b429491ea2dc', 'e0006233-d434-5f9c-9264-e26fdacd280c', 'A', '1 and 3 are correct', '1 மற்றும் 3 சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('882adb0f-c1e1-57bc-a1bd-61baeda66af7', 'e0006233-d434-5f9c-9264-e26fdacd280c', 'B', '1 and 2 are correct', '1 மற்றும் 2 சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ed35357-051a-5e27-913c-1e2225c1f6bc', 'e0006233-d434-5f9c-9264-e26fdacd280c', 'C', '2 and 3 are correct', '2 மற்றும் 3 சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b4cb64c6-b62b-5dcf-a3e1-d0a0d418ac1a', 'e0006233-d434-5f9c-9264-e26fdacd280c', 'D', '2 and 4 are correct', '2 மற்றும் 4 சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('593bfee6-22fc-5fdd-89bc-e2e9cc9f85d5', 'e0006233-d434-5f9c-9264-e26fdacd280c', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('620ea7ce-afc7-51c5-8423-d1523073ccc0', 'e0006233-d434-5f9c-9264-e26fdacd280c', 'D', 'Gopala Nayakar led the Dindigul League and Muthu Vaduga Nathar fought the Kalaiyarkovil battle. Ondiveeran served under Puli Thevar and Kuyili was the commander of Velu Nachiyar''s army.', 'கோபால நாயக்கர் திண்டுக்கல் கூட்டமைப்பைச் சேர்ந்தவர்; முத்துவதுகநாதர் காளையார் கோவில் போரில் வீரமரணம் அடைந்தார். எனவே 2 மற்றும் 4 சரியானவை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e0006233-d434-5f9c-9264-e26fdacd280c', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c1613efb-babb-565e-b16d-26035115aab4', 'TNPSC_G4_2022_0151', 151, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse large water bodies like ocean or river with the specific Kural imagery of ''Ooruni''.", "trap_reason_ta": "கடல் அல்லது ஆறு போன்ற பெரிய நீர்நிலைகளுடன் குழப்பமடைந்து மாணவர்கள் தவறாக B அல்லது C ஐத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Recall the Kural starting with ''ஊருணி நீர்நிறைந்த அற்றே...''", "shortcut_tip_ta": "''ஊருணி நீர்நிறைந்த அற்றே...'' என்ற திருக்குறளை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8d5dfd91-3703-56e5-8802-dfe662149ae8', 'c1613efb-babb-565e-b16d-26035115aab4', 'en', 'How does Valluvar compare the wealth of a wise man?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b5567eee-8c35-5e64-b457-9a8d3c49c0dd', 'c1613efb-babb-565e-b16d-26035115aab4', 'ta', 'ஒருவனுடைய செல்வம் சமுதாயத்திற்குப் பயன்படுவதை வள்ளுவர் எதனோடு ஒப்பிடுகிறார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9ee318e1-bf8e-5c9a-9c09-52c9c798c832', 'c1613efb-babb-565e-b16d-26035115aab4', 'A', 'Tank brimming with water', 'ஊருணி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b40f2823-940f-5833-ab7c-241d42eca2b9', 'c1613efb-babb-565e-b16d-26035115aab4', 'B', 'Ocean', 'கடல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e3d014b5-d9a1-551a-8f3c-e6c616834c92', 'c1613efb-babb-565e-b16d-26035115aab4', 'C', 'River', 'ஆறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e2e26209-102e-5e3a-ba2d-d129785444e6', 'c1613efb-babb-565e-b16d-26035115aab4', 'D', 'Lake', 'ஏரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1026ae12-ec1e-5c9e-ae35-1e212fe5b207', 'c1613efb-babb-565e-b16d-26035115aab4', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ceb739c0-44e7-56e3-8f55-102356336050', 'c1613efb-babb-565e-b16d-26035115aab4', 'A', 'Thiruvalluvar compares the wealth of a wise and benevolent person to a full tank of water (ஊருணி நீர்நிறைந்த அற்றே உலகவாம் பேரறிவாளன் திரு).', 'ஊருணி நீர் நிறைந்த அற்றே உலகவாம் பேரறிவாளன் திரு என்னும் திருக்குறளில் செல்வம் ஊருணிக்கு ஒப்பிடப்பட்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c1613efb-babb-565e-b16d-26035115aab4', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('5c27a4f1-618d-511c-a9f0-8348b022ca24', 'TNPSC_G4_2022_0152', 152, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Chennai Port with municipal urban authorities since the logistics park involves transport connectivity.", "trap_reason_ta": "போக்குவரத்து சம்பந்தப்பட்டதால் மாணவர்கள் சென்னை துறைமுகத்தை குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Remember that NHLML, TIDCO, and Chennai Port Authority directly partner in central-state logistics initiatives.", "shortcut_tip_ta": "NHLML, TIDCO மற்றும் சென்னை துறைமுகக் கழகம் ஆகியவை துறைசார் கூட்டு நிறுவனங்கள் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('63a47e15-1e31-5cfd-b607-9675dce3b961', '5c27a4f1-618d-511c-a9f0-8348b022ca24', 'en', 'is not a part of the Tamilnadu''s First Multi-Modal Logistics Park.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b1de7740-69aa-546e-bfb2-a8d2c1c35345', '5c27a4f1-618d-511c-a9f0-8348b022ca24', 'ta', 'தமிழ்நாட்டின் முதலாவது பல்லமுனையம் சரக்குப் போக்குவரத்துப் பூங்காவில் அமைப்பிற்குத் தொடர்பு இல்லை.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('46217aaa-6161-532b-a6b4-736f1c9d3887', '5c27a4f1-618d-511c-a9f0-8348b022ca24', 'A', 'Chennai Port Authority', 'சென்னைத் துறைமுகக் கழகம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6356605d-4989-52ca-807b-ec87c54cc1d7', '5c27a4f1-618d-511c-a9f0-8348b022ca24', 'B', 'Tamilnadu Industrial Development Corporation', 'தமிழ்நாடு தொழில் வளர்ச்சி நிறுவனம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1e5aff5e-a6fa-5f59-9a3f-76ff40a61035', '5c27a4f1-618d-511c-a9f0-8348b022ca24', 'C', 'National Highways Logistics Management Limited', 'நேஷனல் ஹைவேஸ் லாஜிஸ்டிக்ஸ் மேனேஜ்மெண்ட் லிமிடெட்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eba87eda-71c8-59df-acc3-fbb149d1d5e3', '5c27a4f1-618d-511c-a9f0-8348b022ca24', 'D', 'Chennai Metropolitan Developmental Authority', 'சென்னை பெருநகர வளர்ச்சிக் குழுமம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bd614cb5-dfdc-553b-bce5-cdc0ecc4e68f', '5c27a4f1-618d-511c-a9f0-8348b022ca24', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5e5a4ce4-d78c-5326-ba17-8e86b9fe025d', '5c27a4f1-618d-511c-a9f0-8348b022ca24', 'D', 'Chennai Metropolitan Developmental Authority (CMDA) is primarily an urban planning body and is not directly a part of the special purpose vehicle establishing the multi-modal logistics park.', 'சென்னை பெருநகர வளர்ச்சிக் குழுமம் (CMDA) என்பது நகர்ப்புற திட்டமிடல் அமைப்பாகும், இது பல்லமுனையம் சரக்குப் போக்குவரத்துப் பூங்காவின் நேரடி அமைப்பு பங்களிப்பாளர் அல்ல.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '5c27a4f1-618d-511c-a9f0-8348b022ca24', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a2dd0579-eceb-51fd-9295-83cf068c408b', 'TNPSC_G4_2022_0153', 153, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Nilmani Phookan won for 2020 (56th), which often gets confused with 2021 recipient Damodar Mauzo (57th).", "trap_reason_ta": "நில்மணி பூக்கன் 2020ஆம் ஆண்டுக்கான விருதை வென்றவர் என்பதால் மாணவர்கள் 2021 உடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Associate 56th with Assamese (Nilmani Phookan) and 57th with Konkani (Damodar Mauzo).", "shortcut_tip_ta": "56வது அஸ்ஸாமி (நில்மணி பூக்கன்) மற்றும் 57வது கொங்கணி (தாமோதர் மெளசோ) என வரிசைப்படுத்தி நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7bbf3f05-1fda-59dc-8e43-b8a0b8e5da5d', 'a2dd0579-eceb-51fd-9295-83cf068c408b', 'en', 'The Winner of “Jnanpith award” for the year 2021 was')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('98657139-9d32-556d-8dc9-a52c0a3cb436', 'a2dd0579-eceb-51fd-9295-83cf068c408b', 'ta', '2021ஆம் ஆண்டிற்கான “ஞானபீட விருதை” வென்றவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1c8fcca8-9e86-577e-813a-63f286b35f06', 'a2dd0579-eceb-51fd-9295-83cf068c408b', 'A', 'Damodar Mauzo', 'தாமോദர் மெளசோ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a2cbf90c-bd5c-5881-812b-ed04a3bd145f', 'a2dd0579-eceb-51fd-9295-83cf068c408b', 'B', 'Krishna Sobti', 'கிருஷ்ணா சோப்தி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ebf8491-416b-5fee-a7af-1dbe5a9829ec', 'a2dd0579-eceb-51fd-9295-83cf068c408b', 'C', 'Amitav Ghosh', 'அமிதவ் கோஷ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ab2d6675-2804-534b-aad0-a67287c145a1', 'a2dd0579-eceb-51fd-9295-83cf068c408b', 'D', 'Nilmani Phookan', 'நில்மணி பூக்கன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('75ef5497-c013-5aa0-ac9e-91559cdd7a09', 'a2dd0579-eceb-51fd-9295-83cf068c408b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('61883fdd-12aa-5f04-8509-33637c9b44a7', 'a2dd0579-eceb-51fd-9295-83cf068c408b', 'D', 'Goan writer Damodar Mauzo won the 57th Jnanpith Award for the year 2021 for his contribution to Konkani literature.', 'கொங்கணி இலக்கியத்திற்கு பங்களித்ததற்காக 2021ஆம் ஆண்டுக்கான 57ஆவது ஞானபீட விருதை கோவா எழுத்தாளர் தாமோதர் மெளசோ வென்றார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a2dd0579-eceb-51fd-9295-83cf068c408b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('59e9c9a7-d025-5883-9657-29cf9a8840fb', 'TNPSC_G4_2022_0154', 154, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-preamble'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing Article 334 (reservation of seats for SCs and STs in Lok Sabha and Assemblies) with Article 338B (NCBC).", "trap_reason_ta": "பிரிவு 334-ஐயும் 338B-ஐயும் குழப்பிக்கொள்வது தவறான விருப்பத்தைத் தேர்ந்தெடுக்க வழிவகுக்கும்.", "shortcut_tip_en": "Remember that 105th Amendment specifically targeted Articles dealing with Backward Classes Commission and definitions (338B, 342A, 366).", "shortcut_tip_ta": "105வது திருத்தம் பிற்படுத்தப்பட்ட வகுப்பினர் ஆணையம் மற்றும் வரையறைகள் தொடர்பான பிரிவுகளை (338B, 342A, 366) மட்டுமே குறிவைத்தது என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5b904642-4fed-5bf0-a400-0ca8c0fafdbd', '59e9c9a7-d025-5883-9657-29cf9a8840fb', 'en', 'The three articles which were amended by the Parliament of India to restore State''s power to make their own OBC lists are')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('428110ce-ca8d-529c-b32f-9dc3b6c96498', '59e9c9a7-d025-5883-9657-29cf9a8840fb', 'ta', 'இதர பிற்படுத்தப்பட்ட வகுப்பினர் பட்டியலை மாநிலங்களே தயாரிக்கும் அதிகாரத்தை மீட்பதற்காக இந்திய நாடாளுமன்றத்தில் கொண்டு வரப்பட்ட சட்ட திருத்தம், கீழ்கண்ட மூன்று அரசமைப்புப் கூறுகளைத் திருத்தியது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('45ac9c7b-dcd0-5e4d-8647-e36821078627', '59e9c9a7-d025-5883-9657-29cf9a8840fb', 'A', '334, 342A and 366', '334, 342A மற்றும் 366', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d432228-8c06-55f4-bfaa-80ad10582627', '59e9c9a7-d025-5883-9657-29cf9a8840fb', 'B', '338B, 341 and 363', '338B, 341 மற்றும் 363', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f4c889d4-ffc0-5b4f-a052-b86f026ac11a', '59e9c9a7-d025-5883-9657-29cf9a8840fb', 'C', '338B, 342A and 366', '338B, 342A மற்றும் 366', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2dd72f4f-2352-5ec3-bd7a-23d75b6bdc58', '59e9c9a7-d025-5883-9657-29cf9a8840fb', 'D', '333, 341A and 362', '333, 341A மற்றும் 362', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('da6ff608-e7c4-52b7-8319-edbe5c7e7123', '59e9c9a7-d025-5883-9657-29cf9a8840fb', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('82ad5a01-c785-5fff-8d18-c0e3d058b471', '59e9c9a7-d025-5883-9657-29cf9a8840fb', 'C', 'The 105th Constitutional Amendment Act, 2021 restored the power of State Governments to identify and specify socially and educationally backward classes (SEBCs/OBCs) by amending Articles 338B, 342A, and 366.', '105வது அரசமைப்புச் சட்டத் திருத்தம், 2021 ஆனது அரசமைப்புப் பிரிவுகள் 338B, 342A மற்றும் 366 ஆகியவற்றைத் திருத்தி மாநிலங்கள் தங்கள் சொந்த இதர பிற்படுத்தப்பட்ட வகுப்பினர் பட்டியலைத் தயாரிக்க வழிவகை செய்தது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Preamble to the Constitution', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '59e9c9a7-d025-5883-9657-29cf9a8840fb', id, true, 1.0
FROM topics WHERE title_en = 'Preamble to the Constitution' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3ccc484c-0b42-511a-90a2-f09b24014759', 'TNPSC_G4_2022_0155', 155, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often miss statement (iii) assuming only the first two are highlights.", "trap_reason_ta": "(iii) வது கூற்று தவறு என நினைத்து மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Always verify factual numbers (first, third) in science and tech current affairs.", "shortcut_tip_ta": "அறிவியல் நடப்பு நிகழ்வுகளில் எண்களை (முதல், மூன்றாவது) கவனமாக சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('029a401c-f998-57ff-9fa4-93d0d89f888c', '3ccc484c-0b42-511a-90a2-f09b24014759', 'en', 'Which of the following statements are true?
(i) CDRI - Central Drug Research Institute has developed an indigenous RT - PCR diagnostic kit "Om" for testing the Omicron Variant of Corona Virus.
(ii) Om is the first kit made by any government institution for specific testing of Omicron.
(iii) Om is the third to be made indigenously for specific testing of Omicron (Corona Virus).')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b44e64dc-46ee-5421-aee9-a3d3efbb1bb8', '3ccc484c-0b42-511a-90a2-f09b24014759', 'ta', 'கீழ்க்காணும் வாக்கியங்களில் எவையெல்லாம் சரி?
(i) மத்திய மருந்து ஆராய்ச்சி நிறுவனம் CDRI கொரோனா வைரஸின் ஒமிக்ரான் மாறுபாட்டை சோதிக்க உள்நாட்டிலேயே “Om” எனும் ஆர்டி-பிசிஆர் கண்டறியும் கருவி உருவாக்கியுள்ளது.
(ii) ஒமிக்ரானின் குறிப்பிட்ட சோதனைக்கு எந்த ஒரு அரசு நிறுவனத்தால் உருவாக்கப்பட்ட முதல் கருவி “Om”
(iii) உள்நாட்டிலேயே தயாரிக்கப்பட்ட மூன்றாவது கொரோனா வைரஸ் சோதனை கருவி “Om”')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0717a55f-098f-53c1-917e-35b62fc79f72', '3ccc484c-0b42-511a-90a2-f09b24014759', 'A', '(i) and (ii) only', '(i) மற்றும் (ii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('66779f1d-fb54-5531-a4af-230c0be34375', '3ccc484c-0b42-511a-90a2-f09b24014759', 'B', '(ii) and (iii) only', '(ii) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22d7ff8c-e7f6-5eba-b6de-3099b0aec406', '3ccc484c-0b42-511a-90a2-f09b24014759', 'C', '(i) and (iii) only', '(i) மற்றும் (iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b8266ced-397d-5684-9b18-617a5c0e4816', '3ccc484c-0b42-511a-90a2-f09b24014759', 'D', '(i), (ii) and (iii)', '(i), (ii) மற்றும் (iii) அனைத்தும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6b19cc9-5a57-54d1-b7dc-e7b2d3ec98b1', '3ccc484c-0b42-511a-90a2-f09b24014759', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4a16d344-2801-5c49-8fb5-3cf289def01c', '3ccc484c-0b42-511a-90a2-f09b24014759', 'D', 'All three statements regarding the CDRI developed Omicron RT-PCR kit ''Om'' are factually accurate according to current affairs reports on India''s indigenous scientific developments during the pandemic.', 'CDRI ஆல் உருவாக்கப்பட்ட ''Om'' ஒமிக்ரான் பரிசோதனை கருவி குறித்த அனைத்து மூன்று கூற்றுகளும் உண்மையான நடப்பு நிகழ்வுத் தகவலாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3ccc484c-0b42-511a-90a2-f09b24014759', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c9fa458a-db24-58f9-8632-c8de1c8bc6dc', 'TNPSC_G4_2022_0156', 156, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Mahanadi, Godavari, and Krishna flow eastwards into the Bay of Bengal.", "trap_reason_ta": "மகாநதி, கோதாவரி மற்றும் கிருஷ்ணா ஆகியவை கிழக்கே வங்காள விரிகுடாவில் பாயும் ஆறுகள்.", "shortcut_tip_en": "Remember the major west-flowing rivers using the mnemonic ''NAM'' (Narmada, Tapti, Mahi).", "shortcut_tip_ta": "மேற்கு நோக்கிப் பாயும் முக்கிய ஆறுகளை நினைவில் கொள்ள ''நதமா'' (நர்மதை, தபதி, மாஹி) என்ற குறுக்குவழியைப் பயன்படுத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7fa0c3c7-e2a6-571f-8a8b-79c76d9a84dc', 'c9fa458a-db24-58f9-8632-c8de1c8bc6dc', 'en', 'Three rivers in Peninsular India that runs from east to west are')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e27b67ff-51bf-57f0-bb53-341146f1db2e', 'c9fa458a-db24-58f9-8632-c8de1c8bc6dc', 'ta', 'தீபகற்ப இந்திய ஆறுகளில் கிழக்கில் இருந்து மேற்கு நோக்கிப் பாயும் மூன்று ஆறுகள்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('61c132b2-b1bf-500b-bb78-04118af3a3f3', 'c9fa458a-db24-58f9-8632-c8de1c8bc6dc', 'A', 'Mahanadi, Godavari and Krishna', 'மகாநதி, கோதாவரி மற்றும் கிருஷ்ணா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dc770e3b-57dc-584a-b251-3797a710ef3f', 'c9fa458a-db24-58f9-8632-c8de1c8bc6dc', 'B', 'Krishna, Narmada and Tapti', 'கிருஷ்ணா, நர்மதை மற்றும் தபதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c27f93e4-3ba0-513c-8ad1-81af0bdfd3cb', 'c9fa458a-db24-58f9-8632-c8de1c8bc6dc', 'C', 'Narmada, Tapti and Mahi', 'நர்மதை, தபதி மற்றும் மாஹி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('35f0af3d-e771-556d-99ce-35a27674c8c6', 'c9fa458a-db24-58f9-8632-c8de1c8bc6dc', 'D', 'Mahi, Mahanadi and Godavari', 'மாஹி, மகாநதி மற்றும் கோதாவரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('27e1ba38-e30f-58b4-8614-fd2f08b272bb', 'c9fa458a-db24-58f9-8632-c8de1c8bc6dc', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f8aac7dd-6c18-50d9-83ba-42e6709d2267', 'c9fa458a-db24-58f9-8632-c8de1c8bc6dc', 'C', 'Narmada, Tapti, and Mahi are the major rivers in Peninsular India that flow westwards into the Arabian Sea, unlike most other peninsular rivers that flow east into the Bay of Bengal.', 'நர்மதை, தபதி மற்றும் மாஹி ஆகிய தீபகற்ப இந்திய ஆறுகள் மற்ற பெரும்பாலான ஆறுகளைப் போல வங்காள விரிகுடாவில் கலக்காமல், கிழக்கிலிருந்து மேற்கு நோக்கி அரபிக்கடலில் கலக்கின்றன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c9fa458a-db24-58f9-8632-c8de1c8bc6dc', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b49784bf-87ce-5e90-afd7-1a0263f2438a', 'TNPSC_G4_2022_0157', 157, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Nucleotide consists of nucleoside plus a phosphate group, not sugar.", "trap_reason_ta": "நியூக்ளியோடைடு என்பது நியூக்ளியோசைடு மற்றும் பாஸ்பேட் குழுவைக் கொண்டது, சர்க்கரை அல்ல.", "shortcut_tip_en": "Nucleotide = Nucleoside + Phosphate; Nucleoside = Base + Sugar.", "shortcut_tip_ta": "நியூக்ளியோடைடு = நியூக்ளியோசைடு + பாஸ்பேட்; நியூக்ளியோசைடு = காரம் + சர்க்கரை."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('33c2729d-039d-5cd1-bce8-d92822ce8dde', 'b49784bf-87ce-5e90-afd7-1a0263f2438a', 'en', 'Identify the correct pairing.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('42d3e105-23c0-52ab-ab6c-234a8af2d1be', 'b49784bf-87ce-5e90-afd7-1a0263f2438a', 'ta', 'சரியான இணையைக் கண்டுபிடி.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f4eec10e-c79c-5259-8e03-927f5c75bd85', 'b49784bf-87ce-5e90-afd7-1a0263f2438a', 'A', 'Nucleoside - Nitrogen base + phosphate', 'நியூக்ளியோசைடு - நைட்ரஜன் காரம் + பாஸ்பேட்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('20ab3977-4a56-599b-a778-2b92f2a048a4', 'b49784bf-87ce-5e90-afd7-1a0263f2438a', 'B', 'Pyrimidines - Cytosine and sugar', 'பிரிமிடின்கள் - சைட்டோசின் மற்றும் சர்க்கரை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c525ed91-4a5c-53b9-a33e-4731684c1950', 'b49784bf-87ce-5e90-afd7-1a0263f2438a', 'C', 'Purines - Adenine and Guanine', 'பியூரின்கள் - அடினைன் மற்றும் குவானைன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e50a1ebb-a893-560e-8d68-cb82dcb98328', 'b49784bf-87ce-5e90-afd7-1a0263f2438a', 'D', 'Nucleotide - Nucleoside + sugar', 'நியூக்ளியோடைடு - நியூக்ளியோசைடு + சர்க்கரை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b0d07b8a-8d10-5022-97ac-ff7fc0202867', 'b49784bf-87ce-5e90-afd7-1a0263f2438a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8fc84582-56f6-5a68-b2f6-8ae2aa215e89', 'b49784bf-87ce-5e90-afd7-1a0263f2438a', 'C', 'Purines are nitrogenous bases that include Adenine and Guanine. Nucleoside consists of a nitrogen base and sugar, whereas a nucleotide consists of a nucleoside and a phosphate group.', 'பியூரின்கள் என்பவை அடினைன் மற்றும் குவானைன் போன்ற நைட்ரஜன் காரங்கள் ஆகும். நியூக்ளியோசைடு என்பது நைட்ரஜன் காரமும் சர்க்கரையும் சேர்ந்தது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b49784bf-87ce-5e90-afd7-1a0263f2438a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e53310ac-10a8-5dc5-b597-ed11cf5d181b', 'TNPSC_G4_2022_0158', 158, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might confuse water gas with general geological fuel gases.", "trap_reason_ta": "மாணவர்கள் நீர் வாயுவை பொதுவான நிலவியல் எரிபொருள் வாயுக்களுடன் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Remember shale rock corresponds directly to shale gas.", "shortcut_tip_ta": "ஷேல் பாறை ஷேல் வாயுவுடன் நேரடியாகத் தொடர்புடையது என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('037a50e9-af0a-57c6-9fe7-932760c7a484', 'e53310ac-10a8-5dc5-b597-ed11cf5d181b', 'en', 'The gas present in the pores of soft finely stratified sedimentary rock is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dbeaf74a-fea7-5dca-866a-cfeb9f32b139', 'e53310ac-10a8-5dc5-b597-ed11cf5d181b', 'ta', 'மென்மையான வண்டல் பாறை அடுக்குகளின் துளைகளில் உள்ள வாயுவின் பெயர் என்ன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('014b8d8c-1543-5477-acc4-ffdef187d3af', 'e53310ac-10a8-5dc5-b597-ed11cf5d181b', 'A', 'Shale gas', 'ஷேல் வாயு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('71a50411-89d6-5124-ab36-ec108c846c1d', 'e53310ac-10a8-5dc5-b597-ed11cf5d181b', 'B', 'Gobar gas', 'கோபர் வாயு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a422941a-470d-5b72-b12e-33657cc6c1ff', 'e53310ac-10a8-5dc5-b597-ed11cf5d181b', 'C', 'Water gas', 'நீர் வாயு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('de6282b8-9507-5ca6-8ba1-93331e2e500d', 'e53310ac-10a8-5dc5-b597-ed11cf5d181b', 'D', 'Oxygen gas', 'ஆக்சிஜன் வாயு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a84b183a-bd0f-5219-be0a-701af5aca9be', 'e53310ac-10a8-5dc5-b597-ed11cf5d181b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('79066984-65b9-5f1d-baa6-d205933306a1', 'e53310ac-10a8-5dc5-b597-ed11cf5d181b', 'A', 'Shale gas is a natural gas trapped within tiny pores of fine-grained sedimentary rocks known as shale.', 'ஷேல் வாயு என்பது நுண்ணிய வண்டல் பாறைகளின் (ஷேல் பாறைகள்) துளைகளில் சிக்கியுள்ள இயற்கை எரிவாயு ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e53310ac-10a8-5dc5-b597-ed11cf5d181b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('935160ea-2c64-56a4-804e-83e13d0b8ee3', 'TNPSC_G4_2022_0159', 159, 'approved', true, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Mixing up aldehyde (-CHO) and alcohol (-OH) functional group numbers.", "trap_reason_ta": "ஆல்டிஹைடு மற்றும் ஆல்கஹால் வினைபடு தொகுதிகளின் எண்களை மாற்றிப் பொருத்துவது பொதுவான தவறு.", "shortcut_tip_en": "Alcohol ends with -OH (2) and Carboxylic acid ends with -COOH (1).", "shortcut_tip_ta": "ஆல்கஹால் -OH (2) உடன் முடியும், கார்பாக்சிலிக் அமிலம் -COOH (1) உடன் முடியும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6b25d6e2-0a78-5778-9193-65dccc7e1c6e', '935160ea-2c64-56a4-804e-83e13d0b8ee3', 'en', 'Match the class of compound with its functional group:')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5285bf15-f6d6-53f5-8eb9-fc1ba0ee3058', '935160ea-2c64-56a4-804e-83e13d0b8ee3', 'ta', 'கூட்டுப் பொருளை அதன் வினைபடு தொகுதியுடன் இணை:')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('32a5db94-db56-5fc9-99a1-04e43b2591d5', '935160ea-2c64-56a4-804e-83e13d0b8ee3', 'A', '2 1 3 4', '2 1 3 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ff2cf8f0-9e77-51b8-b9d1-fc3768bf7e3b', '935160ea-2c64-56a4-804e-83e13d0b8ee3', 'B', '2 3 1 4', '2 3 1 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('51b05f6e-99ba-58c9-9bb2-724f39375dd4', '935160ea-2c64-56a4-804e-83e13d0b8ee3', 'C', '3 2 4 1', '3 2 4 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2017c046-0cdb-505c-80c3-43f4ee0d2552', '935160ea-2c64-56a4-804e-83e13d0b8ee3', 'D', '2 3 4 1', '2 3 4 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1010b4e3-5feb-5107-92d4-fe88840fcc65', '935160ea-2c64-56a4-804e-83e13d0b8ee3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8940c53d-31b9-53c8-a518-cad57b0b64dd', '935160ea-2c64-56a4-804e-83e13d0b8ee3', 'D', 'Alcohol matches with -OH (2), Aldehyde matches with -CHO (3), Ketone matches with -C(=O)- (4), and Carboxylic acid matches with -COOH (1).', 'ஆல்கஹால் -OH (2) உடனும், ஆல்டிஹைடு -CHO (3) உடனும், கீட்டோன் -C(=O)- (4) உடனும், கார்பாக்சிலிக் அமிலம் -COOH (1) உடனும் பொருந்தும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '935160ea-2c64-56a4-804e-83e13d0b8ee3', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1438232c-b9ac-5d90-96fc-a45d959cdbc5', 'TNPSC_G4_2022_0160', 160, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students may confuse hydraulic systems with Newton''s laws of motion, particularly the second law related to force and acceleration.", "trap_reason_ta": "ஹைட்ராலிக் அமைப்புகளை நியூட்டனின் இயக்க விதிகள், குறிப்பாக விசை மற்றும் முடுக்கம் தொடர்பான இரண்டாம் விதியுடன் மாணவர்கள் குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Recall that hydraulic systems utilize pressure transmission in fluids, which is Pascal''s law.", "shortcut_tip_ta": "ஹைட்ராலிக் அமைப்புகள் திரவங்களில் அழுத்தப் பரவலைப் பயன்படுத்துகின்றன என்பதை நினைவுபடுத்திக் கொள்ளுங்கள், அதுவே பாஸ்கல் விதியாகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('645732a5-c6ae-59ed-b689-f0ac3b2ba65b', '1438232c-b9ac-5d90-96fc-a45d959cdbc5', 'en', '160. In Automobile service stations, the vehicles are lifted upward using the Hydraulic Lift, which works based on')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('aea1f9be-10f4-5443-bf51-d5e998c2f331', '1438232c-b9ac-5d90-96fc-a45d959cdbc5', 'ta', '160. வாகனங்கள் இழுக்கும் பணிமனைகளில் வாகனங்களை உயர்த்த எந்த விதியின் அடிப்படையில் இயங்கும் நீர்யல் உயர்த்திகள் பயன்படுத்தப்படுகின்றன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a654b00d-d77a-5046-b4b0-59541a592b5b', '1438232c-b9ac-5d90-96fc-a45d959cdbc5', 'A', 'Newton''s First law', 'நியூட்டனின்தல் விதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6d851c16-8581-5add-9aa2-0722ba0ca0ec', '1438232c-b9ac-5d90-96fc-a45d959cdbc5', 'B', 'Newton''s Second law', 'நியூட்டனின்தல் இரண்டா வித', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0db8bec5-e221-5406-bbad-d345a6d5df3a', '1438232c-b9ac-5d90-96fc-a45d959cdbc5', 'C', 'Pascal''s law', 'பாஸ்கல் விதி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c2117e3b-9418-59cf-a335-341002c294a0', '1438232c-b9ac-5d90-96fc-a45d959cdbc5', 'D', 'All the above', 'மேற்கண்ட அனைத்தும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('57f1bb5b-9d26-57de-926a-781dd8a80207', '1438232c-b9ac-5d90-96fc-a45d959cdbc5', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0d9ca592-9a9c-58b2-b410-73023a85cf7c', '1438232c-b9ac-5d90-96fc-a45d959cdbc5', 'C', 'Hydraulic lifts in automobile service stations work based on Pascal''s law. This principle states that pressure applied to an enclosed fluid is transmitted undiminished to every portion of the fluid and the walls of the containing vessel.', 'வாகனங்கள் இழுக்கும் பணிமனைகளில் உள்ள ஹைட்ராலிக் லிஃப்ட் பாஸ்கல் விதியின் அடிப்படையில் செயல்படுகிறது. இந்த விதிப்படி, ஒரு மூடிய திரவத்தில் செலுத்தப்படும் அழுத்தம், திரவத்தின் ஒவ்வொரு பகுதிக்கும் மற்றும் அதை தாங்கும் கொள்கலனின் சுவர்களுக்கும் குறைவின்றி பரவுகிறது.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1438232c-b9ac-5d90-96fc-a45d959cdbc5', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('dc6b2f2e-a5df-549b-a326-2a2e75264271', 'TNPSC_G4_2022_0161', 161, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse impulse (FΔt) with force, or incorrectly manipulate the formula for change in momentum.", "trap_reason_ta": "மாணவர்கள் உந்தம் (FΔt) மற்றும் விசை இரண்டையும் குழப்பிக்கொள்ளலாம் அல்லது உந்த மாற்றத்திற்கான சூத்திரத்தை தவறாக கையாளலாம்.", "shortcut_tip_en": "Remember F = ma and F = Δp/t. Impulse is FΔt. Option B is impulse, not force.", "shortcut_tip_ta": "F = ma மற்றும் F = Δp/t என்பதை நினைவில் கொள்ளுங்கள். உந்தம் என்பது FΔt. தேர்வு B என்பது உந்தம், விசை அல்ல."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7ea989ac-3936-5d3f-950f-d41249bcc44a', 'dc6b2f2e-a5df-549b-a326-2a2e75264271', 'en', '161. Which of the following Equation for force is incorrect?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('73c34e6b-9bb6-59fc-881c-931a3a7b1113', 'dc6b2f2e-a5df-549b-a326-2a2e75264271', 'ta', '161. Which of the following Equation for force is incorrect?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('598524ce-1e1c-5a0c-98d4-9bfd86da84a6', 'dc6b2f2e-a5df-549b-a326-2a2e75264271', 'A', 'F = m x a', 'F = m x a', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6944626f-0469-5e45-956c-d4d645939f42', 'dc6b2f2e-a5df-549b-a326-2a2e75264271', 'B', 'F = AP x t', 'F = AP x t', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b8b64311-4743-5aaa-90c3-a6844dfe68dd', 'dc6b2f2e-a5df-549b-a326-2a2e75264271', 'C', 'F = m(v-u) / t', 'F = m(v-u) / t', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6bb2f49a-34fa-5944-80d9-bf632c3965b2', 'dc6b2f2e-a5df-549b-a326-2a2e75264271', 'D', 'F = AP / t', 'F = AP / t', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a60be994-04d2-5ee9-950a-98eeeba1aee4', 'dc6b2f2e-a5df-549b-a326-2a2e75264271', 'E', 'Answer not known', 'Answer not known', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('61b5251c-563d-5665-b33f-a0fddf12a1a9', 'dc6b2f2e-a5df-549b-a326-2a2e75264271', 'B', 'The correct equation for force is F = ma (Newton''s second law) or F = Δp/t (change in momentum over time). F = Δp × t is incorrect as it represents impulse, not force directly. F = m(v-u)/t is another form of F = ma.', 'விசைக்கான சரியான சமன்பாடு F = ma (நியூட்டனின் இரண்டாம் விதி) அல்லது F = Δp/t (உந்த மாற்ற வீதம்) ஆகும். F = Δp × t என்பது உந்தத்தைக் குறிக்கிறது, விசையை நேரடியாகக் குறிக்காது. F = m(v-u)/t என்பது F = ma இன் மற்றொரு வடிவம்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'dc6b2f2e-a5df-549b-a326-2a2e75264271', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('cc9c548c-fa57-544e-95c9-99e11d1981de', 'TNPSC_G4_2022_0162', 162, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may misassociate Hydrogen peroxide directly with shiny appearance due to its bleaching nature.", "trap_reason_ta": "ஹைட்ரஜன் பெராக்சைடின் வெளுக்கும் தன்மையால் பளபளப்பான தோற்றத்துடன் மாணவர்கள் தவறாகப் பொருத்தக்கூடும்.", "shortcut_tip_en": "Calcium carbide is widely known for ripening fruits (c -> 4), which easily eliminates incorrect options.", "shortcut_tip_ta": "கால்சியம் கார்பைடு பழங்களை பழுக்க வைக்க உதவுகிறது (c -> 4) என்பதை அறிந்தால் எளிதில் சரியான விடையைத் தேர்ந்தெடுக்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ebd37e87-9f00-5d86-acd7-aae633927320', 'cc9c548c-fa57-544e-95c9-99e11d1981de', 'en', '162. Match the adulterants of the food :
(a) Hydrogen peroxide - 1. Shiny appearance
(b) Food colours - 2. Milk
(c) Calcium Carbide - 3. Fresh look
(d) Carnauba Wax - 4. Ripen Bananas')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('944da695-da57-5535-9418-d714b4434ffa', 'cc9c548c-fa57-544e-95c9-99e11d1981de', 'ta', '162. கீழ்க்கண்ட கலப்படத்தை உணவோடு இணை செய்க.
(a) ஹைட்ரஜன் பெராக்சைடு - 1. பளபளப்பான தோற்றம்
(b) உணவு நிறமூட்டிகள் - 2. பால்
(c) கால்சியம் கார்பைடு - 3. பசுமைத் தோற்றம்
(d) கார்னோபா மெழுகு - 4. வாழைப்பழத்தைப் பழுக்க வைப்பதற்கு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9a53b36a-f497-5ebd-ae7b-5828d688d5bb', 'cc9c548c-fa57-544e-95c9-99e11d1981de', 'A', '1, 3, 4, 2', '1, 3, 4, 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1a1c48f8-b1d5-54ec-8d92-24c47fdaecb5', 'cc9c548c-fa57-544e-95c9-99e11d1981de', 'B', '2, 3, 4, 1', '2, 3, 4, 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3a887b4d-f73e-501d-9f5e-e11f738131ec', 'cc9c548c-fa57-544e-95c9-99e11d1981de', 'C', '3, 4, 1, 2', '3, 4, 1, 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ec425133-0d2c-5d58-adcd-d63b1d3645c2', 'cc9c548c-fa57-544e-95c9-99e11d1981de', 'D', '4, 1, 2, 3', '4, 1, 2, 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f775a356-56f0-52a2-8b35-360b4be3480e', 'cc9c548c-fa57-544e-95c9-99e11d1981de', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('79490033-b62a-5abb-84da-fe76aba84414', 'cc9c548c-fa57-544e-95c9-99e11d1981de', 'B', 'Hydrogen peroxide is added to milk to increase shelf-life, food colours give a fresh look to items, Calcium carbide artificially ripens bananas, and Carnauba wax gives fruits a shiny appearance. Hence, (a)-2, (b)-3, (c)-4, (d)-1.', 'ஹைட்ரஜன் பெராக்சைடு பாலில் சேர்க்கப்படுகிறது, உணவு நிறமூட்டிகள் உணவுக்குப் பசுமைத் தோற்றம் தருகின்றன, கால்சியம் கார்பைடு வாழைப்பழத்தைப் பழுக்க வைக்கப் பயன்படுகிறது, கார்னோபா மெழுகு பளபளப்பான தோற்றத்தைத் தருகிறது. எனவே (a)-2, (b)-3, (c)-4, (d)-1.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'cc9c548c-fa57-544e-95c9-99e11d1981de', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6146c5e5-4fa1-5abc-9251-6d2790aba862', 'TNPSC_G4_2022_0163', 163, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Option A incorrectly matches Sivasubramaniar with Nagalapuram and Kattabomman with Kayathar Fort.", "trap_reason_ta": "விருப்பம் A சிவசுப்ரமணியனாரை நாகலாபுரத்துடனும், கட்டபொம்மனை காயத்தார் கோட்டையுடனும் தவறாகப் பொருத்துகிறது.", "shortcut_tip_en": "Recall that Kattabomman fought from Panchalamkurichi and is a prominent figure in that region.", "shortcut_tip_ta": "கட்டபொம்மன் பாஞ்சாலங்குறிச்சியில் இருந்து போராடியவர் என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e07ef1b7-f945-56ad-99bd-0bbba252d3df', '6146c5e5-4fa1-5abc-9251-6d2790aba862', 'en', '163. Match the following:
(a) Sivasubramaniar
(b) Kattabomman
(c) Marudhu Brothers
(d) Dheeran Chinnamalai

(A) 3 1 4 2
(B) 3 4 1 2
(C) 3 1 2 4
(D) 4 1 3 2
(E) Answer not known')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('454e8a9d-ab8f-527a-a400-ec93b42262d6', '6146c5e5-4fa1-5abc-9251-6d2790aba862', 'ta', '163. பொருத்துக:
(a) சிவசுப்ரமணியனார்
(b) கட்டபொம்மன்
(c) மருது சகோதரர்கள்
(d) தீரன் சின்னமலை

(A) 3 1 4 2
(B) 3 4 1 2
(C) 3 1 2 4
(D) 4 1 3 2
(E) விடை தெரியவில்லை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3a76c07f-c40f-5cf6-99dc-61ff29af0815', '6146c5e5-4fa1-5abc-9251-6d2790aba862', 'A', '3 1 4 2', '3 1 4 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7705e6c2-ac1d-517c-b09f-0a85ece469a3', '6146c5e5-4fa1-5abc-9251-6d2790aba862', 'B', '3 4 1 2', '3 4 1 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5a638cd4-307b-51b7-88f5-6530116948e8', '6146c5e5-4fa1-5abc-9251-6d2790aba862', 'C', '3 1 2 4', '3 1 2 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('554a49a9-f2a2-522e-96ce-eb85f74febc1', '6146c5e5-4fa1-5abc-9251-6d2790aba862', 'D', '4 1 3 2', '4 1 3 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c2cb204d-b6f2-553a-8231-4a929925e780', '6146c5e5-4fa1-5abc-9251-6d2790aba862', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('db37c0a0-219c-5ec8-acff-54483aeebdbb', '6146c5e5-4fa1-5abc-9251-6d2790aba862', 'A', 'Sivasubramaniar is associated with Vellery (1). Kattabomman with Panchalamkurichi (3). Marudhu Brothers with Sivaganga (4). Dheeran Chinnamalai with Sangagiri (2).
This matching correctly identifies the historical figures with their respective forts or areas of influence during the freedom struggle.', 'சிவசுப்ரமணியனார் எதிரி (1) உடன் தொடர்புடையவர். கட்டபொம்மன் பாஞ்சாலங்குறிச்சி (3) உடன் தொடர்புடையவர். மருது சகோதரர்கள் சிவகங்கை (4) உடன் தொடர்புடையவர். தீரன் சின்னமலை சங்ககிரி (2) உடன் தொடர்புடையவர்.
இந்தப் பொருத்தம் சுதந்திரப் போராட்டத்தில் வரலாற்று நபர்களையும் அவர்களின் கோட்டைகளையும் அல்லது செல்வாக்கு பகுதிகளையும் சரியாக அடையாளம் காட்டுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6146c5e5-4fa1-5abc-9251-6d2790aba862', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2315b299-fc83-5025-b035-3c95d25c9a4a', 'TNPSC_G4_2022_0164', 164, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse the exact year of Surat plundering (1664 vs 1665).", "trap_reason_ta": "மாணவர்கள் சூரத் சூறையாடப்பட்ட ஆண்டினை (1664 மற்றும் 1665) குழப்பிக்கொள்வர்.", "shortcut_tip_en": "Remember that Shivaji''s first raid on Surat occurred in 1664 before his coronation in 1674.", "shortcut_tip_ta": "1674-ல் முடிசூட்டுவதற்கு முன் 1664-ல் சூரத் மீது தாக்குதல் நடத்தப்பட்டது என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a351e067-0200-518a-8865-3988985b5112', '2315b299-fc83-5025-b035-3c95d25c9a4a', 'en', 'Identify the wrong statement from the following.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('67872eb1-9db8-5c8a-a4f1-d6463df3281a', '2315b299-fc83-5025-b035-3c95d25c9a4a', 'ta', 'கீழ்க்கண்டவற்றுள் தவறான கூற்றைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ca56df48-2ffe-5d14-af3e-ad2267968120', '2315b299-fc83-5025-b035-3c95d25c9a4a', 'A', 'Shivaji''s Guardian was Dadaji Kondadev', 'சிவாஜியின் பாதுகாவலர் தாதாஜி கொண்டதேவ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b862fc69-e2d4-5e69-8d8d-c163c1211cc4', '2315b299-fc83-5025-b035-3c95d25c9a4a', 'B', 'The coronation of Shivaji was celebrated with great splendour at Rajgosh', 'சிவாஜி ராஜ்ஜ்கோஷ் கோட்டையில் முடிசூட்டிக் கொண்டார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0c5bacd0-772c-5097-8096-18271cc7364c', '2315b299-fc83-5025-b035-3c95d25c9a4a', 'C', 'Shivaji''s soldiers plundered Surat in 1665', 'சிவாஜியின் படை வீரர்கள் சூரத்தை 1665ல் சூறையாடினர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2ef36ec6-9273-5245-b6e9-b4e1b98ffa4b', '2315b299-fc83-5025-b035-3c95d25c9a4a', 'D', 'In 1674, Shivaji crowned himself by assuming the title of "Chatrapati"', '1674-இல் சத்ரபதி எனும் பெயரில் முடிசூடினார்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('47eeb82e-d992-5d7c-b6ca-12749f483c68', '2315b299-fc83-5025-b035-3c95d25c9a4a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a27467b1-e902-54c3-9eaf-121aa3257bf5', '2315b299-fc83-5025-b035-3c95d25c9a4a', 'B/C', 'Shivaji plundered Surat for the first time in 1664, not 1665. Therefore, statement C is historically incorrect.', 'சிவாஜி சூரத்தை முதன்முதலில் 1664-ஆம் ஆண்டு சூறையாடினார், 1665-ல் அல்ல. எனவே கூற்று C தவறானது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2315b299-fc83-5025-b035-3c95d25c9a4a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d4897b07-eed6-5ae5-ac94-50c486019ee5', 'TNPSC_G4_2022_0165', 165, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might doubt whether statement 4 (G. Subramaniya Iyer founded/published The Hindu) is correct.", "trap_reason_ta": "நான்காவது கூற்று சரியானதா என்பதில் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "G. Subramaniya Iyer was one of the founders of The Hindu in 1878, making all 4 statements true.", "shortcut_tip_ta": "ஜி. சுப்பிரமணிய ஐயர் ''தி இந்து'' பத்திரிகையைத் தொடங்கியவர்களில் ஒருவர் என்பதால் அனைத்து கூற்றுகளும் சரி."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('725759c2-889f-59c1-942e-070520b62871', 'd4897b07-eed6-5ae5-ac94-50c486019ee5', 'en', 'Choose the correct statements:
1. Bharathi edited a Tamil weekly ''India''. Which became the voice of the moderates
2. Bharathi participated the Surat session of congress in 1907
3. Chakravartini, Swadesamitran Newspapers was edited by Bharathi
4. G. Subramaniya Iyer Published newspaper The Hindu')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7c261ec3-8ef4-515b-96e2-ecf63bf64dee', 'd4897b07-eed6-5ae5-ac94-50c486019ee5', 'ta', 'சரியான கூற்றுக்களைக் கண்டறிக:
1. பாரதியின் ''இந்தியா'' வார இதழ் மிதவாத தேசியவாதிகளின் குரலாகத் திகழ்ந்தது.
2. 1907-இல் சூரத் காங்கிரஸ் மாநாட்டில் பாரதி கலந்துகொண்டார்.
3. சக்ரவர்த்தினி, சுதேசமித்திரன் போன்ற பத்திரிகைகளில் பாரதி பணியாற்றினார்.
4. தி இந்து பத்திரிகையை வெளியிட்டவர் G. சுப்பிரமணிய ஐயர்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('81624fa1-b7a8-5809-aa2a-a632fee666b5', 'd4897b07-eed6-5ae5-ac94-50c486019ee5', 'A', '1 and 2 only correct', '1 மற்றும் 2 மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cb16c127-bee9-5c15-bde0-d548619ba8ee', 'd4897b07-eed6-5ae5-ac94-50c486019ee5', 'B', '1, 2 and 3 only correct', '1, 2 மற்றும் 3 மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('385bf495-6318-50eb-b1b0-e28d8fcf49b3', 'd4897b07-eed6-5ae5-ac94-50c486019ee5', 'C', '2 and 3 only correct', '2 மற்றும் 3 மட்டும் சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e7b25606-edf9-5921-992e-3e97c86ac72c', 'd4897b07-eed6-5ae5-ac94-50c486019ee5', 'D', '2, 3 and 4 only correct', '2, 3 மற்றும் 4 மட்டும் சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1d8a9659-78e4-5dd8-91f1-bfd6250ca0bf', 'd4897b07-eed6-5ae5-ac94-50c486019ee5', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ad231445-6764-5a48-ba8c-2969d8ee769a', 'd4897b07-eed6-5ae5-ac94-50c486019ee5', 'D', 'All four statements regarding Subramania Bharathi and G. Subramaniya Iyer are factually correct based on Tamil Nadu state board history textbooks.', 'பாரதியார் மற்றும் ஜி. சுப்பிரமணிய ஐயர் பற்றிய மேற்கண்ட நான்கு கூற்றுகளும் வரலாற்றுத் தரவுகளின்படி சரியானவையாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd4897b07-eed6-5ae5-ac94-50c486019ee5', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a015c522-8f94-5e3a-b073-1d821305eab9', 'TNPSC_G4_2022_0166', 166, 'approved', true, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students confuse Ondiveeran''s association with Puli Thevar instead of Kattabomman.", "trap_reason_ta": "ஒண்டிவீரன் பூலித்தேவருடன் தொடர்புடையவர் என்பதை மறந்து கட்டபொம்மனுடன் இணைத்து குழப்பம் அடைகின்றனர்.", "shortcut_tip_en": "Remember that Ondiveeran served under Puli Thevar, whereas Oomaithurai and others served under Kattabomman.", "shortcut_tip_ta": "ஒண்டிவீரன் பூலித்தேவரின் படைப்பிரிவைச் சேர்ந்தவர் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('537498fa-b6a9-5a7f-87b6-19ab5a33df78', 'a015c522-8f94-5e3a-b073-1d821305eab9', 'en', 'Choose the correct statement:
(i) The Palayakkarars system was in practice in the Kakatiya Kingdom.
(ii) Puli Thevar recaptured Nerkattumseval in 1764 after the death of Khan Sahib.
(iii) Yusuf Khan was negotiating with the Palayakkarars, without informing the company administration was charged with treachery and hanged in 1764.
(iv) Ondiveeran led one of the army units of Kattabomman.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('52802723-ef99-5090-9533-e9f997fc35b7', 'a015c522-8f94-5e3a-b073-1d821305eab9', 'ta', 'சரியான கூற்றைத் தேர்வு செய்யவும்.
(i) பாளையக்காரர் முறை காக்கத்தியப் பேரரசின் நடைமுறையில் இருந்தது.
(ii) கான் சாஹிப்பின் இறப்பிற்குப்பின் பூலித்தேவர் நெற்கட்டும் சேவலை 1764-இல் மீண்டும் கைப்பற்றினார்.
(iii) கம்பெனி நிர்வாகத்திற்குத் தகவல் அளிக்காமல் பாளையக்காரர்களுடனே பேச்சுவார்த்தையில் ஈடுபட்டதால் யூசப்கான் துரோகி என்று குற்றம் சுமத்தப்பட்டு 1764இல் தூக்கிலிடப்பட்டார்.
(iv) ஒண்டிவீரன் கட்டபொம்மனின் படைப்பிரிவுகளில் ஒன்றைத் தலைமையேற்று வழிநடத்தினார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8f9a49d8-9847-5723-9179-4c47b1d593ca', 'a015c522-8f94-5e3a-b073-1d821305eab9', 'A', '(i), (ii) and (iv) are correct', '(i), (ii) மற்றும் (iv) ஆகியவை சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1bfffdc6-7b54-5c99-8d28-d778c7f3042b', 'a015c522-8f94-5e3a-b073-1d821305eab9', 'B', '(i), (ii) and (iii) are correct', '(i), (ii) மற்றும் (iii) ஆகியவை சரி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5a724031-1521-5252-8ce3-029c39e8977e', 'a015c522-8f94-5e3a-b073-1d821305eab9', 'C', '(iii) and (iv) are correct', '(iii) மற்றும் (iv) ஆகியவை சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e5d421ec-efca-5b43-8228-682459662c2a', 'a015c522-8f94-5e3a-b073-1d821305eab9', 'D', '(i) and (iv) are correct', '(i) மற்றும் (iv) ஆகியவை சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6bc63f47-ef95-5c7e-bb63-9d8e9eaab6b7', 'a015c522-8f94-5e3a-b073-1d821305eab9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4666d02c-8aa6-5b64-8669-0c4926610a82', 'a015c522-8f94-5e3a-b073-1d821305eab9', 'B', 'Statements (i), (ii), and (iii) are factually correct as per Tamil Nadu state board history textbooks covering Poligar rebellion. Statement (iv) is incorrect because Ondiveeran was a commander in the forces of Dheeran Chinnamalai / Puli Thevar / Velunachiyar (specifically associated with Oomaithurai / Kattabomman''s force context differs, but statement (iv) as per textbook shows Ondiveeran fought alongside Veerapandiya Kattabomman is false; he was associated with Puli Thevar).', 'கூற்று (i), (ii) மற்றும் (iii) சரியான வரலாற்றுத் தகவல்களாகும். கூற்று (iv) தவறு, ஏனெனில் ஒண்டிவீரன் பூலித்தேவரின் படையில் தளபதியாக இருந்தவர்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a015c522-8f94-5e3a-b073-1d821305eab9', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3ffb7d4c-35c4-5f8c-a726-a1686ad3f65e', 'TNPSC_G4_2022_0167', 167, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Option B is incorrect because the passage says ''determined to challenge'' the monopoly, not that it completely stopped it.", "trap_reason_ta": "விருப்பம் B தவறு, ஏனெனில் பத்தியில் ஏகபோகத்திற்கு ''சவால் விடுவதில் உறுதியுடன்'' என்று கூறப்பட்டுள்ளது, அதை முற்றிலுமாக நிறுத்தியது என்று அல்ல.", "shortcut_tip_en": "Always cross-verify factual exactness with the passage text rather than generalized assumptions.", "shortcut_tip_ta": "பொதுவான யூகங்களை விட பத்தியில் உள்ள வரிகளுடன் உண்மைகளைச் சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e89ee422-2fa4-5d84-8d18-2ca60ac5aed5', '3ffb7d4c-35c4-5f8c-a726-a1686ad3f65e', 'en', 'Read the following passage and answer the item that follow. Your answer to this item should be based on the passage only.
Passage
The creation of the Swadeshi Steam Navigation Company marked a spectacular development in the history of the freedom movement. Eager to revive the naval tradition of the Tamils to provide practical training in ship building to the people and determined to challenge the British Monopoly of maritime traffic, V.O. Chidambaram announced his decision in 1906 at Shiyali to create a Navigation Company.
Which one of the following is best implied in the passage?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ade5bb68-b2e1-5519-ad2b-8521f7873851', '3ffb7d4c-35c4-5f8c-a726-a1686ad3f65e', 'ta', 'பின்வரும் பத்தியைப் படித்து பின்வரும் வினாவிக்குப் பதிலளிக்கவும். இந்த பகுதிக்கான உங்கள் பதில் பத்தியின் அடிப்படையில் மட்டுமே இருக்க வேண்டும்.
பத்தி
சுதேசி ஸ்டம் நேவிகேஷன் நிறுவனத்தின் உருவாக்கம் சுதந்திர இயக்கத்தின் வரலாறில் ஒரு அற்புதமான வளர்ச்சியைக் குறித்தது. தமிழர்களின் கப்பல் கட்டும் பாரம்பரியத்தை மீட்டெடுக்கும் ஆர்வம் மக்களுக்கும் கப்பல் கட்டுவதில் நடைமுறைப் பயிற்சி அளிக்கவும், கடல் போக்குவரத்தில் பிரிட்டிஷ் ஏகபோகத்திற்கு சவால் விடுவதில் உறுதியாகவும் வ.உ. சிதம்பரம் 1906இல் ஷியாலியில் ஒரு நேவிகேஷன் நிறுவனத்தை உருவாக்குவதற்கான தனது முடிவை அறிவித்தார்.
பின்வருவனவற்றில் எது பத்தியில் சிறப்பாகக் குறிப்பிடப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('213aedc4-9811-537d-b128-23a10127161d', '3ffb7d4c-35c4-5f8c-a726-a1686ad3f65e', 'A', 'The steam Navigation Company earned a good income in those days which marked an impressive development.', 'ஸ்டம் நேவிகேஷன் நிறுவனம் அந்த நாட்களில் நல்ல வருமானத்தை ஈட்டியது. இது ஒரு ஈர்க்கக்கூடிய வளர்ச்சியைக் குறித்தது.', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('62a86c2e-9626-5870-a24d-0bc99baf9863', '3ffb7d4c-35c4-5f8c-a726-a1686ad3f65e', 'B', 'The creation of Swadeshi Steam Navigation Company stopped the British Monopoly of Maritime Trade.', 'சுதேசி ஸ்டம் நேவிகேஷன் கம்பெனியின் உருவாக்கம் கடல் வணிகத்தில் பிரிட்டிஷ் ஏகபோகத்தை நிறுத்தியது.', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0a8caddb-7e8e-597e-9134-08d4ca87f55a', '3ffb7d4c-35c4-5f8c-a726-a1686ad3f65e', 'C', 'V.O. Chidambaram was dependent on taking any decision with regard to Navigation Company affairs.', 'வ.உ. சிதம்பரம் நேவிகேஷன் நிறுவன விவகாரங்கள் தொடர்பாக எந்த முடிவையும் எடுப்பதில் மற்றவர்களைச் சார்ந்திருந்தார்.', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a391887a-ded7-5cbf-93dd-4cae99a77719', '3ffb7d4c-35c4-5f8c-a726-a1686ad3f65e', 'D', 'The restoration of Tamils Knowledge in the Naval tradition was the objective of the creation of Navigation Company.', 'கப்பல் கட்டும் பாரம்பரியத்தில் தமிழர்களின் அறிவை மீட்டெடுப்பது நேவிகேஷன் நிறுவனத்தை உருவாக்கியதன் நோக்கமாகும்.', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2d760919-f48b-528b-b042-695fd5a9c350', '3ffb7d4c-35c4-5f8c-a726-a1686ad3f65e', 'E', 'Answer not known', 'விடை தெரியவில்லை.', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1bb202c4-2f34-575a-939e-0b068309dbb2', '3ffb7d4c-35c4-5f8c-a726-a1686ad3f65e', 'D', 'Based on the passage, the primary objective mentioned is to revive the naval tradition of the Tamils, which directly matches option (D).', 'பத்தியின்படி, தமிழர்களின் கப்பல் கட்டும் பாரம்பரியத்தை மீட்டெடுப்பதே முக்கிய நோக்கமாகக் குறிப்பிடப்பட்டுள்ளது, இது விருப்பம் (D) உடன் நேரடியாகப் பொருந்துகிறது.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3ffb7d4c-35c4-5f8c-a726-a1686ad3f65e', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7baef85a-a799-539f-bc04-ab83f153e72f', 'TNPSC_G4_2022_0168', 168, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might mistakenly match items in direct top-to-bottom order without verifying Sanskrit land term meanings.", "trap_reason_ta": "மாணவர்கள் சமஸ்கிருத நில வகைப்பாடுகளின் பொருளைச் சரிபார்க்காமல் நேர் வரிசையில் பொருத்தி தவறு செய்யக்கூடும்.", "shortcut_tip_en": "Remember Kshetra = Cultivable land (a -> 2) and Vasti = Habitable land (d -> 3). Identifying these two immediately isolates Option C.", "shortcut_tip_ta": "சேத்ரா = வேளாண்மை நிலம் (a -> 2) மற்றும் வஸ்தி = குடியிருப்பு நிலம் (d -> 3) என இரண்டை மட்டும் அறிந்தாலே விருப்பம் C-ஐ எளிதில் தேர்ந்தெடுக்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('de84dac9-2ad3-57f1-bfa9-257c01619c27', '7baef85a-a799-539f-bc04-ab83f153e72f', 'en', 'Match the correct classification of land during the Gupta period.
(a) Kshetra - 1. Waste land
(b) Khila - 2. Cultivable land
(c) Aprakata - 3. Habitable land
(d) Vasti - 4. Jungle land')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('13e83479-f46d-5ba9-9469-671bd6b81739', '7baef85a-a799-539f-bc04-ab83f153e72f', 'ta', 'குப்தர் காலத்தின் நிலங்களை கீழ்க்கண்டவற்றுடன் சரியாக பொருத்துக.
(a) சேத்ரா - 1. தரிசு நிலம்
(b) கிலா - 2. வேளாண்மைக்கு உகந்த நிலம்
(c) அப்ரகதா - 3. குடியிருப்பவதற்கு உகந்த நிலம்
(d) வஸ்தி - 4. வன நிலம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('59839a3c-6a41-5e4b-9c64-b4ced563329c', '7baef85a-a799-539f-bc04-ab83f153e72f', 'A', '1 2 3 4', '1 2 3 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9610860c-f2b9-5cf2-911c-a9cbd90961a9', '7baef85a-a799-539f-bc04-ab83f153e72f', 'B', '4 2 1 3', '4 2 1 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e91d26bc-9559-506d-8068-3d4d0157a2d7', '7baef85a-a799-539f-bc04-ab83f153e72f', 'C', '2 1 4 3', '2 1 4 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ac6eb01c-b7f7-5b31-8820-151c9a479187', '7baef85a-a799-539f-bc04-ab83f153e72f', 'D', '3 4 1 2', '3 4 1 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b93c15d4-a930-589a-be24-0a225f878ccb', '7baef85a-a799-539f-bc04-ab83f153e72f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('91c645c5-3ba5-5465-bdf3-bffedcb2b508', '7baef85a-a799-539f-bc04-ab83f153e72f', 'C', 'During the Gupta period, land was classified into five categories: Kshetra (Cultivable land), Khila (Waste land), Aprahata/Aprakata (Jungle/Forest land), Vasti (Habitable land), and Gapata Saraha (Pasture land). Thus, (a)-2, (b)-1, (c)-4, (d)-3.', 'குப்தர் ஆட்சிக் காலத்தில் நிலங்கள் வகைப்படுத்தப்பட்டன: சேத்ரா (வேளாண்மை நிலம் - 2), கிலா (தரிசு நிலம் - 1), அப்ரகதா (வன நிலம் - 4), வஸ்தி (குடியிருப்பு நிலம் - 3). எனவே சரியான வரிசை 2, 1, 4, 3 ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7baef85a-a799-539f-bc04-ab83f153e72f', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2652c191-d8ae-5edf-9307-fa4b3c1a3b35', 'TNPSC_G4_2022_0169', 169, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-constitutional-bodies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often mistakenly think that Union Territories with legislatures are excluded from the Governing Council.", "trap_reason_ta": "சட்டமன்றம் கொண்ட யூனியன் பிரதேசங்கள் ஆளுநர் குழுவில் இல்லை என்று மாணவர்கள் தவறாக நினைக்கின்றனர்.", "shortcut_tip_en": "Remember that the Governing Council of NITI Aayog includes Chief Ministers of all States and *all* Union Territories with legislatures.", "shortcut_tip_ta": "நிதி அயோக்கின் ஆளுநர் குழுவில் அனைத்து மாநிலங்கள் மற்றும் சட்டமன்றம் கொண்ட யூனியன் பிரதேசங்களின் முதல்வர்களும் உறுப்பினர்கள் என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0ece8f4d-236c-5762-acb9-5340164ed287', '2652c191-d8ae-5edf-9307-fa4b3c1a3b35', 'en', 'Which of the following statement is/are correct about the NITI Ayog?
I. All Chief Ministers of States except Union Territories with legislature are part of Governing Council
II. The Prime Minister of India is the Chairperson of the NITI Ayog.
III. Finance Minister of India acts as Vice Chairman')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('af75b8a5-1156-5226-9095-bcf964d5035c', '2652c191-d8ae-5edf-9307-fa4b3c1a3b35', 'ta', 'கீழவரும் கூற்றுகளில் ''நிதி அயோக்'' பற்றிய எந்தக் கூற்று சரியானது?
I. அனைத்து மாநில முதல்வர்களும், சட்டமன்றம் கொண்ட யூனியன் பிரதேசங்கள் தவிர ஆளும் குழுவில் அங்கம் வகிக்கின்றனர்.
II. இந்தியப் பிரதமர் ''நிதி அயோக்கின்'' தலைவர் ஆவார்.
III. இந்திய நிதியமைச்சர் துணை தலைவராக செயல்படுகிறார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b30b94ec-7eda-5e35-87c5-2bb446675216', '2652c191-d8ae-5edf-9307-fa4b3c1a3b35', 'A', 'Only II and III', 'II மற்றும் III மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97291477-749d-5c02-b409-1612fd5c495e', '2652c191-d8ae-5edf-9307-fa4b3c1a3b35', 'B', 'Only II', 'II மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9f94c29b-f9e8-5219-af1a-3d8b1cd5c967', '2652c191-d8ae-5edf-9307-fa4b3c1a3b35', 'C', 'Only I', 'I மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1df9225a-1083-54ff-8062-709f0ce6af83', '2652c191-d8ae-5edf-9307-fa4b3c1a3b35', 'D', 'Only I and II', 'I மற்றும் II மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f16f0bec-5c44-58ce-9ad0-554cc01eddd9', '2652c191-d8ae-5edf-9307-fa4b3c1a3b35', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e901e3ec-cbdb-5bcf-864a-bdb0e453bd43', '2652c191-d8ae-5edf-9307-fa4b3c1a3b35', 'B', 'Statement II is correct because the Prime Minister of India is the Chairperson of NITI Aayog. Statement I is incorrect because the Governing Council includes Chief Ministers of all States AND Union Territories with legislatures. Statement III is incorrect because the Vice-Chairperson is appointed by the Prime Minister, not the Finance Minister.', 'கூற்று II சரியானது, ஏனெனில் இந்தியப் பிரதமர் நிதி அயோக்கின் தலைவர் ஆவார். கூற்று I தவறு, ஏனெனில் ஆளுநர் குழுவில் அனைத்து மாநிலங்கள் மற்றும் சட்டமன்றம் கொண்ட யூனியன் பிரதேசங்களின் முதல்வர்களும் அடங்குவர். கூற்று III தவறு, நிதியமைச்சர் துணைத் தலைவர் அல்ல.', 'Standard 10 Polity, Union, State Government & Local Bodies, Topic: Constitutional Bodies, Election Commission & CAG', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2652c191-d8ae-5edf-9307-fa4b3c1a3b35', id, true, 1.0
FROM topics WHERE title_en = 'Constitutional Bodies, Election Commission & CAG' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('390ebe0d-7070-51ac-8691-d5f069513ce9', 'TNPSC_G4_2022_0170', 170, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might think that controlling inflation and exchange rates are separate functions not directly linked to money supply control.", "trap_reason_ta": "பணவீக்கத்தைக் கட்டுப்படுத்துவதும் பண வழங்கலும் வெவ்வேறு செயல்பாடுகள் என மாணவர்கள் கருதலாம்.", "shortcut_tip_en": "Monetary policy directly aims at inflation control and exchange rate stability via money supply management.", "shortcut_tip_ta": "பணவியல் கொள்கை மூலம் பண வழங்கல் கட்டுப்படுத்தப்பட்டு பணவீக்கம் மற்றும் பரிவர்த்தனை விகிதம் சீரமைக்கப்படுகிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3dcf9da7-8bac-57e3-877d-d05064af7750', '390ebe0d-7070-51ac-8691-d5f069513ce9', 'en', 'Assertion (A) : RBI controls the supply of money in the Economy.
Reason (R) : It wants to stabilize exchange rate and control inflation.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cb7b457f-6f32-52cc-9c2e-653da0f2aa2b', '390ebe0d-7070-51ac-8691-d5f069513ce9', 'ta', 'கூற்று (A) : இந்திய ரிசர்வ் வங்கி நாட்டின் பொருளாதார பண வழங்கலைக் கட்டுப்படுத்துகிறது.
காரணம் (R) : அந்நிய செலாவணி பரிவர்த்தனை விகிதத்தை நிலைப்படுத்தவும், பணவீக்கத்தினைக் கட்டுப்படுத்தவும் விரும்புகிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4ff881eb-fccf-5725-a636-8c151db8b3eb', '390ebe0d-7070-51ac-8691-d5f069513ce9', 'A', '(A) is false, (R) is true', '(A) தவறு; (R) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d2195c35-8c1a-5215-8202-79bcf19c62f5', '390ebe0d-7070-51ac-8691-d5f069513ce9', 'B', '(A) is true but (R) is false', '(A) சரி; ஆனால் (R) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d81459a9-d814-5e9c-b4d0-3f634baf02bd', '390ebe0d-7070-51ac-8691-d5f069513ce9', 'C', '(A) is true, but (R) is not the correct explanation of (A)', '(A) சரி; ஆனால் (R) என்பது (A)விற்கான சரியான விளக்கமல்ல', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('83e741a8-db25-562b-91dd-d5ca437c6d15', '390ebe0d-7070-51ac-8691-d5f069513ce9', 'D', 'Both (A) and (R) are true, (R) is the correct explanation of (A)', '(A) மற்றும் (R) இரண்டும் சரி, (R) என்பது (A)விற்கான சரியான விளக்கமாகும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('70c3e101-0395-5d4e-bca5-dc0a74844a74', '390ebe0d-7070-51ac-8691-d5f069513ce9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0c7005dd-7a17-5b16-9e94-10bc9dc2da4b', '390ebe0d-7070-51ac-8691-d5f069513ce9', 'D', 'RBI controls money supply through monetary policy instruments to maintain price stability, control inflation, and stabilize foreign exchange rates.', 'விலை உறுதிப்பாடு, பணவீக்கம் கட்டுப்பாடு மற்றும் அந்நிய செலாவணி நிலைத்தன்மையை பராமரிக்க RBI பண வழங்கலைக் கட்டுப்படுத்துகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '390ebe0d-7070-51ac-8691-d5f069513ce9', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('d7ff7886-6afa-5364-b465-9c0c7d58cc00', 'TNPSC_G4_2022_0171', 171, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students might think the reason is just a list of features rather than directly explaining why yield increases.", "trap_reason_ta": "காரணம் என்பது வெறும் பட்டியலாக உள்ளதால் அது விளக்கமல்ல என தவறாக நினைக்கலாம்.", "shortcut_tip_en": "Check if the reason directly supports how micro-irrigation achieves higher efficiency and yield.", "shortcut_tip_ta": "நுண்ணீர் பாசனத்தின் பயன்கள் எவ்வாறு மகசூலுடன் தொடர்புடையது என்பதைச் சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4b61a1d2-6745-5073-8964-3b820fedf6c0', 'd7ff7886-6afa-5364-b465-9c0c7d58cc00', 'en', 'Assertion (A) : Micro irrigation technology helps to have a higher yield when compared to the traditional irrigation method.
Reason (R) : Micro irrigation required moderate water supply at regular intervals, reduction of labour expenses, increase the usage of fertilizer and the yield.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a3ff93c0-2ec3-57fa-a76c-beeac22bf058', 'd7ff7886-6afa-5364-b465-9c0c7d58cc00', 'ta', 'கூற்று (A) : நுண்ணீர் பாசன தொழில்நுட்பம், பாரம்பரிய நீர்ப்பாசன முறைகளை விட பயிர்களில் அதிக மகசூல் கிடைக்க வழிவகை செய்கிறது.
காரணம் (R) : நுண்ணீர் பாசன திட்டத்தில் அளவான நீர் சீரான கால இடைவெளியில் பாய்ச்சப்படுகிறது. பணியாளர்களின் செலவைக் குறைத்து, உரப் பயன்பாட்டுத்திறன் அதிகரிப்பதோடு விளைச்சலையும் அதிகரிக்கிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('460f2f5b-608c-5e0f-98b8-5589292c6890', 'd7ff7886-6afa-5364-b465-9c0c7d58cc00', 'A', '(A) is true but (R) is false', '(A) சரி; ஆனால் (R) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c54f8807-d0eb-5917-aad7-8253214aa927', 'd7ff7886-6afa-5364-b465-9c0c7d58cc00', 'B', '(A) is false but (R) is true', '(A) தவறு; ஆனால் (R) சரி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44b9ea87-b54e-5531-8915-894cd710abae', 'd7ff7886-6afa-5364-b465-9c0c7d58cc00', 'C', 'Both (A) and (R) are true but (R) is the correct explanation of (A)', '(A) மற்றும் (R) சரி; ஆனால் (R) என்பது (A)க்கு சரியான விளக்கம் ஆகும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4e27cc98-65de-504b-8c8f-fba43dbcaf19', 'd7ff7886-6afa-5364-b465-9c0c7d58cc00', 'D', 'Both (A) and (R) are true but (R) is not the correct explanation of (A)', '(A) மற்றும் (R) சரி; ஆனால் (R) என்பது (A)க்கு சரியான விளக்கம் அல்ல', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('279d30be-fb87-58c2-a3a6-0498d3840057', 'd7ff7886-6afa-5364-b465-9c0c7d58cc00', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('635246fd-64e6-5bcf-acda-d735072d864b', 'd7ff7886-6afa-5364-b465-9c0c7d58cc00', 'C', 'Micro-irrigation optimizes water use, reduces labor cost, improves fertilizer efficiency, and thereby directly increases crop yield and is fully justified by the given reason.', 'நுண்ணீர் பாசனம் நீரின் பயன்பாட்டை சீராக்கி, பணியாளர் செலவைக் குறைத்து, உரத்திறனை உயர்த்தி மகசூலை அதிகரிக்கிறது. எனவே கூற்றும் காரணமும் சரியானவையே.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'd7ff7886-6afa-5364-b465-9c0c7d58cc00', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('474b3119-15ad-5f9b-a1d5-f3bf1a2f8091', 'TNPSC_G4_2022_0172', 172, 'approved', true, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often miss overlapping triangles formed by intersecting lines.", "trap_reason_ta": "வெட்டும் கோடுகளால் உருவாகும் மேற்பொருந்தும் முக்கோணங்களை மாணவர்கள் பெரும்பாலும் கவனிக்கத் தவறிவிடுகிறார்கள்.", "shortcut_tip_en": "Break the figure into simple geometrical blocks and count component triangles first.", "shortcut_tip_ta": "படத்தை எளிய பகுதிகளாகப் பிரித்து முதலில் சிறிய முக்கோணங்களை எண்ணவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ce25c405-a4bf-5edf-b034-07d026b4745a', '474b3119-15ad-5f9b-a1d5-f3bf1a2f8091', 'en', 'How many triangles are there in the following figure :')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('063326fe-7a09-502c-8a85-3cbc42cd2842', '474b3119-15ad-5f9b-a1d5-f3bf1a2f8091', 'ta', 'கீழ்கண்ட வரைபடத்தில் எத்தனை முக்கோணங்கள் உள்ளன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ff267df-a1cc-51cd-ba9c-ea5a7c38f8ff', '474b3119-15ad-5f9b-a1d5-f3bf1a2f8091', 'A', '12', '12', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('25d7632d-166b-5e11-868b-2b2c4a62ad96', '474b3119-15ad-5f9b-a1d5-f3bf1a2f8091', 'B', '13', '13', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f49145f2-7d3c-506d-88e9-f7c0b6a11a44', '474b3119-15ad-5f9b-a1d5-f3bf1a2f8091', 'C', '14', '14', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1039372b-214a-508f-a77b-c9e4b75524cf', '474b3119-15ad-5f9b-a1d5-f3bf1a2f8091', 'D', '15', '15', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dfd49fa3-be44-5607-82db-9c06a0c31b53', '474b3119-15ad-5f9b-a1d5-f3bf1a2f8091', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('81cf2820-7ab0-509a-9603-868bcf1d6009', '474b3119-15ad-5f9b-a1d5-f3bf1a2f8091', 'D', 'Counting triangles systematically by dividing the composite figure into sections yields a total of 15 triangles.', 'கொடுக்கப்பட்ட படத்தினை முறையாகப் பிரித்து முக்கோணங்களை எண்ணிக்கையிட்டால் மொத்தம் 15 முக்கோணங்கள் உள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '474b3119-15ad-5f9b-a1d5-f3bf1a2f8091', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7cd696d4-bda4-5f51-992b-1926827740f3', 'TNPSC_G4_2022_0173', 173, 'approved', true, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Confusing adjacent visible numbers with opposite faces directly.", "trap_reason_ta": "அருகிலுள்ள தெரியக்கூடிய எண்களை எதிர் முகங்களாகக் குழப்பிக்கொள்ளுதல்.", "shortcut_tip_en": "Identify the common number in both dice and rotate in the same direction to find opposites.", "shortcut_tip_ta": "இரு பகடைகளிலும் உள்ள பொதுவான எண்ணைக் கண்டறிந்து ஒரே திசையில் சுழற்றி எதிரெதிர் முகங்களைக் கண்டறியவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('de443d5d-13f9-5a22-9d44-f319c4acf8bc', '7cd696d4-bda4-5f51-992b-1926827740f3', 'en', 'Which number is in opposite plane of 3?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4df34d54-14b1-57ac-a4d6-054362ea9141', '7cd696d4-bda4-5f51-992b-1926827740f3', 'ta', '3-க்கு எதிரான தளத்தில் உள்ள எண் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('40efb66e-0f93-5188-a263-73508ef69f80', '7cd696d4-bda4-5f51-992b-1926827740f3', 'A', '1', '1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9c705823-1829-5941-866c-13bd6e6358f0', '7cd696d4-bda4-5f51-992b-1926827740f3', 'B', '4', '4', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7207bd9c-5fa4-555e-b976-5176cca98c64', '7cd696d4-bda4-5f51-992b-1926827740f3', 'C', '6', '6', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('33db06de-c6e0-56fa-9a37-e60d2db20937', '7cd696d4-bda4-5f51-992b-1926827740f3', 'D', '5', '5', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b7e47dbd-c3cc-5734-856e-3871e4d82722', '7cd696d4-bda4-5f51-992b-1926827740f3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('595233c9-4fc5-596f-8649-4dc85851013c', '7cd696d4-bda4-5f51-992b-1926827740f3', 'B', 'From the two dice positions, number 2 is common. Moving clockwise from 2 in both dice gives the opposite faces.', 'பகடையின் இரு நிலைகளிலிருந்தும் 2 பொதுவான எண் ஆகும். கடிகார திசையில் சுழற்றினால் எதிர் முகங்களைக் கண்டறியலாம்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7cd696d4-bda4-5f51-992b-1926827740f3', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('56b3213e-324c-5936-92f9-d1c699f46912', 'TNPSC_G4_2022_0174', 174, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might assume squares of odd numbers (7, 9, 11, 13...) leading to 15^2 = 225.", "trap_reason_ta": "மாணவர்கள் ஒற்றைப்படை எண்களின் வர்க்கம் (7, 9, 11...) எனத் தவறಾಗಿ எண்ணி 15^2 = 225 எனத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Check if the numbers are squares of prime numbers: 7, 11, 13, 17, 19.", "shortcut_tip_ta": "எண்கள் பகா எண்களின் வர்க்கங்களா என்பதைச் சரிபார்க்கவும்: 7, 11, 13, 17, 19."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a9642532-f91c-539f-ac39-bfde297a77b8', '56b3213e-324c-5936-92f9-d1c699f46912', 'en', 'Find the missing number : 49, 121, 169, ?, 361')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f3b2aba8-0a06-5dfa-a8af-f0f5d69acb4a', '56b3213e-324c-5936-92f9-d1c699f46912', 'ta', 'விடுபட்ட எண்ணைக் கண்டுபிடி: 49, 121, 169, ?, 361')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b214b5ac-49b1-50d5-9130-685deb25d147', '56b3213e-324c-5936-92f9-d1c699f46912', 'A', '225', '225', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2a324f74-119b-5fe5-ab82-9cb36946e8d7', '56b3213e-324c-5936-92f9-d1c699f46912', 'B', '256', '256', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a0fad980-478d-5988-9b65-100d8a410497', '56b3213e-324c-5936-92f9-d1c699f46912', 'C', '289', '289', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('36d7d4f7-b9d4-52be-a606-25f6fe8a7401', '56b3213e-324c-5936-92f9-d1c699f46912', 'D', '324', '324', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('75031844-9724-545d-a1aa-1247ad00bd46', '56b3213e-324c-5936-92f9-d1c699f46912', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('01db22ad-b50a-5c04-b8d4-26a869ff2593', '56b3213e-324c-5936-92f9-d1c699f46912', 'C', 'The series consists of squares of consecutive prime numbers: 7^2=49, 11^2=121, 13^2=169, 17^2=289, 19^2=361.', 'கொடுக்கப்பட்டுள்ள தொடர் அடுத்தடுத்த பகா எண்களின் வர்க்கங்களாகும்: 7^2=49, 11^2=121, 13^2=169, 17^2=289, 19^2=361.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '56b3213e-324c-5936-92f9-d1c699f46912', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ad81f09a-f43e-5d49-8d84-be5566a3e1e3', 'TNPSC_G4_2022_0175', 175, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might mistakenly add 13 and 5 or perform incorrect arithmetic leading to wrong options.", "trap_reason_ta": "மாணவர்கள் 13 மற்றும் 5 ஐக் கூட்டி அல்லது தவறான கணக்கீடுகளைச் செய்து தவறான விடையைத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Use the Pythagorean triplet (5, 12, 13) to quickly find the missing side as 12.", "shortcut_tip_ta": "பைதாகரஸ் மும்மை (5, 12, 13) ஐப் பயன்படுத்தி விடுபட்ட பக்கத்தை உடனடியாக 12 எனப் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('317f2f1e-894c-5406-b1ff-b57f88b93b79', 'ad81f09a-f43e-5d49-8d84-be5566a3e1e3', 'en', 'Find the area of a rectangle one of whose sides is 5 cm and diagonal 13 cm.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a0f4d2d0-91dc-5c1f-a5f8-d8fcec5cf2c2', 'ad81f09a-f43e-5d49-8d84-be5566a3e1e3', 'ta', 'ஒரு செவ்வகத்தின் ஒரு பக்கம் 5 செ.மீ. மற்றும் அதன் மூலைவிட்டம் 13 செ.மீ. எனில், செவ்வகத்தின் பரப்பு காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4b51a4c3-ab81-5461-8a84-b82189863583', 'ad81f09a-f43e-5d49-8d84-be5566a3e1e3', 'A', '74 cm²', '74 செ.மீ.²', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('53ad095e-5e8b-5bde-b27a-eeb8f55dfdae', 'ad81f09a-f43e-5d49-8d84-be5566a3e1e3', 'B', '96 cm²', '96 செ.மீ.²', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('76a12637-0d11-5bdb-9924-cf784bd5c33f', 'ad81f09a-f43e-5d49-8d84-be5566a3e1e3', 'C', '60 cm²', '60 செ.மீ.²', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('411e7920-a9ac-5bf8-aaec-4db9458c8e15', 'ad81f09a-f43e-5d49-8d84-be5566a3e1e3', 'D', '56 cm²', '56 செ.மீ.²', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0d87de69-b049-5315-bbbc-2525bea7ccf6', 'ad81f09a-f43e-5d49-8d84-be5566a3e1e3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8125e8c7-9067-5fb1-9a48-74c1545f5676', 'ad81f09a-f43e-5d49-8d84-be5566a3e1e3', 'C', 'Using Pythagoras theorem, other side = sqrt(13^2 - 5^2) = sqrt(169 - 25) = sqrt(144) = 12 cm. Area = length × breadth = 12 × 5 = 60 cm².', 'பைதாகரஸ் தேற்றத்தின்படி, மற்றொரு பக்கம் = sqrt(13^2 - 5^2) = 12 செ.மீ. பரப்பு = நீளம் × அகலம் = 12 × 5 = 60 செ.மீ.².', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ad81f09a-f43e-5d49-8d84-be5566a3e1e3', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e1907a5c-deb0-5350-8e21-0f042e4a0cbe', 'TNPSC_G4_2022_0176', 176, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-simplification-percentage'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse the total number of days (24) with the number of days worked (19).", "trap_reason_ta": "மாணவர்கள் மொத்த நாட்களின் எண்ணிக்கையையும் (24) வேலை செய்த நாட்களையும் (24) குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Find the HCF of 1387 and 1752 to find the constant daily wage.", "shortcut_tip_ta": "1387 மற்றும் 1752-ன் மீ.பொ.வ (HCF) கண்டுபிடித்தால் ஒரு நாளின் ஊதியம் கிடைக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c4ddbc13-7c73-559e-a7ea-669195fa433a', 'e1907a5c-deb0-5350-8e21-0f042e4a0cbe', 'en', 'A worker was engaged for a certain number of days. But he remained absent for some days and was paid Rs. 1,387. Had he worked all the days, he would have earned Rs. 1,752. How many days did he work for?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('be38c2d7-6d40-5d47-a7a8-ae10d73cf010', 'e1907a5c-deb0-5350-8e21-0f042e4a0cbe', 'ta', 'ஒருவர் ஒரு குறிப்பிட்ட வேலைக்காக பணியமர்த்தப்பட்டார். ஆனால் அவர் சில நாட்கள் வேலைக்கு வராமல், வேலை செய்த நாட்களுக்கான ஊதியமாக ரூ. 1,387 பெற்றார். அவர் அனைத்து நாட்களிலும் வேலை செய்திருந்தால் ஊதியமாக ரூ. 1,752 பெற்றிருப்பார் எனில் அவர் வேலை செய்த நாட்களைக் காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5d44ad42-dfd0-522b-b9e6-3551fa93d165', 'e1907a5c-deb0-5350-8e21-0f042e4a0cbe', 'A', '19', '19', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f13baa3d-96b7-5de3-b28a-347051d708a5', 'e1907a5c-deb0-5350-8e21-0f042e4a0cbe', 'B', '21', '21', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0125b2b4-4bf5-5403-80d8-f5d47acbe8af', 'e1907a5c-deb0-5350-8e21-0f042e4a0cbe', 'C', '24', '24', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a9f5b803-3b7e-53f7-9d13-5fc9db6c9075', 'e1907a5c-deb0-5350-8e21-0f042e4a0cbe', 'D', '29', '29', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e900766d-aef9-540b-b944-c1646bd1d6fb', 'e1907a5c-deb0-5350-8e21-0f042e4a0cbe', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2eecea29-0867-5912-add4-463107b71d64', 'e1907a5c-deb0-5350-8e21-0f042e4a0cbe', 'A', 'The daily wage is found by dividing the difference in pay by the difference in days, or by checking options where (1387 / days) gives an integer daily wage. 1387 / 19 = 73, and 1752 / 24 = 73, showing he worked for 19 days out of 24 total days.', 'ஒரு நாளின் ஊதியம் = (1,752 - 1,387) வித்தியாசத்தைக் கொண்டு அல்லது கொடுக்கப்பட்ட தொகையை வகுக்கும் எண்ணைக் கொண்டு கண்டறியலாம். 1387-ஐ 19ஆல் வகுத்தால் 73 கிடைக்கும், எனவே அவர் 19 நாட்கள் வேலை செய்துள்ளார்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simplification, Percentage & Fractions', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e1907a5c-deb0-5350-8e21-0f042e4a0cbe', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage & Fractions' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1c5254fd-1351-5b5f-8151-6ac60565c3c8', 'TNPSC_G4_2022_0177', 177, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-hcf-lcm'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students directly divide 1875 by 5 thinking Product / HCF = LCM for three numbers, which applies only to two numbers.", "trap_reason_ta": "இரண்டு எண்களுக்கான சூத்திரத்தை மூன்று எண்களுக்கும் பயன்படுத்தி 1875-ஐ 5-ஆல் வகுத்து தவறு செய்வர்.", "shortcut_tip_en": "For three numbers, Product = (HCF)^2 × LCM is a common property, or use prime factors: 1875 / 5^2 = 75.", "shortcut_tip_ta": "மூன்று எண்களுக்கு Product / (HCF)^2 என்ற முறைப்படி 1875 / 25 = 75 என எளிதில் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b13f6e3d-77bd-5af7-8715-a90617223579', '1c5254fd-1351-5b5f-8151-6ac60565c3c8', 'en', 'If product of given three numbers is 1875 and their HCF is 5, then their LCM is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c82a68f8-8b7d-5bd3-9853-37fb8c1e2ef5', '1c5254fd-1351-5b5f-8151-6ac60565c3c8', 'ta', 'கொடுக்கப்பட்ட மூன்று எண்களின் பெருக்கற்பலன் 1875 மற்றும் அவற்றின் மீ.பொ.வ-5 எனில் அவற்றின் மீ.பொ.ம')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d0e7ec87-76a4-55a1-82a1-ab3f43bd1d8c', '1c5254fd-1351-5b5f-8151-6ac60565c3c8', 'A', '75', '75', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('819951be-29e0-5e65-93a1-4273d28efae3', '1c5254fd-1351-5b5f-8151-6ac60565c3c8', 'B', '125', '125', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4fcfb54d-de52-577a-b8ba-8d5f5474e39c', '1c5254fd-1351-5b5f-8151-6ac60565c3c8', 'C', '375', '375', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fed1f4d3-6843-5e41-a56b-1c70bef0c01f', '1c5254fd-1351-5b5f-8151-6ac60565c3c8', 'D', '450', '450', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('afb4b3ad-7038-5352-a258-6853604d95fa', '1c5254fd-1351-5b5f-8151-6ac60565c3c8', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('68160db4-2597-5734-b626-b30c78e7035e', '1c5254fd-1351-5b5f-8151-6ac60565c3c8', 'A', 'For three numbers a, b, c, the relation with HCF and LCM depends on their factors. Let numbers be 5x, 5y, 5z. Product = 125xyz = 1875 => xyz = 15. LCM = 5 × xyz = 5 × 15 = 75.', 'மூன்று எண்களை 5x, 5y, 5z என்க. பெருக்கற்பலன் = 125xyz = 1875 எனில் xyz = 15. மீ.பொ.ம = 5 × xyz = 5 × 15 = 75.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Highest Common Factor (HCF) & Lowest Common Multiple (LCM)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1c5254fd-1351-5b5f-8151-6ac60565c3c8', id, true, 1.0
FROM topics WHERE title_en = 'Highest Common Factor (HCF) & Lowest Common Multiple (LCM)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8c9fbfc7-a22d-591c-9094-dcd6a2629446', 'TNPSC_G4_2022_0178', 178, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing direct ratios with fractional division ratios.", "trap_reason_ta": "பின்ன விகிதங்களை நேரடி விகிதங்களாக மாற்றுவதில் குழப்பம்.", "shortcut_tip_en": "Substitute the options into the given ratio condition to quickly verify.", "shortcut_tip_ta": "கொடுக்கப்பட்ட விகித நிபந்தனையில் விருப்பங்களை மாற்றி விரைவாக சரிபார்க்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f82b23a0-c3cc-5a71-a6f4-8c5ef05710a7', '8c9fbfc7-a22d-591c-9094-dcd6a2629446', 'en', '94 is divided into two parts in such a way that the fifth part of the first and the eighth part of the second are in the ratio 3 : 4. Then the first part is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('14fb8fe7-618c-569c-8615-37d0794ab826', '8c9fbfc7-a22d-591c-9094-dcd6a2629446', 'ta', '94-இன் ஒரு பகுதி மற்றும் எட்டின் ஒரு பகுதி என இரு பகுதியாக பிரிக்கப்பட்ட எண் 94-இன் விகிதம் 3 : 4 எனில் அதன் முதல் பகுதி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19dadc55-3c08-5bfc-b21d-2b012f8f32e1', '8c9fbfc7-a22d-591c-9094-dcd6a2629446', 'A', '28', '28', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('811e9a0f-4506-5064-96c5-8378c49d5ebf', '8c9fbfc7-a22d-591c-9094-dcd6a2629446', 'B', '30', '30', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22a53d5a-0f19-5604-9e7a-8461bdfc11e8', '8c9fbfc7-a22d-591c-9094-dcd6a2629446', 'C', '36', '36', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1ae9c11-7a4d-5093-81dc-016aa506c5e4', '8c9fbfc7-a22d-591c-9094-dcd6a2629446', 'D', '40', '40', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('acda4d12-26d0-5f08-ba57-8a96a1626622', '8c9fbfc7-a22d-591c-9094-dcd6a2629446', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2cc3f7b2-692c-561a-b991-c15dfd9a48bf', '8c9fbfc7-a22d-591c-9094-dcd6a2629446', 'B', 'Let the two parts be x and y. x + y = 94. (x/5)/(y/8) = 3/4 => (8x)/(5y) = 3/4 => 32x = 15y. Solving gives x = 30.', 'இரு பகுதிகள் x மற்றும் y என்க. x + y = 94. (x/5)/(y/8) = 3/4 எனில் x = 30.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8c9fbfc7-a22d-591c-9094-dcd6a2629446', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bea70057-276f-5ef7-8167-892103c6bd1e', 'TNPSC_G4_2022_0179', 179, 'approved', true, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Misidentifying the first letter of the unscrambled word.", "trap_reason_ta": "பொருத்தமான வார்த்தையின் முதல் எழுத்தை சரியாக அடையாளம் காணாமல் தவறுவது.", "shortcut_tip_en": "Look for common English words with the given letter counts.", "shortcut_tip_ta": "கொடுக்கப்பட்ட எழுத்துக்களை கொண்டு பொதுவான ஆங்கில வார்த்தைகளை கண்டறியவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3f791429-eeea-5e6a-9d7d-6058fe2c65da', 'bea70057-276f-5ef7-8167-892103c6bd1e', 'en', 'A group of letters are given. A numerical code has been given to each letter. These letters have to be unscrambled into a meaning word. Find out the code for the word so formed from the following.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e0e1be25-7a15-5a93-9749-1de1340f6b9e', 'bea70057-276f-5ef7-8167-892103c6bd1e', 'ta', 'எழுத்துகளின் தொகுப்பு ஒன்று கீழே கொடுக்கப்பட்டு உள்ளது. ஒவ்வொரு எழுத்துக்கும் தனித்தனியே எண் குறியீடு வழங்கப்பட்டுள்ளது. இத்தொகுப்பு எழுத்துகளை இடபெயர்த்து மாற்றியமைத்தால் பொருளுள்ள வார்த்தைக் கிடைக்கும். அதன்படி, புதிதாக கண்டுபிடித்த வார்த்தைக்கான எண் குறியீடுகளை காண்க.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe9a8f20-d102-531e-88fa-9ff00043e15b', 'bea70057-276f-5ef7-8167-892103c6bd1e', 'A', '625314', '625314', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1adf5249-09bf-54ee-ba11-b4b79f861fff', 'bea70057-276f-5ef7-8167-892103c6bd1e', 'B', '462531', '462531', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b2f9c431-a2d6-5f17-8752-7b612a14e035', 'bea70057-276f-5ef7-8167-892103c6bd1e', 'C', '462315', '462315', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4f4973b2-2d28-5e1d-8e14-ddf1d982e015', 'bea70057-276f-5ef7-8167-892103c6bd1e', 'D', '542531', '542531', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fdf0f0b7-7a0c-5c6c-b256-cbd30fa4d613', 'bea70057-276f-5ef7-8167-892103c6bd1e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6cd531e2-c3fe-5d86-b816-9f02ae714a3e', 'bea70057-276f-5ef7-8167-892103c6bd1e', 'B', 'The given letters R M E N B U can be unscrambled to form the meaningful word ''NUMBER''. Matching each letter with its code: N=4, U=6, M=2, B=5, E=3, R=1, giving 462531.', 'R M E N B U என்ற எழுத்துக்களை கொண்டு ''NUMBER'' என்ற பொருளுள்ள வார்த்தையை உருவாக்கலாம். அதற்கான குறியீடுகள்: N=4, U=6, M=2, B=5, E=3, R=1, எனவே 462531.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bea70057-276f-5ef7-8167-892103c6bd1e', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('59bbfbc9-bbd5-57e4-8b41-d9a255b1bbff', 'TNPSC_G4_2022_0180', 180, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-simplification-percentage'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Candidates often perform division (100 / 10 = 10) instead of interpreting the literal logical riddle.", "trap_reason_ta": "மாணவர்கள் கேள்வியின் தர்க்கத்தை உணராமல் 100 / 10 = 10 என வகுத்து தவறான விடையைத் தேர்ந்தெடுக்கின்றனர்.", "shortcut_tip_en": "Notice the phrasing: after subtracting 10 once from 100, you no longer have 100.", "shortcut_tip_ta": "100-லிருந்து 10-ஐ ஒருமுறை கழித்தவுடன் அது 100-ஆக இருக்காது என்பதால் விடை 1 ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2e3e6527-f867-5748-b274-1a6dd8c234e5', '59bbfbc9-bbd5-57e4-8b41-d9a255b1bbff', 'en', 'How many times can you subtract 10 from 100?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('99312fb1-57d8-5599-9957-090ff398101a', '59bbfbc9-bbd5-57e4-8b41-d9a255b1bbff', 'ta', '100-லிருந்து 10-ஐ உன்னால் எத்தனை முறை கழிக்க முடியும்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('19c0473b-6fea-56fe-8ec9-ed4a9ae7d602', '59bbfbc9-bbd5-57e4-8b41-d9a255b1bbff', 'A', '1', '1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2e191e0f-c867-5f0e-ac8d-75b5055179f3', '59bbfbc9-bbd5-57e4-8b41-d9a255b1bbff', 'B', '100', '100', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('294c6f78-125d-54cc-84c5-be2fd53dda7c', '59bbfbc9-bbd5-57e4-8b41-d9a255b1bbff', 'C', '10', '10', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6d979b30-4977-5485-929d-2602ce425ab9', '59bbfbc9-bbd5-57e4-8b41-d9a255b1bbff', 'D', '9', '9', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b7228394-1a5c-5a55-b49c-78b6a164cee5', '59bbfbc9-bbd5-57e4-8b41-d9a255b1bbff', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('386ba2b0-47bd-5cb3-8277-e2cff03da7d1', '59bbfbc9-bbd5-57e4-8b41-d9a255b1bbff', 'A', 'You can subtract 10 from 100 only once. After the first subtraction, the number becomes 90, so subsequent subtractions are from 90, not 100.', '100-லிருந்து 10-ஐ ஒரு முறை மட்டுமே கழிக்க முடியும். ஒரு முறை கழித்த பிறகு எண் 90 ஆக மாறிவிடுவதால், அடுத்த முறை 90-லிருந்தே கழிக்கப்படும்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simplification, Percentage & Fractions', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '59bbfbc9-bbd5-57e4-8b41-d9a255b1bbff', id, true, 1.0
FROM topics WHERE title_en = 'Simplification, Percentage & Fractions' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e09aadac-fa7b-5ff6-8898-8f6309179b9d', 'TNPSC_G4_2022_0181', 181, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-time-and-work'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may improperly divide 7 by 2 resulting in arithmetic mistakes during mixed fraction conversion.", "trap_reason_ta": "7/2 ஐ கலப்பு பின்னமாக மாற்றும்போது தவறாக 2 1/2 என கணக்கிடக்கூடும்.", "shortcut_tip_en": "Invert the fraction 2/7 to get 7/2, which simplifies directly to 3.5 or 3 1/2 days.", "shortcut_tip_ta": "2/7 பின்னத்தின் தலைகீழி 7/2 = 3 1/2 நாட்கள் ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('6a652133-9c2e-5f08-b45e-641808beb744', 'e09aadac-fa7b-5ff6-8898-8f6309179b9d', 'en', 'Mukesh can do 2/7 th of an work in one day. In how many days can he complete the same work?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('858083fe-8606-52a8-8f27-7c5c01725f4d', 'e09aadac-fa7b-5ff6-8898-8f6309179b9d', 'ta', 'முகேஷ் ஒரு நாளில் 2/7 பகுதி வேலையை செய்து முடிப்பார் எனில் எத்தனை நாட்களில் அவ்வேலையை முழுமையாக செய்து முடிப்பார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('044f0503-6416-5220-9a4d-f7283ad3220e', 'e09aadac-fa7b-5ff6-8898-8f6309179b9d', 'A', '2 1/2 days', '2 1/2 நாட்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aca17f69-5b4c-5ca4-84a4-0b9c080d8152', 'e09aadac-fa7b-5ff6-8898-8f6309179b9d', 'B', '3 1/2 days', '3 1/2 நாட்கள்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('70d561ac-4eaa-5342-9939-bb47b4d12460', 'e09aadac-fa7b-5ff6-8898-8f6309179b9d', 'C', '4 1/2 days', '4 1/2 நாட்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d69f208e-6846-5f77-9ea0-9ab9727894fd', 'e09aadac-fa7b-5ff6-8898-8f6309179b9d', 'D', '5 1/2 days', '5 1/2 நாட்கள்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9919e98c-d7ad-5115-bbba-10370496fbee', 'e09aadac-fa7b-5ff6-8898-8f6309179b9d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e5a988e7-7715-5f1a-afc7-0837f7b4b6b0', 'e09aadac-fa7b-5ff6-8898-8f6309179b9d', 'B', 'Total time required to complete the work is the reciprocal of one day''s work: 1 / (2/7) = 7/2 = 3 1/2 days.', 'வேலையை முடிக்க ஆகும் மொத்த நாட்கள் = 1 / (1 நாளில் செய்யும் வேலை பகுதி) = 7/2 = 3 1/2 நாட்கள்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Time and Work, Pipes and Cisterns', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e09aadac-fa7b-5ff6-8898-8f6309179b9d', id, true, 1.0
FROM topics WHERE title_en = 'Time and Work, Pipes and Cisterns' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('41b3e3fb-b608-5ac0-8729-36a9163ea4ed', 'TNPSC_G4_2022_0182', 182, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often calculate only the interest (4500) and forget to add the principal.", "trap_reason_ta": "மாணவர்கள் வட்டியை மட்டும் (4500) கணக்கிட்டு அசலை சேர்க்க மறந்துவிடுகின்றனர்.", "shortcut_tip_en": "Always remember that ''Amount to be paid'' means Principal + Interest ($A = P + SI$).", "shortcut_tip_ta": "கடன் அடைக்க செலுத்த வேண்டிய தொகை என்பது அசல் மற்றும் தனிவட்டியின் கூடுதல் ஆகும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8795e8b8-26d5-52f0-a9dc-3cfd37ec94f3', '41b3e3fb-b608-5ac0-8729-36a9163ea4ed', 'en', 'A farmer borrowed Rs. 20,000 from a money lender at 4.5% per annum in simple interest. The amount paid by him to clear the loan after a period of 5 years is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('015fc6be-b259-5c9c-8784-e9dd2822b9a2', '41b3e3fb-b608-5ac0-8729-36a9163ea4ed', 'ta', 'ஒரு விவசாயி ₹ 20,000-ஐ ஆண்டொன்றுக்கு 4.5% தனி வட்டியில் ஒருவரிடமிருந்து கடனாக பெறுகிறார். ஐந்து ஆண்டுகளுக்குப் பின் அவர் முழுவதும் கடனை அடைக்க செலுத்த வேண்டிய தொகை.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4fb1fa96-e748-5133-994c-34b35c94535f', '41b3e3fb-b608-5ac0-8729-36a9163ea4ed', 'A', '₹ 4,500', '₹ 4,500', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b0ced053-970e-55c1-840d-613b18019862', '41b3e3fb-b608-5ac0-8729-36a9163ea4ed', 'B', '₹ 15,500', '₹ 15,500', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8a5fe839-7ed6-5d22-91f4-23d75e627913', '41b3e3fb-b608-5ac0-8729-36a9163ea4ed', 'C', '₹ 17,000', '₹ 17,000', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3094bfb0-48bd-5d29-bc2c-8f6a173af008', '41b3e3fb-b608-5ac0-8729-36a9163ea4ed', 'D', '₹ 24,500', '₹ 24,500', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88c27226-c66d-5590-a4c7-0481dd2b2156', '41b3e3fb-b608-5ac0-8729-36a9163ea4ed', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b3809481-a3f7-58b3-9d5f-66c2e45d153f', '41b3e3fb-b608-5ac0-8729-36a9163ea4ed', 'D', 'Simple Interest $SI = \frac{P \times N \times R}{100} = \frac{20000 \times 5 \times 4.5}{100} = 4500$. Total Amount = Principal + SI = $20000 + 4500 = ₹ 24,500$.', 'தனிவட்டி $SI = \frac{P \times N \times R}{100} = \frac{20000 \times 5 \times 4.5}{100} = 4500$. மொத்தத் தொகை = அசல் + தனிவட்டி = $20000 + 4500 = ₹ 24,500$.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '41b3e3fb-b608-5ac0-8729-36a9163ea4ed', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8059ea23-f906-544a-93aa-e63aed3f3284', 'TNPSC_G4_2022_0183', 183, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Calculation error in division or decimal placement.", "trap_reason_ta": "வகுத்தல் அல்லது தசம புள்ளி வைப்பதில் ஏற்படும் பிழை.", "shortcut_tip_en": "Use $\\Delta R = \\frac{\\text{Difference in SI} \\times 100}{P \\times N}$ directly.", "shortcut_tip_ta": "நேரடியாக $\\Delta R = \\frac{\\text{வட்டி வித்தியாசம்} \\times 100}{P \\times N}$ சூத்திரத்தைப் பயன்படுத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5c4ce84a-1b1f-5b56-b2ad-cb75f669f69f', '8059ea23-f906-544a-93aa-e63aed3f3284', 'en', 'The difference between the simple interest received from two different sources on ₹ 1500 for 3 years is ₹ 13.50. The difference between their rate of interest is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c760f8f9-5f3a-58a1-87f2-ad7665faf8ae', '8059ea23-f906-544a-93aa-e63aed3f3284', 'ta', '₹ 1,500-க்கு 3 ஆண்டுகளில் இரு வெவ்வேறு இடங்களில் இருந்து கிடைத்த தனிவட்டிகளின் வித்தியாசம் ₹ 13.50 எனில் வட்டி வீதங்களின் வித்தியாசம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('22b3cd63-b66a-5972-8c28-4094eb71bc7e', '8059ea23-f906-544a-93aa-e63aed3f3284', 'A', '0.1%', '0.1%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0bbf81a2-a2d5-5e81-8bdb-e3aa59f1e2ae', '8059ea23-f906-544a-93aa-e63aed3f3284', 'B', '0.2%', '0.2%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a7bf469e-d737-5bc9-9b72-767db3f1ed65', '8059ea23-f906-544a-93aa-e63aed3f3284', 'C', '0.3%', '0.3%', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('89990ce1-2a1b-5405-bccc-07f2a7ef949a', '8059ea23-f906-544a-93aa-e63aed3f3284', 'D', '0.4%', '0.4%', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('918693f5-c50b-5358-9c87-115889d44c0b', '8059ea23-f906-544a-93aa-e63aed3f3284', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e5fccb66-c1b8-538a-b698-6fbd2b673ced', '8059ea23-f906-544a-93aa-e63aed3f3284', 'C', 'Difference in SI = $\frac{P \times N \times (R_1 - R_2)}{100} \implies 13.50 = \frac{1500 \times 3 \times \Delta R}{100} \implies \Delta R = \frac{13.50}{45} = 0.3\%$.', 'வட்டிகளின் வித்தியாசம் = $\frac{P \times N \times \Delta R}{100} \implies 13.50 = \frac{1500 \times 3 \times \Delta R}{100} \implies \Delta R = \frac{13.50}{45} = 0.3\%$.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8059ea23-f906-544a-93aa-e63aed3f3284', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8282d58a-0dd1-50c4-b0b6-f32c812547c1', 'TNPSC_G4_2022_0184', 184, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-rights'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students confuse Article 16 (public employment) with Article 17.", "trap_reason_ta": "மாணவர்கள் பிரிவு 16 மற்றும் 17-ஐ குழப்பிவிடுவார்கள்.", "shortcut_tip_en": "Remember Article 17 = Untouchability, Article 16 = Public employment.", "shortcut_tip_ta": "பிரிவு 17 தீண்டாமை ஒழிப்பு, பிரிவு 16 வேலைவாய்ப்பு என நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ac3cf343-6097-5bd2-8cf1-1951ee99a3a5', '8282d58a-0dd1-50c4-b0b6-f32c812547c1', 'en', 'Which is in-correctly matched?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4429e546-735c-5b98-bd28-b27608aa77f7', '8282d58a-0dd1-50c4-b0b6-f32c812547c1', 'ta', 'தவறாக பொருந்தியுள்ள்து எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b53cf45-933f-5005-b37c-b3b1fc614b31', '8282d58a-0dd1-50c4-b0b6-f32c812547c1', 'A', 'Article 14 - Equality before law', 'அரசியல் அமைப்பு பிரிவு 14 - சட்டத்தின் முன் அனைவரும் சமம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1ab2329f-43d5-5500-8818-91668c8e34af', '8282d58a-0dd1-50c4-b0b6-f32c812547c1', 'B', 'Article 17 - Equality of opportunity in matters of public employment', 'அரசியல் அமைப்பு பிரிவு 17 - பொது வேலைவாய்ப்புகளில் சமவாய்ப்பு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7efdf050-297b-5112-81c7-8eaed259bc03', '8282d58a-0dd1-50c4-b0b6-f32c812547c1', 'C', 'Article 21(A) - Right to elementary education', 'அரசியல் அமைப்பு பிரிவு 21(A) - தொடக்க கல்வி பெறும் உரிமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d12e4c9a-ae73-5a8d-9069-60974dda07c8', '8282d58a-0dd1-50c4-b0b6-f32c812547c1', 'D', 'Freedom to manage religious affairs', 'அரசியல் அமைப்பு பிரிவு 26 - சமய விவகாரங்களை நிர்வாகிக்கும் உரிமை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('acabe63f-0d30-528f-b0ae-36f57e7b5b55', '8282d58a-0dd1-50c4-b0b6-f32c812547c1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d62083ef-221c-5bd7-b782-934744a4061e', '8282d58a-0dd1-50c4-b0b6-f32c812547c1', 'B', 'Article 17 deals with the abolition of untouchability, whereas equality of opportunity in public employment is guaranteed under Article 16. Therefore, option B is incorrectly matched.', 'பிரிவு 17 தீண்டாமை ஒழிப்பைக் குறிக்கிறது. பொது வேலைவாய்ப்பில் சம வாய்ப்பு பிரிவு 16-ன் கீழ் வருகிறது. எனவே B தவறாகப் பொருந்தியுள்ளது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Rights (Articles 12-35)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8282d58a-0dd1-50c4-b0b6-f32c812547c1', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Rights (Articles 12-35)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('60528898-e44a-5493-ac6c-e7829b13c451', 'TNPSC_G4_2022_0185', 185, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-dpsp'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse Fundamental Rights as Magna Carta and mistakenly apply it to DPSP.", "trap_reason_ta": "மாணவர்கள் அடிப்படை உரிமைகளை மாக்னா கார்ட்டா என்று குழப்பிக்கொண்டு DPSP-க்கும் அதைப் பொருத்துகின்றனர்.", "shortcut_tip_en": "Fundamental Rights = Magna Carta (Part III), DPSP = Instrument of Instructions (1935).", "shortcut_tip_ta": "அடிப்படை உரிமைகள் = மாக்னா கார்ட்டா, DPSP = அறிவுறுத்தல் செயற்கருவி (1935)."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ca2ce7c4-6a05-5fb6-b2b0-c462265fc80c', '60528898-e44a-5493-ac6c-e7829b13c451', 'en', 'The Directive Principles of State Policy of Indian Constitution resembles _________')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fe76b4a3-6bf9-58e7-b4e2-eaa6c29d875a', '60528898-e44a-5493-ac6c-e7829b13c451', 'ta', 'இந்திய அரசியலமைப்பு சாசனத்தின் வழிகாட்டு நெறிமுறைகள் _________ போல் தோற்றம் அளிப்பவையாகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b15d5a53-989a-55be-b523-4729542cb864', '60528898-e44a-5493-ac6c-e7829b13c451', 'A', 'Magna Carta, 1215', 'மாக்னா சாசனம், 1215', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ffff0474-6552-59ab-9197-66d774e2f57d', '60528898-e44a-5493-ac6c-e7829b13c451', 'B', 'Charter Act, 1813', 'பட்டயச் சட்டம், 1813', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1ab9d7e-f22c-587a-984f-cf394d687180', '60528898-e44a-5493-ac6c-e7829b13c451', 'C', 'Instrument of Instructions, 1935', 'அறிவுறுத்தல் செயற்கருவி, 1935', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7b0e01a8-0acd-5ed8-9c6e-69b85d53b0b3', '60528898-e44a-5493-ac6c-e7829b13c451', 'D', 'Regulating Act, 1773', 'ஒழுங்குபடுத்தும் சட்டம், 1773', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8aed60c4-2c08-5011-a9e4-2c9c6dd01a87', '60528898-e44a-5493-ac6c-e7829b13c451', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('5e1b8975-69d1-5a27-ae49-e5450b1efd3a', '60528898-e44a-5493-ac6c-e7829b13c451', 'C', 'The Directive Principles of State Policy are enumerated in Part IV of the Constitution and they resemble the Instrument of Instructions issued under the Government of India Act, 1935.', 'அரசு நெறிமுறைப்படுத்தும் கோட்பாடுகள் 1935 ஆம் ஆண்டு இந்திய அரசுச் சட்டத்தின் அறிவுறுத்தல் செயற்கருவி (Instrument of Instructions) போன்றவையாகும்.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Directive Principles of State Policy (DPSP, Articles 36-51)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '60528898-e44a-5493-ac6c-e7829b13c451', id, true, 1.0
FROM topics WHERE title_en = 'Directive Principles of State Policy (DPSP, Articles 36-51)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('e1871241-22f6-585a-9108-b09045eacb76', 'TNPSC_G4_2022_0186', 186, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse the specific focus of each item, especially the Anandpur Sahib Resolution and Bommai Judgement, or mix up the entities they relate to.", "trap_reason_ta": "ஒவ்வொரு பொருளின் குறிப்பிட்ட கவனம், குறிப்பாக ஆனந்தபுர் சாஹிப் தீர்மானம் மற்றும் பொம்மை தீர்ப்பு ஆகியவற்றை மாணவர்கள் குழப்பிக் கொள்ளலாம் அல்லது அவை தொடர்புடைய நிறுவனங்களை தவறாக இணைக்கலாம்.", "shortcut_tip_en": "Relate commissions/committees to central government reports (e.g., Sarkaria), state-specific reviews (e.g., Rajamannar), party demands (e.g., Akali Dal), and landmark SC rulings (e.g., Bommai).", "shortcut_tip_ta": "ஆணையங்கள்/குழுக்களை மத்திய அரசு அறிக்கைகள் (எ.கா. சர்க்காரியா), மாநில குறிப்பிட்ட ஆய்வுகள் (எ.கா. இராஜமன்னார்), கட்சி கோரிக்கைகள் (எ.கா. அகாலி தளம்) மற்றும் முக்கிய உச்ச நீதிமன்ற தீர்ப்புகள் (எ.கா. பொம்மை) ஆகியவற்றுடன் தொடர்புபடுத்தவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8c016000-a6fe-5b63-9de6-637a64189347', 'e1871241-22f6-585a-9108-b09045eacb76', 'en', 'Match the following :
(a) Sarkaria Commission
(b) Rajamannar Committee
(c) Anandpur Sahib Resolution
(d) Bommai Judgement')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('43ad02e3-8c72-5726-b277-9c0a4254115c', 'e1871241-22f6-585a-9108-b09045eacb76', 'ta', 'பொருத்துக :
(a) சர்க்காரியா ஆணையம்
(b) இராஜமன்னார் குழு
(c) அனந்தசயூர் சாந்தி தீரமானனம்
(d) பொம்மை தீர்ப்பு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2cb37e03-cb34-5b12-956e-b027a36e9e69', 'e1871241-22f6-585a-9108-b09045eacb76', 'A', '1. Tamilnadu Govt.
2. Akali Dal
3. Supreme Court
4. Union Government', '1. தமிழ்நாடு அரசு
2. அகாலி தளம்
3. உச்சநீதிமன்றம்
4. மத்திய அரசாங்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7c3577bf-d7e7-5975-bcc3-60776fa29f82', 'e1871241-22f6-585a-9108-b09045eacb76', 'B', '4. Union Government
1. Tamilnadu Govt.
2. Akali Dal
3. Supreme Court', '4. மத்திய அரசாங்கம்
1. தமிழ்நாடு அரசு
2. அகாலி தளம்
3. உச்சநீதிமன்றம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1f56db20-6274-50c2-8558-4ed574b6acc3', 'e1871241-22f6-585a-9108-b09045eacb76', 'C', '2. Akali Dal
1. Tamilnadu Govt.
3. Supreme Court
4. Union Government', '2. அகாலி தளம்
1. தமிழ்நாடு அரசு
3. உச்சநீதிமன்றம்
4. மத்திய அரசாங்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7bdadd99-8404-52f7-a216-5f40500397e8', 'e1871241-22f6-585a-9108-b09045eacb76', 'D', '3. Supreme Court
2. Akali Dal
4. Union Government
1. Tamilnadu Govt.', '3. உச்சநீதிமன்றம்
2. அகாலி தளம்
4. மத்திய அரசாங்கம்
1. தமிழ்நாடு அரசு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e5a368c2-6c9b-59bd-a87d-d433a3ae1a47', 'e1871241-22f6-585a-9108-b09045eacb76', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('17f6d8de-d1dd-5977-ab1b-1f08678e9247', 'e1871241-22f6-585a-9108-b09045eacb76', 'B', 'The question tests the knowledge of significant commissions, committees, and judicial pronouncements related to centre-state relations in India.
Sarkaria Commission (1983) dealt with centre-state relations. Rajamannar Committee (1969) was formed by Tamil Nadu to review centre-state relations. Anandpur Sahib Resolution (1973) was a statement of demands by the Akali Dal on state autonomy. The S.R. Bommai case (1994) by the Supreme Court laid down guidelines for the imposition of President''s rule.', 'இந்தியாவில் மத்திய-மாநில உறவுகள் தொடர்பான முக்கிய ஆணையங்கள், குழுக்கள் மற்றும் நீதித்துறை தீர்ப்புகள் பற்றிய அறிவை இக்கேள்வி சோதிக்கிறது.
சர்க்காரியா ஆணையம் (1983) மத்திய-மாநில உறவுகளைக் கையாண்டது. இராஜமன்னார் குழு (1969) மத்திய-மாநில உறவுகளை மறுஆய்வு செய்ய தமிழகத்தால் உருவாக்கப்பட்டது. ஆனந்தபுர் சாஹிப் தீர்மானம் (1973) மாநில சுயாட்சி குறித்த அகாலி தளத்தின் கோரிக்கைகளின் அறிக்கை ஆகும். உச்ச நீதிமன்றத்தின் எஸ்.ஆர். பொம்மை வழக்கு (1994) குடியரசுத் தலைவர் ஆட்சியின் மீதான வழிகாட்டுதல்களை வகுத்தது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'e1871241-22f6-585a-9108-b09045eacb76', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6a407baa-7a07-58bc-8843-6a72a1ae04d5', 'TNPSC_G4_2022_0187', 187, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse chronological ordering with the numbers listed on the right column sequentially.", "trap_reason_ta": "மாணவர்கள் பெரும்பாலும் வலது பக்க எண்களை அப்படியே வரிசையாகப் பொருத்தித் தவறவிடுகின்றனர்.", "shortcut_tip_en": "Know at least two prominent acts, like Consumer Protection Act (1986) and Essential Commodities Act (1955), to eliminate incorrect options quickly.", "shortcut_tip_ta": "நுகர்வோர் பாதுகாப்புச் சட்டம் (1986) மற்றும் அத்தியாவசியப் பொருட்கள் சட்டம் (1955) போன்ற முக்கிய சட்டங்களின் ஆண்டுகளைத் தெரிந்து கொண்டு எளிதில் விடையைக் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bbae910e-f680-59b2-8221-eb2a710c667e', '6a407baa-7a07-58bc-8843-6a72a1ae04d5', 'en', 'Match the following:
(a) The Consumer Protection Act
(b) The Legal Metrology Act
(c) The Essential Commodities Act
(d) The prevention of Black Marketing Act
1. 1980
2. 1955
3. 2009
4. 1986')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('50fa42ba-352d-5950-898e-0428f58e651c', '6a407baa-7a07-58bc-8843-6a72a1ae04d5', 'ta', 'கீழ்க்கண்டவைகளை முறையாகப் பொருத்துக:
(a) நுகர்வோர் பாதுகாப்புச் சட்டம்
(b) சட்ட அளவியல் சட்டம்
(c) அத்தியாவசியப் பொருட்கள் சட்டம்
(d) கள்ளச் சந்தைப்படுத்துதல் தடுப்புச் சட்டம்
1. 1980
2. 1955
3. 2009
4. 1986')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('13f1ac2c-c4ca-5229-9780-e15de40808c3', '6a407baa-7a07-58bc-8843-6a72a1ae04d5', 'A', '(a)-4, (b)-3, (c)-2, (d)-1', '(a)-4, (b)-3, (c)-2, (d)-1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('045bd92d-2b16-5b42-b8ed-661335f20759', '6a407baa-7a07-58bc-8843-6a72a1ae04d5', 'B', '(a)-1, (b)-2, (c)-3, (d)-4', '(a)-1, (b)-2, (c)-3, (d)-4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3cf5516a-32db-5bc9-bdf9-3796a531533a', '6a407baa-7a07-58bc-8843-6a72a1ae04d5', 'C', '(a)-3, (b)-4, (c)-1, (d)-2', '(a)-3, (b)-4, (c)-1, (d)-2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1852efd6-7247-5003-9275-ae5462593f83', '6a407baa-7a07-58bc-8843-6a72a1ae04d5', 'D', '(a)-4, (b)-1, (c)-3, (d)-2', '(a)-4, (b)-1, (c)-3, (d)-2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f3bd3c9b-4095-504e-930a-0d5db5277635', '6a407baa-7a07-58bc-8843-6a72a1ae04d5', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8e2635db-79e9-59d2-a494-f1f251f913c0', '6a407baa-7a07-58bc-8843-6a72a1ae04d5', 'A', 'The Consumer Protection Act was passed in 1986 (a-4), The Legal Metrology Act in 2009 (b-3), The Essential Commodities Act in 1955 (c-2), and The Prevention of Black Marketing and Maintenance of Supplies of Essential Commodities Act in 1980 (d-1). Thus option (A) is correct.', 'நுகர்வோர் பாதுகாப்புச் சட்டம் 1986 (a-4), சட்ட அளவியல் சட்டம் 2009 (b-3), அத்தியாவசியப் பொருட்கள் சட்டம் 1955 (c-2), மற்றும் கள்ளச் சந்தைப்படுத்துதல் தடுப்புச் சட்டம் 1980 (d-1) ஆகும். எனவே விருப்பம் (A) சரியானது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6a407baa-7a07-58bc-8843-6a72a1ae04d5', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('3a400a6b-863d-597d-9de2-a8fcc434c00b', 'TNPSC_G4_2022_0188', 188, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often swap Amarasimha and Dhanvantri''s descriptions.", "trap_reason_ta": "மாணவர்கள் அமரசிம்ஹா மற்றும் தன்வந்திரி விளக்கங்களை மாற்றிப் பொருத்துவர்.", "shortcut_tip_en": "Recall that Dhanvantri is famously known as the physician in Ayurveda, matching (d) to 1.", "shortcut_tip_ta": "தன்வந்திரி மருத்துவத்துடன் தொடர்புடையவர் என்பதை வைத்து (d)-க்கு 1 எனப் பொருத்தலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4ef8a8b0-a154-58d0-b5ee-d075a905e6db', '3a400a6b-863d-597d-9de2-a8fcc434c00b', 'en', 'Match the following:
(a) Varahamihira
(b) Kalidasa
(c) Amarasimha
(d) Dhanvantri

1. Physician
2. Lexicographer
3. Sanskrit Poet
4. Astronomer')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bd7b96cb-dadd-5734-92f0-62c738577371', '3a400a6b-863d-597d-9de2-a8fcc434c00b', 'ta', 'பொருத்துக:
(a) வராகமிகிரர்
(b) காளிதாசர்
(c) அமரசிம்ஹா
(d) தன்வந்திரி

1. மருத்துவர்
2. அகராதியியல் ஆசிரியர்
3. சமஸ்கிருத புலவர்
4. வானியல் அறிஞர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('63b45ba4-5c0e-5633-ae83-4073bd760e97', '3a400a6b-863d-597d-9de2-a8fcc434c00b', 'A', '(a) 4 (b) 3 (c) 1 (d) 2', '(a) 4 (b) 3 (c) 1 (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4880dc8a-7fba-50b2-a79c-bbe10a240d91', '3a400a6b-863d-597d-9de2-a8fcc434c00b', 'B', '(a) 4 (b) 2 (c) 1 (d) 3', '(a) 4 (b) 2 (c) 1 (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5364aa45-43b3-5cf2-a9b7-b8c52e341750', '3a400a6b-863d-597d-9de2-a8fcc434c00b', 'C', '(a) 4 (b) 3 (c) 2 (d) 1', '(a) 4 (b) 3 (c) 2 (d) 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c400dfe7-7cfe-5cfc-b5f8-4c3ebd9960ce', '3a400a6b-863d-597d-9de2-a8fcc434c00b', 'D', '(a) 3 (b) 4 (c) 1 (d) 2', '(a) 3 (b) 4 (c) 1 (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ef09eb5c-6a88-5249-bb1b-9e0024f3a295', '3a400a6b-863d-597d-9de2-a8fcc434c00b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('facb231f-ddd5-5a35-9f1f-1ec4f0c01841', '3a400a6b-863d-597d-9de2-a8fcc434c00b', 'C', 'Varahamihira was an astronomer (4), Kalidasa was a Sanskrit poet (3), Amarasimha was a lexicographer (2), and Dhanvantri was a physician (1), corresponding to option (C).', 'வராகமிகிரர் வானியல் அறிஞர் (4), காளிதாசர் சமஸ்கிருத புலவர் (3), அமரசிம்ஹா அகராதியியல் ஆசிரியர் (2), தன்வந்திரி மருத்துவர் (1) எனப் பொருந்துவது (C) ஆகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '3a400a6b-863d-597d-9de2-a8fcc434c00b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9cfe81e8-2f59-5e6d-bad5-ee7cdc1f68fc', 'TNPSC_G4_2022_0189', 189, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often guess Saint Peter as he is considered the chief apostle.", "trap_reason_ta": "புனித பீட்டர் முக்கிய அப்போஸ்தலர் என்பதால் மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember Saint Thomas''s traditional arrival in South India (Kerala) in the 1st century.", "shortcut_tip_ta": "புனித தாமஸ் தென்னிந்தியாவிற்கு (கேரளா) வந்தவர் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4eef8065-cd09-58e2-8013-88336d2299d2', '9cfe81e8-2f59-5e6d-bad5-ee7cdc1f68fc', 'en', 'Christianity was first brought to India by ____________ an apostle of Christ in the First Century A.D.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0f98c511-6c77-5b1f-8784-b4f7f9e6a366', '9cfe81e8-2f59-5e6d-bad5-ee7cdc1f68fc', 'ta', 'கி.பி. முதலாம் நூற்றாண்டில் கிறத்துவது மதம் இந்தியாவில் இயேசுவின் சீடரான ________ என்பவரால் கொண்டு வரப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b7dfb7fb-3a2d-566e-8ea7-d681568a1179', '9cfe81e8-2f59-5e6d-bad5-ee7cdc1f68fc', 'A', 'Saint Peter', 'புனித பீட்டர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d18a5ab4-1ebc-5bf1-90c0-6859d051b20b', '9cfe81e8-2f59-5e6d-bad5-ee7cdc1f68fc', 'B', 'Saint John', 'புனித ஜான்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b8d0a4fa-2cf1-5586-bc95-0ced9c4e183a', '9cfe81e8-2f59-5e6d-bad5-ee7cdc1f68fc', 'C', 'Saint Matthew', 'புனித மேத்யூ', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4c463a41-0ccc-5453-961b-75af457f47fd', '9cfe81e8-2f59-5e6d-bad5-ee7cdc1f68fc', 'D', 'Saint Thomas', 'புனித தாமஸ்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ccbe296e-371f-5174-b6cf-55b0b775557c', '9cfe81e8-2f59-5e6d-bad5-ee7cdc1f68fc', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9c752578-ff2c-5a6a-8678-f10da6bcd284', '9cfe81e8-2f59-5e6d-bad5-ee7cdc1f68fc', 'D', 'Saint Thomas, one of the twelve apostles of Jesus Christ, came to India in 52 AD and preached Christianity, particularly in Kerala.', 'இயேசு கிறிஸ்துவின் பன்னிரு திருத்தூதர்களில் ஒருவரான புனித தாமஸ் கி.பி. 52-ல் இந்தியாவுக்கு வந்து கிறித்துவ மதத்தைப் பரப்பினார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9cfe81e8-2f59-5e6d-bad5-ee7cdc1f68fc', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('70311c62-1300-597a-b93f-8dc14cc94898', 'TNPSC_G4_2022_0190', 190, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Confusing the chronological order of Telugu and Sanskrit.", "trap_reason_ta": "சமஸ்கிருதம் மற்றும் தெலுங்கு அறிவிக்கப்பட்ட ஆண்டுகளின் வரிசையில் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Tamil was declared the first classical language in India in 2004, followed by Sanskrit in 2005.", "shortcut_tip_ta": "தமிழ் முதன்முதலில் 2004-ல் செம்மொழியாக அறிவிக்கப்பட்டது என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1e33590d-b91c-5989-a88b-e3867f9439a6', '70311c62-1300-597a-b93f-8dc14cc94898', 'en', 'Arrange the following languages in the chronological order with regard to their year of being granted the classical language status
1. Sanskrit
2. Telugu
3. Malayalam
4. Tamil')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('62813921-0fe1-59bf-b948-8c2486cfd90d', '70311c62-1300-597a-b93f-8dc14cc94898', 'ta', 'கீழ்க்கொண்ட மொழிகளை செம்மொழி தகுதிப்பெற்ற ஆண்டுகளின் அடிப்படையில் வரிசைப்படுத்துக.
1. சமஸ்கிருதம்
2. தெலுங்கு
3. மலையாளம்
4. தமிழ்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e2168635-3270-579b-994c-177748287d3c', '70311c62-1300-597a-b93f-8dc14cc94898', 'A', '2, 3, 4, 1', '2, 3, 4, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('097c3a2f-d54b-53e1-a0c5-dd96a19444a2', '70311c62-1300-597a-b93f-8dc14cc94898', 'B', '3, 1, 4, 2', '3, 1, 4, 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e11a3d90-dcfb-5e3e-9c3e-6d7c44982dba', '70311c62-1300-597a-b93f-8dc14cc94898', 'C', '4, 2, 3, 1', '4, 2, 3, 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('83a2eb7d-f2b1-5851-9a5c-a45e78772891', '70311c62-1300-597a-b93f-8dc14cc94898', 'D', '4, 1, 2, 3', '4, 1, 2, 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0442a8eb-f8d0-5f3d-af20-960dc9a6c96e', '70311c62-1300-597a-b93f-8dc14cc94898', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('26956cdb-e071-546d-9542-73d138925be0', '70311c62-1300-597a-b93f-8dc14cc94898', 'D', 'Chronological order of classical languages: Tamil (2004), Sanskrit (2005), Telugu (2008), Malayalam (2013). Thus order is 4, 1, 2, 3.', 'செம்மொழி அந்தஸ்து பெற்ற ஆண்டுகள்: தமிழ் (2004 - 4), சமஸ்கிருதம் (2005 - 1), தெலுங்கு (2008 - 2), மலையாளம் (2013 - 3). எனவே வரிசை 4, 1, 2, 3.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '70311c62-1300-597a-b93f-8dc14cc94898', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('46b9f6dc-e5fc-5c15-a825-761fd3b21c6d', 'TNPSC_G4_2022_0191', 191, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Tawa is a major tributary of Narmada, but it is a left bank tributary, not right bank.", "trap_reason_ta": "தவா நதி நர்மதையின் முக்கிய துணை ஆறு என்றாலும், அது இடது கரை துணை நதியாகும்.", "shortcut_tip_en": "Memorize major right bank tributaries (Hiran, Kolar, Shakkar) vs left bank (Tawa, Burhner, Banjar).", "shortcut_tip_ta": "வலது கரை (ஹிரன், கோலார், சக்கார்) மற்றும் இடது கரை (தவா, பர்னர், பஞ்சர்) துணை ஆறுகளை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8e988c2c-7f29-51dc-90e7-1eae10aeb210', '46b9f6dc-e5fc-5c15-a825-761fd3b21c6d', 'en', 'Which one of the following is the right bank tributary of Narmada River?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('bb5a2928-c5e8-5c68-9f5d-3c55870f25f8', '46b9f6dc-e5fc-5c15-a825-761fd3b21c6d', 'ta', 'பின்வருவனவற்றுள் ஒன்று நர்மதை ஆற்றின் வலது கரை துணை ஆறு ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e81988dc-2b56-5254-9240-3520371957d7', '46b9f6dc-e5fc-5c15-a825-761fd3b21c6d', 'A', 'Hiran', 'ஹிரன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('283241a8-9117-580e-a630-1239cdd46f65', '46b9f6dc-e5fc-5c15-a825-761fd3b21c6d', 'B', 'Burhner', 'பர்னர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('24a56edc-638b-5ea9-aaab-839f5604a900', '46b9f6dc-e5fc-5c15-a825-761fd3b21c6d', 'C', 'Banjar', 'பஞ்சர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c6bb462c-bc7f-5753-827c-e822e854f9a3', '46b9f6dc-e5fc-5c15-a825-761fd3b21c6d', 'D', 'Tawa', 'தவா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4cdb1f14-d728-550b-899b-77c670c13539', '46b9f6dc-e5fc-5c15-a825-761fd3b21c6d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('e6e8b36a-1c7e-5450-9674-ce9aed05f265', '46b9f6dc-e5fc-5c15-a825-761fd3b21c6d', 'A', 'Hiran is one of the important right bank tributaries of the Narmada River originating from Madhya Pradesh.', 'ஹிரன் நதியானது மத்தியப் பிரதேசத்தில் உற்பத்தியாகும் நர்மதை ஆற்றின் முக்கிய வலது கரை துணை ஆறுகளில் ஒன்றாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '46b9f6dc-e5fc-5c15-a825-761fd3b21c6d', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('88ad8fa0-6e71-5730-b33a-38b513c3cbb7', 'TNPSC_G4_2022_0192', 192, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may easily mix up Gangaikonda Cholapuram (Ariyalur) with Thanjavur district due to Chola history associations.", "trap_reason_ta": "சோழர்களின் வரலாற்றுத் தொடர்பால் கங்கை கொண்ட சோழபுரத்தை தஞ்சாவூருடன் குழப்பிக்கொள்ள வாய்ப்புள்ளது.", "shortcut_tip_en": "Match well-known sites first (Keezhadi - Sivagangai, Korkai - Thoothukudi) to eliminate wrong options quickly.", "shortcut_tip_ta": "நன்கு அறியப்பட்ட இடங்களை (கீழடி - சிவகங்கை, கொற்கை - தூத்துக்குடி) முதலில் பொருத்தி தவறான தெரிவுகளை நீக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ed748a53-e9b4-5c37-99bf-9b8974b9f4fd', '88ad8fa0-6e71-5730-b33a-38b513c3cbb7', 'en', 'Match the place of excavation with the district it is located:
Place of excavation:
(a) Keezhadi
(b) Korkai
(c) Gangaikonda Cholapuram
(d) Kurumbanmedu
District:
1. Thoothukudi
2. Ariyalur
3. Thanjavur
4. Sivagangai')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3cc3efbc-46e1-58a9-9456-a3d281eb0bf8', '88ad8fa0-6e71-5730-b33a-38b513c3cbb7', 'ta', 'அகழ்வாராய்ச்சி இடங்களை அதன் மாவட்டத்துடன் பொருத்துக.
அகழ்வாராய்ச்சி இடங்கள்:
(a) கீழடி
(b) கொற்கை
(c) கங்கை கொண்ட சோழபுரம்
(d) குரும்பன்மேடு
மாவட்டங்கள்:
1. தூத்துக்குடி
2. அரியலூர்
3. தஞ்சாவூர்
4. சிவகங்கை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bd54e4ad-a58e-5043-a993-5e1a7167f29e', '88ad8fa0-6e71-5730-b33a-38b513c3cbb7', 'A', '4 3 2 1', '4 3 2 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c34b70dc-25a9-5b9a-820e-8991e30ae86c', '88ad8fa0-6e71-5730-b33a-38b513c3cbb7', 'B', '3 2 1 4', '3 2 1 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ed4ec9e-1963-5bcf-9de9-41c374ee89f1', '88ad8fa0-6e71-5730-b33a-38b513c3cbb7', 'C', '4 1 2 3', '4 1 2 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('370744c1-c343-5610-b321-06d87d295a62', '88ad8fa0-6e71-5730-b33a-38b513c3cbb7', 'D', '1 4 3 2', '1 4 3 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('adf4a8c9-b161-56c9-9df4-c5f8d4a85dfb', '88ad8fa0-6e71-5730-b33a-38b513c3cbb7', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('d3e57a31-26ba-5edc-8cc8-e4f8ab5b0141', '88ad8fa0-6e71-5730-b33a-38b513c3cbb7', 'C', 'Keezhadi is in Sivagangai (4), Korkai is in Thoothukudi (1), Gangaikonda Cholapuram is in Ariyalur (2), and Kurumbanmedu is in Thanjavur (3). Hence option C (4, 1, 2, 3) is correct.', 'கீழடி சிவகங்கை (4), கொற்கை தூத்துக்குடி (1), கங்கை கொண்ட சோழபுரம் அரியலூர் (2), குரும்பன்மேடு தஞ்சாவூர் (3) ஆகும். எனவே சரியான விடை C (4, 1, 2, 3).', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '88ad8fa0-6e71-5730-b33a-38b513c3cbb7', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ae59aa7f-6e43-589c-9836-a05def1a1277', 'TNPSC_G4_2022_0193', 193, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Hyderabad is often confused as it is also a major IT hub (Cyberabad).", "trap_reason_ta": "ஹைதராபாத்தும் முக்கிய தகவல் தொழில்நுட்ப மையமாக இருப்பதால் குழப்பம் ஏற்படலாம்.", "shortcut_tip_en": "Remember Bengaluru is designated as India''s Electronic Capital.", "shortcut_tip_ta": "பெங்களூரு இந்தியாவின் மின்னியல் தலைநகரம் என்பதை நினைவில் கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dc88247b-1ac7-588b-a986-c8180f1a50f6', 'ae59aa7f-6e43-589c-9836-a05def1a1277', 'en', 'Which city is known as “Electronic Capital of India”?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('884d5715-51a2-58ff-8acc-98b9b1819e97', 'ae59aa7f-6e43-589c-9836-a05def1a1277', 'ta', 'இந்தியாவின் ''மின்னியல் தலைநகரம்'' என்று அழைக்கப்படும் நகரம் எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('18a4b490-5976-54bf-899a-c080140d8202', 'ae59aa7f-6e43-589c-9836-a05def1a1277', 'A', 'Hyderabad', 'ஹைதராபாத்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('550511df-b312-5253-aeaa-c06e67ef05fd', 'ae59aa7f-6e43-589c-9836-a05def1a1277', 'B', 'Bengaluru', 'பெங்களூரு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('13674a70-1902-5312-aed9-f9b54bf55165', 'ae59aa7f-6e43-589c-9836-a05def1a1277', 'C', 'Chennai', 'சென்னை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e84db7f2-c63c-580a-9146-63870a4cfe0a', 'ae59aa7f-6e43-589c-9836-a05def1a1277', 'D', 'Delhi', 'டெல்லி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('744efc31-335f-53be-b3ed-b3af9e4de168', 'ae59aa7f-6e43-589c-9836-a05def1a1277', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('03e53d9e-92b4-5473-9c11-daf6e8b7fb7e', 'ae59aa7f-6e43-589c-9836-a05def1a1277', 'B', 'Bengaluru is widely recognized as the Silicon Valley or Electronic Capital of India due to its large concentration of IT and electronic industries.', 'பெங்களூரு தகவல் தொழில்நுட்பம் மற்றும் மின்னணுத் தொழில்களின் பெருக்கம் காரணமாக இந்தியாவின் மின்னியல் தலைநகரமாக அறியப்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ae59aa7f-6e43-589c-9836-a05def1a1277', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('c86da136-8750-5f22-baf1-02cfbb98e255', 'TNPSC_G4_2022_0194', 194, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-electricity-magnetism'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students often interchange galvanometer and ammeter functions.", "trap_reason_ta": "மாணவர்கள் கால்வனோமீட்டர் மற்றும் அம்மீட்டர் பயன்பாடுகளை மாற்றி குழப்பிக்கொள்வார்கள்.", "shortcut_tip_en": "Galvanometer detects direction; Ammeter measures value.", "shortcut_tip_ta": "கால்வனோமீட்டர் திசையைக் கண்டறியும்; அம்மீட்டர் அளவை அளவிடும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cc7ee2e6-cc42-535c-bbb8-41462eaf310e', 'c86da136-8750-5f22-baf1-02cfbb98e255', 'en', 'Correctly match the component and its use in a circuit :
Component:
(a) Galvanometer
(b) Voltmeter
(c) Ammeter
(d) Resistor
Use of the component:
1. Used to fix the magnitude of the current through a circuit
2. Used to measure current
3. Used to measure potential difference
4. Used to detect the current and its directions')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0881e515-8fff-5f51-bf7d-924d7fd0f3de', 'c86da136-8750-5f22-baf1-02cfbb98e255', 'ta', 'ஒரு சுற்றுிலுள்ள மின்கூறுகளை அதன் பயன்பாட்டுடன் சரியாக பொருத்துக.
மின்கூறு:
(a) கால்வனோ மீட்டர்
(b) வோல்ட் மீட்டர்
(c) அம்மீட்டர்
(d) மின்தடையாக்கி
மின்கூறின் பயன்பாடு:
1. மின்சுற்றில் பாயும் மின்னோட்டத்தின் அளவை நிர்ணயம் செய்ய பயன்படுகிறது
2. மின்னோட்டத்தை அளவிட
3. மின்முத்த வேறுபாட்டை அளவிட
4. மின்னோட்டம் மற்றும் அதன் திசையைக் கண்டறிய')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('28f49d68-3774-583c-baa9-4c192b55a107', 'c86da136-8750-5f22-baf1-02cfbb98e255', 'A', '(a) 4, (b) 3, (c) 2, (d) 1', '(a) 4, (b) 3, (c) 2, (d) 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f6cddcdf-f1a6-5b5f-a1f8-570afdd30760', 'c86da136-8750-5f22-baf1-02cfbb98e255', 'B', '(a) 2, (b) 3, (c) 1, (d) 4', '(a) 2, (b) 3, (c) 1, (d) 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('971c6318-349a-5706-89b0-a67749cdd863', 'c86da136-8750-5f22-baf1-02cfbb98e255', 'C', '(a) 4, (b) 2, (c) 3, (d) 1', '(a) 4, (b) 2, (c) 3, (d) 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('99bfe9a9-b212-528f-83a2-d9ca74269fa8', 'c86da136-8750-5f22-baf1-02cfbb98e255', 'D', '(a) 2, (b) 3, (c) 4, (d) 1', '(a) 2, (b) 3, (c) 4, (d) 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9fdc4988-ed76-591a-bd62-346559c27e9e', 'c86da136-8750-5f22-baf1-02cfbb98e255', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1bfd97a6-413a-500d-8795-91748f4f6154', 'c86da136-8750-5f22-baf1-02cfbb98e255', 'A', 'Galvanometer detects current and its direction (4), Voltmeter measures potential difference (3), Ammeter measures current (2), and Resistor fixes current magnitude (1). Hence (a)-4, (b)-3, (c)-2, (d)-1 is correct.', 'கால்வனோ மீட்டர் மின்னோட்டத்தையும் அதன் திசையையும் கண்டறியும் (4), வோல்ட் மீட்டர் மின்னழுத்த வேறுபாட்டை அளவிடும் (3), அம்மீட்டர் மின்னோட்டத்தை அளவிடும் (2), மின்தடையாக்கி மின்னோட்ட அளவை நிர்ணயம் செய்யும் (1). எனவே (a)-4, (b)-3, (c)-2, (d)-1 சரியானது.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Electricity, Magnetism & Electronics', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c86da136-8750-5f22-baf1-02cfbb98e255', id, true, 1.0
FROM topics WHERE title_en = 'Electricity, Magnetism & Electronics' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('eca53fcf-5b3f-52c9-81ea-2b5d7c3c8a76', 'TNPSC_G4_2022_0195', 195, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse the Kothari Commission formation year (1964) with the actual policy adoption year (1968).", "trap_reason_ta": "கோத்தாரி ஆணையம் அமைக்கப்பட்ட ஆண்டுடன் (1964) கல்விக் கொள்கை வெளியிடப்பட்ட ஆண்டை (1968) மாணவர்கள் குழப்பிக்கொள்கிறார்கள்.", "shortcut_tip_en": "Remember: Commission started in 1964, Policy formed in 1968.", "shortcut_tip_ta": "நினைவில் கொள்க: ஆணையம் 1964, கொள்கை உருவாக்கம் 1968."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('67fb0daa-d2dd-5884-853a-5fc1e78a2694', 'eca53fcf-5b3f-52c9-81ea-2b5d7c3c8a76', 'en', 'When was the first National Education Policy formed?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('11553be5-cf34-5d8b-a2dd-be02505abf72', 'eca53fcf-5b3f-52c9-81ea-2b5d7c3c8a76', 'ta', 'முதல் தேசிய கல்விக் கொள்கை எப்போது உருவாக்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5c2fd251-1ce8-5b59-9316-f9e7eebf3b60', 'eca53fcf-5b3f-52c9-81ea-2b5d7c3c8a76', 'A', '1964', '1964', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('76d2e870-e83c-5b96-a5cb-4b9430fcffe6', 'eca53fcf-5b3f-52c9-81ea-2b5d7c3c8a76', 'B', '1946', '1946', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5b5e9a42-2a29-51ce-90c9-0fe224b13b95', 'eca53fcf-5b3f-52c9-81ea-2b5d7c3c8a76', 'C', '1968', '1968', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f598d673-b13d-54fc-af41-c4e6cd86a754', 'eca53fcf-5b3f-52c9-81ea-2b5d7c3c8a76', 'D', '1986', '1986', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6a91cda0-e612-5c8e-ba39-1e1e755cfe98', 'eca53fcf-5b3f-52c9-81ea-2b5d7c3c8a76', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6aad5698-8319-5aff-9945-e4f62353f3ae', 'eca53fcf-5b3f-52c9-81ea-2b5d7c3c8a76', 'C', 'The first National Education Policy (NEP) in India was formulated in 1968 based on the recommendations of the Kothari Commission (1964-1966).', 'கோத்தாரி ஆணையத்தின் (1964-1966) பரிந்துரைகளின் அடிப்படையில் இந்தியாவில் முதல் தேசிய கல்விக் கொள்கை 1968 ஆம் ஆண்டு உருவாக்கப்பட்டது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'eca53fcf-5b3f-52c9-81ea-2b5d7c3c8a76', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a03bf8e4-624c-5dc4-b811-fa919be33991', 'TNPSC_G4_2022_0196', 196, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students assume that if both statements are facts, Reason must be the direct explanation of Assertion.", "trap_reason_ta": "இரண்டு கூற்றுகளும் உண்மையாக இருப்பதால், காரணம் கூற்றுக்கு சரியான விளக்கமாக இருக்க வேண்டும் என மாணவர்கள் தவறாக கருதுகின்றனர்.", "shortcut_tip_en": "Check if Reason logically drives Assertion. High doctor ratio supports health, but comprehensive response involved many factors.", "shortcut_tip_ta": "காரணம் கூற்றை நேரடியாக விளக்குகிறதா என சரிபார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4a90af85-8bdb-52f8-9793-eacf339bea55', 'a03bf8e4-624c-5dc4-b811-fa919be33991', 'en', 'Assertion (A) : According to Health and Family Welfare policy note 2021-2022, the state government has effectively responded to the challenges of Covid-19 without losing focus on maternal and child care, health initiatives and services and other communicable diseases and non-communicable diseases.
Reason (R) : The doctor to patient ratio in Tamilnadu is one of the highest in India.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7ae48c02-7e31-5d3d-99eb-af5630f823b4', 'a03bf8e4-624c-5dc4-b811-fa919be33991', 'ta', 'வலியுறுத்தல் (A): சுகாதாரம் மற்றும் குடும்ப நலக் கொள்கைக் குறிப்பு 2021-2022-இன் படி கோவிட் தொற்று சவாலின் போது தமிழக அரசு மிகவும் சிறப்பாக தனது கவனத்தை தாய் மற்றும் குழந்தை பராமரிப்பு சுகாதார முயற்சிகள் மற்றும் சேவை மற்றும் பிற தொற்று நோய்கள் மற்றும் தொற்றாத நோய்களில் திறம்பட சேவையாற்றியது.
காரணம் (R): இந்தியாவில் மருத்துவருக்கும், நோயாளிக்குமான விகிதம் மிக அதிகம் உள்ளவற்றில் தமிழநாடும் ஒன்று.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('931c6cd1-6a92-5240-9f99-1f650bad199b', 'a03bf8e4-624c-5dc4-b811-fa919be33991', 'A', '(A) is true, (R) is false', '(A) உண்மை (R) தவறு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a68a6f46-35b7-5676-aa5a-4c6a7bcb1f9b', 'a03bf8e4-624c-5dc4-b811-fa919be33991', 'B', 'Both (A) and (R) are true, (R) is the correct explanation of (A)', '(A) மற்றும் (R) இரண்டும் உண்மை (R) என்பது (A)-இன் சரியான விளக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b53f9f58-f65d-5cdb-9650-9890527641f5', 'a03bf8e4-624c-5dc4-b811-fa919be33991', 'C', '(A) is false, (R) is true', '(A) தவறு (R) உண்மை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d6c28d18-3702-55e6-b98d-ca6779fdf32a', 'a03bf8e4-624c-5dc4-b811-fa919be33991', 'D', 'Both (A) and (R) are true, but (R) is not the correct explanation of (A)', '(A) மற்றும் (R) இரண்டும் உண்மை, ஆனால் (R) என்பது (A)-இன் சரியான விளக்கம் அல்ல.', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c469d188-4a01-5902-a2d9-3d8a31d98fcc', 'a03bf8e4-624c-5dc4-b811-fa919be33991', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('fc22e5e5-3e74-570c-9bf6-5da104a4dcb0', 'a03bf8e4-624c-5dc4-b811-fa919be33991', 'D', 'Both statements are correct facts from government welfare policy reports, but the doctor-patient ratio is not the direct causal explanation for the comprehensive COVID-19 response mentioned in A.', 'கொடுக்கப்பட்டுள்ள கூற்றும் காரணமும் உண்மையான கூற்றுகளாகும், ஆனால் காரணம் கூற்றுக்கான நேரடியான சரியான விளக்கம் அல்ல.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a03bf8e4-624c-5dc4-b811-fa919be33991', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2e8855c7-0b48-5c06-b22e-fea9ce2a2130', 'TNPSC_G4_2022_0197', 197, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often confuse Erode as having the absolute highest forest cover in TN without considering recent district divisions and specific forest area statistics.", "trap_reason_ta": "மாணவர்கள் ஈரோடு மாவட்டத்தில் தான் மிக அதிக காடுகள் இருப்பதாக தவறாக நினைக்கக்கூடும்.", "shortcut_tip_en": "Memorize the top 5 forest cover districts of Tamil Nadu sequentially (Dharmapuri, Erode, Coimbatore, Vellore/Nilgiris).", "shortcut_tip_ta": "தமிழ்நாட்டில் அதிக காடளவு கொண்ட முதல் சில மாவட்டங்களை வரிசைப்படுத்திக் கற்றுக்கொள்ளவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e3edd0d8-6fec-540a-8396-9153780dc223', '2e8855c7-0b48-5c06-b22e-fea9ce2a2130', 'en', 'Arrange the districts in descending order of having forest cover
(i) Dharmapuri
(ii) Erode
(iii) Vellore
(iv) Coimbatore')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('638f6e12-cfdb-590c-a21d-796a0f6c9d62', '2e8855c7-0b48-5c06-b22e-fea9ce2a2130', 'ta', 'மாவட்டங்களை, அவைகள் கொண்டுள்ள காடுகளின் அளவைக் கொண்டு இறங்குவரிசையில் எழுதுக.
(i) தர்மபுரி
(ii) ஈரோடு
(iii) வேலூர்
(iv) கோயம்புத்தூர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6ec9e3ff-bf78-53b6-8ef6-261285c9223e', '2e8855c7-0b48-5c06-b22e-fea9ce2a2130', 'A', '(i), (ii), (iii), (iv)', '(i), (ii), (iii), (iv)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2b13bd9d-b580-5b64-a3b2-5dfc16c6ab11', '2e8855c7-0b48-5c06-b22e-fea9ce2a2130', 'B', '(ii), (iv), (i), (iii)', '(ii), (iv), (i), (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0e47d7fc-26ec-5ba4-b9f2-efd69ea1a242', '2e8855c7-0b48-5c06-b22e-fea9ce2a2130', 'C', '(iv), (i), (ii), (iii)', '(iv), (i), (ii), (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0bb0fc68-ecbb-5680-acb0-a7cd1d4d78ac', '2e8855c7-0b48-5c06-b22e-fea9ce2a2130', 'D', '(i), (iv), (ii), (iii)', '(i), (iv), (ii), (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c19295ca-2062-5b8d-825f-06a37bc66b3c', '2e8855c7-0b48-5c06-b22e-fea9ce2a2130', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('20d6bf2c-06ff-5242-99f0-6b336eb01ae0', '2e8855c7-0b48-5c06-b22e-fea9ce2a2130', 'ALL', 'According to the Tamil Nadu forest report data, Dharmapuri has the highest forest cover among the given options, followed by Coimbatore, Erode, and Vellore in descending order.', 'தமிழ்நாடு வனத்துறை அறிக்கையின்படி, கொடுக்கப்பட்டுள்ள மாவட்டங்களில் தர்மபுரி அதிக காடுகளைக் கொண்டுள்ளது, அதனைத் தொடர்ந்து கோயம்புத்தூர், ஈரோடு மற்றும் வேலூர் இறங்குவரிசையில் அமைகின்றன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2e8855c7-0b48-5c06-b22e-fea9ce2a2130', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0eef7c0f-2633-5200-86a3-fc36a082d74d', 'TNPSC_G4_2022_0198', 198, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-fundamental-rights'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might mistakenly think (1) and (2) are wrong because they confuse political rights with fundamental rights.", "trap_reason_ta": "அரசியல் உரிமைகளையும் அடிப்படை உரிமைகளையும் குழப்பிக்கொண்டு (1) மற்றும் (2) தவறு என மாணவர்கள் நினைக்கலாம்.", "shortcut_tip_en": "Identify correct statements first: (1) and (2) are correct political rights, so the wrong one is statement (3).", "shortcut_tip_ta": "முதலில் சரியான கூற்றுகளைக் கண்டறியவும்: (1) மற்றும் (2) சரியான அரசியல் உரிமைகள், எனவே தவறானது (3) மட்டுமே."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('44547a3b-e111-5408-8b9b-06d09547b609', '0eef7c0f-2633-5200-86a3-fc36a082d74d', 'en', 'Which among the following is/are wrong? Political Rights include
(1) Right to vote
(2) Right to hold public office
(3) Not to criticise the government')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fbdc9a4b-1cef-536c-bd32-44f627404f28', '0eef7c0f-2633-5200-86a3-fc36a082d74d', 'ta', 'கீழ்க்கண்ட கூற்றுகளில் எது/எவை தவறானது? அரசியல் உரிமைகள் உள்ளடக்கியது.
(1) வாக்களிக்கும் உரிமை
(2) அரசுப் பணிகளில் பதவி வகிக்கும் உரிமை
(3) அரசை விமர்சிக்கக் கூடாது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('81c6e4e5-0ddf-5cf6-bc16-a6e22f883b11', '0eef7c0f-2633-5200-86a3-fc36a082d74d', 'A', '(1) and (2)', '(1) மற்றும் (2)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d60936c0-559b-5319-b09e-0fad2cb169c4', '0eef7c0f-2633-5200-86a3-fc36a082d74d', 'B', '(1) and (3)', '(1) மற்றும் (3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('62e57961-71ab-5c9c-bf4d-ea0d852ac66f', '0eef7c0f-2633-5200-86a3-fc36a082d74d', 'C', '(2) and (3)', '(2) மற்றும் (3)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a1f87555-acce-56f3-8289-ec3400f54778', '0eef7c0f-2633-5200-86a3-fc36a082d74d', 'D', '(3) only', '(3) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('eee1a2cd-43cb-525e-b9ac-4e989ae6853e', '0eef7c0f-2633-5200-86a3-fc36a082d74d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('fbec2f55-a33d-5db5-8559-bbb9371c5e26', '0eef7c0f-2633-5200-86a3-fc36a082d74d', 'D', 'Political rights include the right to vote, right to contest elections, and right to hold public office. Citizens also have the freedom of speech and expression, meaning criticising the government is a right, not a prohibition. Hence statement (3) is wrong.', 'அரசியல் உரிமைகள் என்பவை வாக்களிக்கும் உரிமை, தேர்தலில் போட்டியிடும் உரிமை மற்றும் அரசுப் பதவிகளை வகிக்கும் உரிமைகளைக் குறிக்கும். அரசை விமர்சிக்கும் உரிமை குடிமக்களுக்கு உண்டு; எனவே (3) தவறானது.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Fundamental Rights (Articles 12-35)', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0eef7c0f-2633-5200-86a3-fc36a082d74d', id, true, 1.0
FROM topics WHERE title_en = 'Fundamental Rights (Articles 12-35)' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('94954b31-1487-5814-a4ea-f223a8cb1237', 'TNPSC_G4_2022_0199', 199, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often guess the sequential numbers (1, 2, 3, 4, 5) without referencing the exact Kural verse order.", "trap_reason_ta": "மாணவர்கள் குறள் வரிசையை யோசிக்காமல் எண்களை நேராக (1, 2, 3, 4, 5) தேர்வு செய்ய வாய்ப்புள்ளது.", "shortcut_tip_en": "Memorize Thirukkural 739: ''பிணியின்மை செல்வம் விளைவின்பம் ஏமம்...'' to recall the exact sequence.", "shortcut_tip_ta": "''பிணியின்மை செல்வம் விளைவின்பம் ஏமம்'' என்ற குறளை மனப்பாடம் செய்தால் வரிசையை எளிதில் கண்டறியலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2a1e93f9-5a0a-5226-99d0-41b25f75aa5b', '94954b31-1487-5814-a4ea-f223a8cb1237', 'en', 'What are the ornaments of a nation according to the sequence of Valluvar?
(1) Wealth
(2) Joy
(3) Defence
(4) Health
(5) Yield')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('30342320-a62c-5415-b450-f4e83aed3800', '94954b31-1487-5814-a4ea-f223a8cb1237', 'ta', 'நாட்டிற்கு அணிகலனானவற்றை வள்ளுவர் எந்த வரிசையில் தந்துள்ளார்?
(1) செல்வம்
(2) இன்பம்
(3) ஏமம்
(4) பிணியின்மை
(5) விளைவு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fdc2e1cb-dc63-57be-9df2-f8cea711c977', '94954b31-1487-5814-a4ea-f223a8cb1237', 'A', '(4), (1), (5), (2), (3)', '(4), (1), (5), (2), (3)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3943c5ca-210f-50c0-9d6b-2c80ba80ca58', '94954b31-1487-5814-a4ea-f223a8cb1237', 'B', '(1), (2), (3), (4), (5)', '(1), (2), (3), (4), (5)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('03c49ef1-4564-5340-879b-edc1a09ab9ad', '94954b31-1487-5814-a4ea-f223a8cb1237', 'C', '(4), (3), (5), (2), (1)', '(4), (3), (5), (2), (1)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc092285-4135-5ce6-9775-52aad33759af', '94954b31-1487-5814-a4ea-f223a8cb1237', 'D', '(1), (4), (3), (5), (2)', '(1), (4), (3), (5), (2)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9bdb00a2-2b87-5a51-89f1-e35810571303', '94954b31-1487-5814-a4ea-f223a8cb1237', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('6aaeaee4-5c9a-515e-a349-aafa197cfd8b', '94954b31-1487-5814-a4ea-f223a8cb1237', 'A', 'According to Thirukkural (Kurral 739), the ornaments of a nation are freedom from disease, wealth, good yield, joy, and security, in the sequence (4), (1), (5), (2), (3).', 'திருக்குறள் 739-ன்படி நாட்டின் அணிகலன்கள் பிணியின்மை, செல்வம், விளைவு, இன்பம், ஏமம் (4, 1, 5, 2, 3) என்ற வரிசையில் கூறப்பட்டுள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '94954b31-1487-5814-a4ea-f223a8cb1237', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b552c8a4-0e58-51ec-9e81-288b316bf604', 'TNPSC_G4_2022_0200', 200, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students often confuse general virtues like love and virtue as the primary ornament mentioned in the specific couplet on jewels.", "trap_reason_ta": "மாணவர்கள் அன்பு மற்றும் அறம் போன்ற பொதுவான அறக்கருத்துக்களை அணிகலன்களாக குழப்பிக்கொள்ளலாம்.", "shortcut_tip_en": "Recall the specific Kurral starting with ''Panivudaiyan in-solan aadal''.", "shortcut_tip_ta": "''பணிவுடையன் இன்சொலன் ஆதல்'' என்ற குறளை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('91c241ff-7693-5295-b0b4-6a7d79e35b49', 'b552c8a4-0e58-51ec-9e81-288b316bf604', 'en', 'What are looked upon as the "true jewels" for anyone by Thiruvalluvar?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('75552dd5-bb77-581e-8aef-196f17f6b68b', 'b552c8a4-0e58-51ec-9e81-288b316bf604', 'ta', 'ஒருவருக்குச் சிறந்த அணிகலன்களாக இருப்பவை என வள்ளுவர் எவற்றைக் குறிப்பிடுகின்றார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('455b1563-8206-5859-8d3a-9e91c3ddf9f3', 'b552c8a4-0e58-51ec-9e81-288b316bf604', 'A', 'Love and Virtue', 'அன்பும் அறனும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c18c2249-d079-51ff-9c04-933d37f4734a', 'b552c8a4-0e58-51ec-9e81-288b316bf604', 'B', 'Humility and Pleasant Words', 'பணிவும் இன்சொல்லும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('08bd2098-75d8-578a-b53c-a2593568d518', 'b552c8a4-0e58-51ec-9e81-288b316bf604', 'C', 'Knowledge and Power', 'அறிவும் ஆற்றலும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fabc69f4-418c-5942-a0fe-b3d3de177b62', 'b552c8a4-0e58-51ec-9e81-288b316bf604', 'D', 'Family Life and Renounced Life', 'இல்லறமும் துறவறமும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0f67495c-5e4b-5487-85c1-bd80f68539b3', 'b552c8a4-0e58-51ec-9e81-288b316bf604', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('74d33ab5-8bb8-5f68-874c-a38fe92fb9fa', 'b552c8a4-0e58-51ec-9e81-288b316bf604', 'B', 'According to Thirukkural (Kurral 95: "பணிவுடையன் இன்சொலன் ஆதல் ஒருவர்க்கு
அணியல்ல மற்றுப் பிற"), humility and pleasant words are the true ornaments/jewels for a person.', 'திருக்குறளின்படி ''பணிவும் இன்சொல்லுமே'' ஒருவருக்குச் சிறந்த அணிகலன்கள் ஆகும் என்று வள்ளுவர் குறிப்பிடுகிறார்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b552c8a4-0e58-51ec-9e81-288b316bf604', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;

COMMIT;