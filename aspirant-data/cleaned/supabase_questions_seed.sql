-- ===================================================================
-- Aspirant Question Bank Batch: 4 Questions
-- ===================================================================
BEGIN;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('16083d0c-bf32-5083-b1eb-d85df6fb8f5c', 'TNPSC_Group4_2024_0101', 101, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('713e988a-b27e-521b-a1c2-57080b7410bb', '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', 'en', 'Which law of motion helps us to measure the magnitude of force?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0d293bfb-54d0-5535-a78c-7a2eda66dab6', '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', 'ta', 'விசையின் மதிப்பினை அளவிட உதவும் நியூட்டனின் இயக்க விதி எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('73e472ac-709d-5560-8aaa-2c930b218ae1', '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', 'A', 'Newton''s First Law / நியூட்டனின் முதல் விதி', 'Newton''s First Law / நியூட்டனின் முதல் விதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('869a663f-13c5-5204-8c67-da9048832d25', '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', 'B', 'Newton''s Second Law / நியூட்டனின் இரண்டாம் விதி', 'Newton''s Second Law / நியூட்டனின் இரண்டாம் விதி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a754d9c7-f85b-5002-8b86-f0c76a05d772', '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', 'C', 'Newton''s Third Law / நியூட்டனின் மூன்றாம் விதி', 'Newton''s Third Law / நியூட்டனின் மூன்றாம் விதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2de94ccd-0f7d-5916-b360-69916028ba29', '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', 'D', 'Newton''s Law of Gravitation / நியூட்டனின் ஈர்ப்பியல் விதி', 'Newton''s Law of Gravitation / நியூட்டனின் ஈர்ப்பியல் விதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('938fad61-0b6b-5597-82cb-84ba43204d46', '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', 'E', 'Answer not known / விடை தெரியவில்லை', 'Answer not known / விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('478418e0-a03b-5b2e-ad98-1d86b3fed00d', '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', 'B', 'Standard 10 Science, Laws of Motion, Topic: Force and Motion', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', id, true, 0.661
FROM topics WHERE title_en = 'Force and Motion' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', id, false, 0.65
FROM topics WHERE title_en = 'Newton''s Laws of Motion' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '16083d0c-bf32-5083-b1eb-d85df6fb8f5c', id, false, 0.325
FROM topics WHERE title_en = 'Weightlessness' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('c430fd7b-f9b4-5070-9917-706793db91ae', 'TNPSC_Group4_2024_0102', 102, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('24696365-b5e6-5b1f-a0c8-1cf8db3314d7', 'c430fd7b-f9b4-5070-9917-706793db91ae', 'en', 'The inherent property of a body to resist any change in its state of rest or uniform motion is called:')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('624c4e64-a3fb-556b-af9b-d6bb3fdae063', 'c430fd7b-f9b4-5070-9917-706793db91ae', 'ta', 'ஒரு பொருள் தனது ஓய்வு நிலையையோ அல்லது சீரான இயக்க நிலையையோ மாற்றிக்கொள்ள இயலாத பண்பு எவ்வாறு அழைக்கப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('20088664-41da-58e8-9621-0b2b04516bde', 'c430fd7b-f9b4-5070-9917-706793db91ae', 'A', 'Momentum / உந்தம்', 'Momentum / உந்தம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('425c2716-25ec-5a2d-93aa-cc313ae228d8', 'c430fd7b-f9b4-5070-9917-706793db91ae', 'B', 'Impulse / கணத்தாக்கு', 'Impulse / கணத்தாக்கு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd4b3e3b-04b6-5e0c-b3d4-dc2bdec00c38', 'c430fd7b-f9b4-5070-9917-706793db91ae', 'C', 'Inertia / நிலைமம்', 'Inertia / நிலைமம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d180493d-500f-5181-9631-a1f6bf450963', 'c430fd7b-f9b4-5070-9917-706793db91ae', 'D', 'Acceleration / முடுக்கம்', 'Acceleration / முடுக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ead76399-c6e0-5f73-b863-54b3cf71337a', 'c430fd7b-f9b4-5070-9917-706793db91ae', 'E', 'Answer not known / விடை தெரியவில்லை', 'Answer not known / விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('01e24fb4-1d0d-5757-a279-939bc995e748', 'c430fd7b-f9b4-5070-9917-706793db91ae', 'C', 'Standard 10 Science, Laws of Motion, Topic: Linear Momentum', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c430fd7b-f9b4-5070-9917-706793db91ae', id, true, 0.622
FROM topics WHERE title_en = 'Linear Momentum' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c430fd7b-f9b4-5070-9917-706793db91ae', id, false, 0.311
FROM topics WHERE title_en = 'Force and Motion' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'c430fd7b-f9b4-5070-9917-706793db91ae', id, false, 0.311
FROM topics WHERE title_en = 'Weightlessness' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('798a0ee6-aaf3-596f-9d11-56d05817f006', 'TNPSC_Group4_2024_0103', 103, 'pending_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('afac79c7-e40e-5d3c-aaa4-4972349b8e3a', '798a0ee6-aaf3-596f-9d11-56d05817f006', 'en', 'The ratio of the sine of angle of incidence to the sine of angle of refraction is a constant. This law is known as:')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9ded8865-960b-5de7-a1f5-d74d4571fb7c', '798a0ee6-aaf3-596f-9d11-56d05817f006', 'ta', 'படுகோணத்தின் சைன் மதிப்பிற்கும் விலகுகோணத்தின் சைன் மதிப்பிற்கும் இடையே உள்ள தகவு ஒரு மாறிலியாகும். இவ்விதி எவ்வாறு அழைக்கப்படுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fd262daf-9d01-5e75-8194-6201df62b6f5', '798a0ee6-aaf3-596f-9d11-56d05817f006', 'A', 'Ohm''s Law / ஓம் விதி', 'Ohm''s Law / ஓம் விதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('875e4727-4fa9-5432-9197-cc87ed04326a', '798a0ee6-aaf3-596f-9d11-56d05817f006', 'B', 'Snell''s Law / ஸ்நெல் விதி', 'Snell''s Law / ஸ்நெல் விதி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0fd8bfa9-ddd9-58e3-8170-c3c32bcdb3ef', '798a0ee6-aaf3-596f-9d11-56d05817f006', 'C', 'Boyle''s Law / பாயில் விதி', 'Boyle''s Law / பாயில் விதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('525d2016-7742-599c-957f-2a4872fcf874', '798a0ee6-aaf3-596f-9d11-56d05817f006', 'D', 'Charles''s Law / சார்லஸ் விதி', 'Charles''s Law / சார்லஸ் விதி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5cb93380-4b65-5745-88c0-bf07d1e151f9', '798a0ee6-aaf3-596f-9d11-56d05817f006', 'E', 'Answer not known / விடை தெரியவில்லை', 'Answer not known / விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('94212853-464b-5467-b29a-385550ccf264', '798a0ee6-aaf3-596f-9d11-56d05817f006', 'B', 'Standard 10 Science, Electricity, Topic: Ohm''s Law', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '798a0ee6-aaf3-596f-9d11-56d05817f006', id, true, 0.886
FROM topics WHERE title_en = 'Ohm''s Law' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '798a0ee6-aaf3-596f-9d11-56d05817f006', id, false, 0.525
FROM topics WHERE title_en = 'Simplification, Percentage, Ratio, LCM & HCF' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '798a0ee6-aaf3-596f-9d11-56d05817f006', id, false, 0.343
FROM topics WHERE title_en = 'Refraction of Light' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('bbbab652-65fb-500a-908b-391897c8393e', 'TNPSC_Group4_2024_0104', 104, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('82a91212-1ae4-57dc-8806-3bc7ace4d7ed', 'bbbab652-65fb-500a-908b-391897c8393e', 'en', 'If the cost price of 15 pens is equal to the selling price of 20 pens, find the loss percentag')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6526ccc5-0c03-5573-81dd-9140a18edd71', 'bbbab652-65fb-500a-908b-391897c8393e', 'E', 'Answer not known / விடை தெரியவில்லை', 'Answer not known / விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8d77c2f9-6fd5-5cdf-a2c3-e78d9d7222fa', 'bbbab652-65fb-500a-908b-391897c8393e', 'A', '20%', '', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('07a6e446-c850-5f5e-9049-875bebda7924', 'bbbab652-65fb-500a-908b-391897c8393e', 'B', '25%', '', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('10e9bd6d-1438-5a6e-8394-1b237757c99c', 'bbbab652-65fb-500a-908b-391897c8393e', 'C', '30%', '', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8d26cadb-caab-5b08-97ea-15b22bf90484', 'bbbab652-65fb-500a-908b-391897c8393e', 'D', '15%', '', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('90543e92-0cfd-5af0-8a91-b0f1f6858a95', 'bbbab652-65fb-500a-908b-391897c8393e', 'B', 'Standard 10 General Knowledge, None, Topic: Unclassified', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;

COMMIT;