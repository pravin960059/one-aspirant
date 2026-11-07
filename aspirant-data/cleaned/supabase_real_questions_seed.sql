-- ===================================================================
-- Aspirant Question Bank Batch: 8 Questions
-- ===================================================================
BEGIN;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('0c08ef5f-c4e8-5a40-99f5-bad6aeb6b844', 'Q_abfee7fc', 101, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('15f62195-81e8-5753-8606-0c99f147f0c1', '0c08ef5f-c4e8-5a40-99f5-bad6aeb6b844', 'en', 'The acids present in Grape and Tomato are ___________,')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fbcb33f5-1ccf-5c5f-944f-5b7f30cbb9d2', '0c08ef5f-c4e8-5a40-99f5-bad6aeb6b844', 'ta', 'திராட்சை மற்றும் தக்காளியில் உள்ள அமிலங்கள் ___________ ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('2281250e-5c60-5a3c-8389-66e418db718d', '0c08ef5f-c4e8-5a40-99f5-bad6aeb6b844', 'C', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('64638466-1661-576d-9518-ee2f0a36c499', 'Q_751ceccf', 102, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c842981c-0494-5122-a9e9-a2a140020f71', '64638466-1661-576d-9518-ee2f0a36c499', 'en', 'Match the following:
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
VALUES ('c9afdf73-ceb1-530f-837f-3559b9d6f2d2', '64638466-1661-576d-9518-ee2f0a36c499', 'ta', 'கீழ்க்காண்பவற்றை பொருத்துக:
(a) பெருமூளையடி புறணி
(b) ஹைப்போதலாமஸ்
(c) சிறுமூளை
(d) பான்ஸ்

1. உடல் வெப்பநிலையைக் கட்டுப்படுத்துதல்
2. உணர்வுகளைப் பெறுதல்
3. உறக்க-விழிப்பு சுழற்சி
4. உடல் சமநிலை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('635eaac1-63c4-5a0c-8bf0-409ed02f8c5c', '64638466-1661-576d-9518-ee2f0a36c499', 'D', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('54eb596c-6a50-5d1c-9c70-5d318fafe074', 'Q_b4a451fc', 103, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9bb11f2b-0b60-5c05-a9dd-9367e6959531', '54eb596c-6a50-5d1c-9c70-5d318fafe074', 'en', '103. Match the following :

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
VALUES ('0773fcfe-f881-5cba-b9b9-f4d6739f6aca', '54eb596c-6a50-5d1c-9c70-5d318fafe074', 'ta', '103. கீழ்க்காண்பனவற்றை பொருத்துக :

(a) கொனிமீட்
(b) டைட்டன்
(c) நெப்டியூன்
(d) ட்ரைட்டான்

1. அதன் கோளின் சுழற்சிக்கு எதிர் திசையில் சுற்றும்
2. பச்சை நிற விண்மீன் போன்ற தோற்றம்
3. சூரிய மண்டலத்தின் மேகங்களுடன் கூடிய நிலவு
4. சூரிய மண்டலத்தின் மிகப் பெரிய நிலவு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('57533578-5628-5694-bb21-a669044dde3b', '54eb596c-6a50-5d1c-9c70-5d318fafe074', 'A', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('e7ddfe0d-f49a-59dc-a665-403ed92fe2b6', 'Q_f6ff6eaa', 104, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5daefd42-59b9-5424-a2d8-367413bbd869', 'e7ddfe0d-f49a-59dc-a665-403ed92fe2b6', 'en', 'Who is the Chief Executive Authority of the Municipal Corporation?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('71a5c1c7-1397-5c27-9a3e-cefa1fece006', 'e7ddfe0d-f49a-59dc-a665-403ed92fe2b6', 'ta', 'நகராட்சி நிர்வாகத்தின் முதன்மை நிர்வாக அலுவலர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('0ef84b7c-adb8-554a-afe1-900481d9311b', 'e7ddfe0d-f49a-59dc-a665-403ed92fe2b6', 'B', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('036b2bea-0df0-5bde-a165-d04ab1dc66e1', 'Q_0d1225a8', 105, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f263923a-3b56-59ba-9f4f-f5027920cfbb', '036b2bea-0df0-5bde-a165-d04ab1dc66e1', 'en', 'One of history''s great oration, “I have a dream” was given by')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7d98f1ff-a252-5908-8498-64e068f55df2', '036b2bea-0df0-5bde-a165-d04ab1dc66e1', 'ta', 'வரலாற்றில் சிறந்த சொற்பொழிவுகளில் ஒன்றான, “எனக்கு ஒரு கனவு இருக்கிறது” என்று கூறியது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('fa5b7225-5d92-5ce0-812c-cce2a7ba2f89', '036b2bea-0df0-5bde-a165-d04ab1dc66e1', 'C', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('1374ff48-9cf5-5874-8eef-52b17301bd9e', 'Q_2c2097f9', 106, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e21bda70-6785-5604-a75b-4463ada64450', '1374ff48-9cf5-5874-8eef-52b17301bd9e', 'en', 'Samagara Shiksha Abhiyan Scheme aims to')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('31b9f77f-c1c1-5964-9a6a-5d2f5365e4bd', '1374ff48-9cf5-5874-8eef-52b17301bd9e', 'ta', 'சமக்ரா சிக்ஷா அபியான் திட்டத்தின் நோக்கம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('66d8a579-4303-5a54-9fd2-090ea50f85d2', '1374ff48-9cf5-5874-8eef-52b17301bd9e', 'A', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('e9e87643-01a1-5d00-8c9e-bbf08a823e4b', 'Q_91d040b2', 107, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a109dcca-5f00-5496-baa8-a9d1ce656b1e', 'e9e87643-01a1-5d00-8c9e-bbf08a823e4b', 'en', 'Who is the author of the book “Ambedkar : A Life”?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c39b27e2-f00d-5096-8ab2-d071ea475d61', 'e9e87643-01a1-5d00-8c9e-bbf08a823e4b', 'ta', '“அம்பேத்கர் : ஒரு வாழ்க்கை” என்னும் புத்தகத்தை எழுதியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('b90a806b-e49d-5e2b-badb-249060904f29', 'e9e87643-01a1-5d00-8c9e-bbf08a823e4b', 'A', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('cfc4fa3f-2d38-5a2c-9554-f02923d62685', 'Q_1ad276f2', 108, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('08bdfe27-72a6-59df-9844-c685d1ced13a', 'cfc4fa3f-2d38-5a2c-9554-f02923d62685', 'en', 'Match the Religion and Place of worship :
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
VALUES ('bc06dd0a-affc-513f-881c-8c0336acd634', 'cfc4fa3f-2d38-5a2c-9554-f02923d62685', 'ta', 'மதம் மற்றும் வழிபாட்டுத் தலங்களைப் பொருத்துக :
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


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('a1a039c4-752c-5a93-acb6-c610d06841ec', 'cfc4fa3f-2d38-5a2c-9554-f02923d62685', 'D', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;

COMMIT;