-- ===================================================================
-- Aspirant Question Bank Batch: 30 Questions
-- ===================================================================
BEGIN;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('510f53d4-efc2-55ba-908f-4c760ec213da', 'TNPSC_G1_2022_0001', 1, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students often associate smoking primarily with nicotine due to its addictive nature, overlooking other highly toxic or carcinogenic compounds.", "trap_reason_ta": "மாணவர்கள் புகைபிடித்தலை பெரும்பாலும் நிகோடின் உடன் தொடர்புபடுத்துவதால், பிற அதிக நச்சுத்தன்மை கொண்ட அல்லது புற்றுநோய்க் காரணிகளைத் தவறவிடலாம்.", "shortcut_tip_en": "Beyond addictive substances like nicotine, remember to identify gases like carbon monoxide and known carcinogens like benzene as primary contaminants.", "shortcut_tip_ta": "நிகோடின் போன்ற அடிமையாக்கும் பொருட்களுக்கு அப்பால், கார்பன் மோனாக்சைடு மற்றும் பென்சீன் போன்ற வாயுக்கள் மற்றும் அறியப்பட்ட புற்றுநோய்க் காரணிகளை முதன்மை மாசுக்களாக அடையாளம் காண நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7436c733-53a1-5146-bdf1-39d6bd266a46', '510f53d4-efc2-55ba-908f-4c760ec213da', 'en', 'The primary contaminant included in cigar smoke is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('53630c42-5d95-5a10-881b-8d20755ac46e', '510f53d4-efc2-55ba-908f-4c760ec213da', 'ta', 'சிகரெட் புகையில் உள்ள முதல்நிலை மாசு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('27bcebdd-aac5-5f4c-8c79-959795e62ab3', '510f53d4-efc2-55ba-908f-4c760ec213da', 'A', 'Carbon monoxide and dioxide', 'கார்பன் மோனாக்சைடு மற்றும் டைஆக்சைடு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('45829432-17ad-5a4b-97fc-1f4d93bb4270', '510f53d4-efc2-55ba-908f-4c760ec213da', 'B', 'Carbon monoxide and Nicotine', 'கார்பன் மோனாக்சைடு மற்றும் நிகோடின்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('947f79b1-d30e-59b4-84ac-d47be1df60bb', '510f53d4-efc2-55ba-908f-4c760ec213da', 'C', 'Carbon monoxide and Benzene', 'கார்பன் மோனாக்சைடு மற்றும் பென்சீன்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('602c51bc-de22-5b9a-b24b-9b15070fd69d', '510f53d4-efc2-55ba-908f-4c760ec213da', 'D', 'Dioxicine and benzene', 'டைஆக்சின் மற்றும் பென்சீன்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('f751d8f2-3764-5d13-a0c7-be03993fc030', '510f53d4-efc2-55ba-908f-4c760ec213da', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2066d516-9be8-51b3-90c9-08d3627b7550', '510f53d4-efc2-55ba-908f-4c760ec213da', 'C', 'Cigar smoke contains various harmful chemicals; Carbon monoxide is a toxic gas, and Benzene is a known carcinogen, both considered primary contaminants.', 'சிகரெட் புகையில் பல்வேறு தீங்கு விளைவிக்கும் இரசாயனங்கள் உள்ளன; கார்பன் மோனாக்சைடு ஒரு நச்சு வாயு, மற்றும் பென்சீன் ஒரு அறியப்பட்ட புற்றுநோய்க் காரணி, இவை இரண்டும் முதன்மை மாசுக்களாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '510f53d4-efc2-55ba-908f-4c760ec213da', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('30febecb-ece0-5b4d-80ae-53cd9e36aad0', 'TNPSC_G1_2022_0002', 2, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse the initial impulse with a continuous increase in momentum during the upward trajectory, or forget that velocity decreases against gravity.", "trap_reason_ta": "மாணவர்கள் ஆரம்ப உந்தத்தை மேல்நோக்கி செல்லும் போது உந்தம் தொடர்ந்து அதிகரிக்கும் என தவறாக நினைக்கலாம், அல்லது புவியீர்ப்புக்கு எதிராக திசைவேகம் குறைகிறது என்பதை மறக்கலாம்.", "shortcut_tip_en": "Remember that upward motion against gravity increases potential energy, while kinetic energy and momentum decrease until the peak height is reached.", "shortcut_tip_ta": "புவியீர்ப்புக்கு எதிராக மேல்நோக்கி செல்லும் இயக்கம் நிலை ஆற்றலை அதிகரிக்கும் என்பதையும், உச்ச உயரத்தை அடையும் வரை இயக்க ஆற்றல் மற்றும் உந்தம் குறையும் என்பதையும் நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8ffa6b94-f41e-54bf-a505-a4feb9955870', '30febecb-ece0-5b4d-80ae-53cd9e36aad0', 'en', 'When a ball is projected upwards there is an increase in its
1. Potential Energy
2. Momentum
3. Kinetic Energy')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('365d158e-9bd8-58d4-97ee-482c509fbd31', '30febecb-ece0-5b4d-80ae-53cd9e36aad0', 'ta', 'பந்தை மேலே எறியும்போது அது மேலே செல்கிறது. அப்பொழுது பந்தில் கீழ்க்கண்டவற்றுள் எது அதிகரிக்கிறது?
1. நிலை ஆற்றல் (அ) சாத்தியமான ஆற்றல்
2. உந்தம்
3. இயக்க ஆற்றல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('460cf516-86fa-5837-a295-e2ab11c4aff1', '30febecb-ece0-5b4d-80ae-53cd9e36aad0', 'A', '1 only', '1 மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('899b6304-94eb-5e8d-a40b-445dad2bd6ec', '30febecb-ece0-5b4d-80ae-53cd9e36aad0', 'B', '1 and 2 only', '1 மற்றும் 2 மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4b978076-3a48-5094-bb7b-0bb69c9b8631', '30febecb-ece0-5b4d-80ae-53cd9e36aad0', 'C', '2 only', '2 மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('44c6249a-7304-5f3c-a1e2-f8e6da6e008d', '30febecb-ece0-5b4d-80ae-53cd9e36aad0', 'D', '2 and 3 only', '2 மற்றும் 3 மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('71e1c7f1-bafc-5bbb-aee7-efcb12803146', '30febecb-ece0-5b4d-80ae-53cd9e36aad0', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c0ec2304-4b49-510e-b810-6f1010c4615d', '30febecb-ece0-5b4d-80ae-53cd9e36aad0', 'A', 'As a ball is projected upwards, its height increases, which directly leads to an increase in its potential energy. Its velocity decreases, so kinetic energy and momentum decrease.', 'ஒரு பந்து மேல்நோக்கி எறியப்படும்போது, அதன் உயரம் அதிகரிக்கிறது, இது அதன் நிலை ஆற்றலை நேரடியாக அதிகரிக்கச் செய்கிறது. அதன் திசைவேகம் குறைவதால், இயக்க ஆற்றல் மற்றும் உந்தம் குறைகின்றன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '30febecb-ece0-5b4d-80ae-53cd9e36aad0', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('eaf233ae-bbf6-54f6-9471-e632ffdb03e9', 'TNPSC_G1_2022_0003', 3, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Option C describes a mechanism of adaptation (altering morphology), but the question asks what the statement infers regarding the pressure and the necessity to adjust. The core inference from ''selective pressures upon the population to which it must adjust'' is the consequence of not adjusting.", "trap_reason_ta": "விருப்பம் C தகவமைப்பின் ஒரு வழிமுறையை (உருவ அமைப்பை மாற்றுவது) விவரிக்கிறது. ஆனால் கேள்வி, ''அழுத்தம்'' மற்றும் ''சரிசெய்ய வேண்டிய அவசியம்'' குறித்து அறிக்கை என்ன ஊகிக்கிறது என்று கேட்கிறது. ''மக்கள் தொகையின் மீது தேர்ந்தெடுக்கப்பட்ட அழுத்தங்கள், அதற்கு சரிசெய்ய வேண்டும்'' என்பதிலிருந்து கிடைக்கும் முக்கிய ஊகம், சரிசெய்யாததின் விளைவு பற்றியது.", "shortcut_tip_en": "The phrase ''must adjust'' implies a negative consequence for failure to adjust. Look for the option describing this consequence.", "shortcut_tip_ta": "''சரிசெய்ய வேண்டும்'' என்ற சொற்றொடர், சரிசெய்யத் தவறினால் ஒரு எதிர்மறையான விளைவைக் குறிக்கிறது. இந்த விளைவை விவரிக்கும் விருப்பத்தைத் தேடுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fb68841b-48e6-52cc-a648-f6da96142bde', 'eaf233ae-bbf6-54f6-9471-e632ffdb03e9', 'en', 'Alterations in the environments represent selective pressures upon the population to which it must adjust. This statement infers that')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('152a2874-1138-5aa3-85bf-469c8d5d4678', 'eaf233ae-bbf6-54f6-9471-e632ffdb03e9', 'ta', 'சுற்றுச்சூழலில் ஏற்படும் மாற்றங்கள், மக்கள் / ஜன தொகையைச் சரி செய்ய வேண்டிய தேர்ந்தெடுக்கப்பட்ட அழுத்தங்களைக் குறிக்கின்றன என்பதை இந்த அறிக்கை உணர்த்துகிறது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b5abbeef-bfdb-5be3-94c1-a14a12d97e01', 'eaf233ae-bbf6-54f6-9471-e632ffdb03e9', 'A', 'Organisms will increase in population in a changed environment', 'மாறிவரும் சூழலில் உயிரினங்கள் தொகை அதிகரிக்கும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be9f00e2-d9b5-5cbc-a9f0-c197461708aa', 'eaf233ae-bbf6-54f6-9471-e632ffdb03e9', 'B', 'Organisms which fail to adjust to the changed environment must vanish', 'மாறிய சூழலுக்கு ஏற்ப மாறாத உயிரினங்கள் அழிந்து போக நேரிடும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cc173323-0c3d-57bb-920c-780b54c31838', 'eaf233ae-bbf6-54f6-9471-e632ffdb03e9', 'C', 'Organisms will alter their morphology to adapt to changes in the environment', 'சுற்றுச்சூழல் ஏற்படும் மாற்றங்களுக்கு ஏற்ப உயிரினங்கள் தங்கள் உருவ அமைப்பை மாற்றிக் கொள்ளும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('75b83e3b-b71c-5159-b7f2-05ad04c6648e', 'eaf233ae-bbf6-54f6-9471-e632ffdb03e9', 'D', 'Organisms will change the environment under selective pressure', 'தேர்ந்தெடுக்கப்பட்ட அழுத்தத்தின் கீழ் உயிரினங்கள் சூழலை மாற்றும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('02b78b1d-1c8e-5342-bf2b-8e6b015ae217', 'eaf233ae-bbf6-54f6-9471-e632ffdb03e9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ce68bca9-915b-58e6-9c95-1471155484ce', 'eaf233ae-bbf6-54f6-9471-e632ffdb03e9', 'B', 'Selective pressures eliminate individuals less suited to a changed environment. Therefore, organisms that fail to adapt will not survive or reproduce, leading to their decline or vanishing. This is a fundamental concept of natural selection.', 'தேர்ந்தெடுத்த அழுத்தங்கள் மாறிய சூழலுக்குப் பொருந்தாத தனிநபர்களை நீக்குகின்றன. எனவே, சூழலுக்கு ஏற்ப தகவமைத்துக் கொள்ளாத உயிரினங்கள் பிழைத்து இனப்பெருக்கம் செய்ய முடியாமல், அவற்றின் எண்ணிக்கை குறைந்து அல்லது மறைந்துவிடும். இது இயற்கைத் தேர்வின் அடிப்படை கருத்து.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'eaf233ae-bbf6-54f6-9471-e632ffdb03e9', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('b581480a-786a-5b71-8031-1e9eb8ed5eaf', 'TNPSC_G1_2022_0004', 4, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students often confuse Helicase with Polymerase, which is involved in synthesizing new DNA strands, not unwinding.", "trap_reason_ta": "மாணவர்கள் ஹெலிகேஸை பாலிமரேஸ் உடன் அடிக்கடி குழப்பிக் கொள்கிறார்கள், பாலிமரேஸ் புதிய DNA இழைகளை ஒருங்கிணைப்பதில் ஈடுபடுகிறது, பிரிப்பதில் அல்ல.", "shortcut_tip_en": "Remember ''H'' for Helicase, which ''Helps'' unwind the DNA Helix.", "shortcut_tip_ta": "''H'' என்பதன் ஹெலிகேஸ், DNA சுருளை ''அவிழ்க்க'' உதவுகிறது என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fa753a64-1128-5e58-8c60-bf51a6c3e111', 'b581480a-786a-5b71-8031-1e9eb8ed5eaf', 'en', 'The enzyme involved in unwinding of DNA is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2cdb7ac2-665b-58ad-a311-bca7bfafdf77', 'b581480a-786a-5b71-8031-1e9eb8ed5eaf', 'ta', 'DNA-வை இரண்டு இழைகளாக பிரிப்பதில் ஈடுபடும் நொதி யாது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5e898fd8-e7af-543b-8cf9-dc73e5df3cbc', 'b581480a-786a-5b71-8031-1e9eb8ed5eaf', 'A', 'Telomerase', 'டெலோமரேஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3cbe5212-6dda-57ac-b068-eaf8dfeea174', 'b581480a-786a-5b71-8031-1e9eb8ed5eaf', 'B', 'Helicase', 'ஹெலிகேஸ்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ad936a35-806f-5b5e-a12d-2a9b253e2455', 'b581480a-786a-5b71-8031-1e9eb8ed5eaf', 'C', 'Polymerase', 'பாலிமரேஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3d88e67d-47ab-5dff-932a-0d2a6412169c', 'b581480a-786a-5b71-8031-1e9eb8ed5eaf', 'D', 'Ligase', 'லிகேஸ்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4dcbf054-5322-52aa-9933-6188ec40e336', 'b581480a-786a-5b71-8031-1e9eb8ed5eaf', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('77815c2a-f807-515b-93e4-e366de0d0dfd', 'b581480a-786a-5b71-8031-1e9eb8ed5eaf', 'B', 'Helicase is the enzyme responsible for unwinding the DNA double helix, separating the two strands during replication and transcription. This allows other enzymes to access the genetic information.', 'ஹெலிகேஸ் என்பது DNA இரட்டைச் சுருளை அவிழ்த்து, நகலாக்கம் மற்றும் படியெடுத்தலின் போது இரண்டு இழைகளையும் பிரிக்கும் நொதியாகும். இது மரபணு தகவல்களை பிற நொதிகள் அணுக அனுமதிக்கிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'b581480a-786a-5b71-8031-1e9eb8ed5eaf', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('37bdbdd3-9e36-5c70-b3f0-028e31edf41f', 'TNPSC_G1_2022_0005', 5, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-biology-plant-physiology'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "While imbibition leads to breaking dormancy, the direct and immediate effect at a cellular level is the resumption of metabolic activities.", "trap_reason_ta": "நீர் உறிஞ்சுதல் உறக்கத்தை உடைக்க வழிவகுத்தாலும், செல்லுலார் மட்டத்தில் உடனடி விளைவு வளர்சிதை மாற்ற செயல்பாடுகளை மீண்டும் தொடங்குவதாகும்.", "shortcut_tip_en": "Think of imbibition as ''waking up'' the seed''s internal machinery (metabolism) before visible growth or dormancy release.", "shortcut_tip_ta": "நீர் உறிஞ்சுதல் என்பது விதையின் உள் இயந்திரங்களை (வளர்சிதை மாற்றத்தை) ''எழுப்புவது'' என்று நினைத்துப் பாருங்கள், இது புலப்படும் வளர்ச்சி அல்லது உறக்கத்தை விடுவிப்பதற்கு முன் நிகழ்கிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a1cfffe7-f9a4-5ed6-9912-a2e0ea1a4de0', '37bdbdd3-9e36-5c70-b3f0-028e31edf41f', 'en', 'The first step in the seed germination is imbibition of water which induce the')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c7f5b255-ca06-50b9-9a25-722ad122e12d', '37bdbdd3-9e36-5c70-b3f0-028e31edf41f', 'ta', 'விதை முளைத்தலின் முதல் நிலையாக நீர் உறிஞ்சப்படும் போது, இது எதை தூண்டுகிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c2b7bae0-7451-5131-8cff-c5a51c267a7e', '37bdbdd3-9e36-5c70-b3f0-028e31edf41f', 'A', 'Stimulation of plumule', 'முளை குருத்து தூண்டப்படுகிறது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('fe21ad56-5e47-58fa-80ac-1e0991086607', '37bdbdd3-9e36-5c70-b3f0-028e31edf41f', 'B', 'Breaking dormancy', 'விதை உறக்கம் தடைபடுகிறது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0d0af796-9da8-57c4-9a43-29a935b150d6', '37bdbdd3-9e36-5c70-b3f0-028e31edf41f', 'C', 'Growth of radicle', 'விதைவேர் வளர்கிறது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1026ab63-c953-538d-a6f2-6b8423513d37', '37bdbdd3-9e36-5c70-b3f0-028e31edf41f', 'D', 'Resumes metabolic activities', 'செல் இயக்கம் துவங்குகிறது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0e6b7d82-a448-5021-a460-1ce3d1519e26', '37bdbdd3-9e36-5c70-b3f0-028e31edf41f', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('0df5744b-61bf-50cd-a2c5-249cb4e4d1a7', '37bdbdd3-9e36-5c70-b3f0-028e31edf41f', 'ALL', 'Imbibition is the initial uptake of water by the dry seed, which rehydrates the tissues and activates enzymes, thereby resuming the metabolic activities necessary for germination.', 'நீர் உறிஞ்சுதல் என்பது காய்ந்த விதை நீரால் புத்துயிர் பெறுவதாகும், இது திசுக்களை நீரேற்றம் செய்து நொதிகளை செயல்படுத்துகிறது, இதன் மூலம் முளைத்தலுக்கு தேவையான வளர்சிதை மாற்ற செயல்பாடுகளை மீண்டும் தொடங்குகிறது.', 'Standard 10 General Science, Biology & Ecology, Topic: Plant Physiology & Photosynthesis', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '37bdbdd3-9e36-5c70-b3f0-028e31edf41f', id, true, 1.0
FROM topics WHERE title_en = 'Plant Physiology & Photosynthesis' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('bf49fb96-0f8b-532e-b384-52dbaa38a68b', 'TNPSC_G1_2022_0006', 6, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might correctly identify Picric Acid but incorrectly assume Benzoic Acid also fits the criterion of ''three same electron-withdrawing groups'', overlooking the specificity.", "trap_reason_ta": "மாணவர்கள் பிக்ரிக் அமிலத்தை சரியாக அடையாளம் கண்டாலும், ''மூன்று ஒரே எலக்ட்ரான் கவர் தொகுதிகள்'' என்ற நிபந்தனைக்கு பென்சாயிக் அமிலமும் பொருந்துவதாகத் தவறாகக் கருதலாம், அதன் குறிப்பிட்ட தன்மையை கவனிக்காமல் போகலாம்.", "shortcut_tip_en": "Focus on compounds with multiple *identical* strong electron-withdrawing groups on an aromatic ring, which dramatically increase acidity.", "shortcut_tip_ta": "ஒரு அரோமேடிக் வளையத்தில் பல *ஒரே மாதிரியான* வலுவான எலக்ட்ரான் கவர் தொகுதிகள் உள்ள சேர்மங்களில் கவனம் செலுத்துங்கள், அவை அமிலத்தன்மையை வியத்தகு முறையில் அதிகரிக்கும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('11e5cbf7-efca-5788-964e-88f6691342f9', 'bf49fb96-0f8b-532e-b384-52dbaa38a68b', 'en', 'Which is the stronger acid than phenol due to the presence of three same electron with drawing groups
(i) O-Toluic Acid
(ii) Benzoic acid
(iii) Salicylic Acid
(iv) Picric Acid')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('73c43d98-e92d-548d-9ba9-816c6f8b9e3f', 'bf49fb96-0f8b-532e-b384-52dbaa38a68b', 'ta', 'பீனாலை விட வலிமை மிகு, மற்றும் மூன்று அதே எலக்ட்ரான் கவர் திறன் கொண்ட தொகுதிகள் பெற்றுள்ள அமிலம் எது?
(i) O-டொலுயிக் அமிலம்
(ii) பென்சாயிக் அமிலம்
(iii) சாலிசிலிக் அமிலம்
(iv) பிக்ரிக் அமிலம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2cbabc6d-a802-5025-be1e-f50fd2d7e789', 'bf49fb96-0f8b-532e-b384-52dbaa38a68b', 'A', '(iii) only', '(iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ab42e8a0-ae6c-5810-82c9-9b2ac75232b1', 'bf49fb96-0f8b-532e-b384-52dbaa38a68b', 'B', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3ebc7c84-a05c-549c-9022-0eefc5e44c89', 'bf49fb96-0f8b-532e-b384-52dbaa38a68b', 'C', '(ii) and (iv) only', '(ii) மற்றும் (iv) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c97a4314-887e-5c89-b430-64b1b60ff96d', 'bf49fb96-0f8b-532e-b384-52dbaa38a68b', 'D', '(iv) only', '(iv) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('51f28f61-c25b-5704-b3f2-b31a103c8514', 'bf49fb96-0f8b-532e-b384-52dbaa38a68b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('fd267aaa-9343-542b-a956-5c25049b800a', 'bf49fb96-0f8b-532e-b384-52dbaa38a68b', 'D', 'Picric acid (2,4,6-trinitrophenol) is significantly more acidic than phenol due to the strong electron-withdrawing effect of the three nitro (-NO2) groups, which stabilize the phenoxide ion. These three nitro groups perfectly match the condition of "three same electron-withdrawing groups."', 'பிக்ரிக் அமிலம் (2,4,6-ட்ரைநைட்ரோபீனால்) மூன்று நைட்ரோ (-NO2) தொகுதிகளின் வலுவான எலக்ட்ரான் கவர் விளைவு காரணமாக பீனாலை விட மிகவும் அமிலத்தன்மை கொண்டது, இது பினாக்ஸைடு அயனியை நிலைப்படுத்துகிறது. இந்த மூன்று நைட்ரோ தொகுதிகள் "மூன்று ஒரே எலக்ட்ரான் கவர் தொகுதிகள்" என்ற நிபந்தனைக்கு சரியாகப் பொருந்தும்.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'bf49fb96-0f8b-532e-b384-52dbaa38a68b', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('15e986f4-b0c0-593e-b361-5370c9d8a67e', 'TNPSC_G1_2022_0007', 7, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Students might choose ''Scientific knowledge'' as it seems directly related, but the question asks about the study of the *history of science* which requires a broader context.", "trap_reason_ta": "அறிவியல் அறிவு நேரடியாக தொடர்புடையது எனத் தோன்றினாலும், அறிவியல் வரலாற்றைப் படிப்பது என்பது பரந்த சூழலைக் கோருகிறது.", "shortcut_tip_en": "Look for options that encompass a broader, more holistic understanding when studying the *history* of a field.", "shortcut_tip_ta": "ஒரு துறையின் *வரலாற்றைப்* படிக்கும்போது பரந்த, முழுமையான புரிதலை உள்ளடக்கிய விருப்பங்களைத் தேடுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('845f6a0d-9e1e-51ba-be08-57c4b618073a', '15e986f4-b0c0-593e-b361-5370c9d8a67e', 'en', 'Which is the one considered to be more important to study the History of science is')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5b2dc460-6cb7-55bc-9f43-95cd748ad847', '15e986f4-b0c0-593e-b361-5370c9d8a67e', 'ta', 'அறிவியல் வரலாற்றினைக் கற்பதில் மிக முக்கியமானதாகக் கருதப்படும் ஒன்று')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1ae3cc4-79ac-58b4-92e4-b112cd25a01c', '15e986f4-b0c0-593e-b361-5370c9d8a67e', 'A', 'Antiquarian curiosity', 'பழம்பொருள் மீது ஆர்வம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('facf9b1e-b5e7-5d36-a549-c418c6bb24eb', '15e986f4-b0c0-593e-b361-5370c9d8a67e', 'B', 'Logical reasoning', 'தர்க்க ரீதியாகக் காரணங்காணல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d7e886ce-5041-54a3-b21a-63388667c42c', '15e986f4-b0c0-593e-b361-5370c9d8a67e', 'C', 'Scientific knowledge', 'அறிவியல் அறிவு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('02db11d8-2bbb-59b6-9b27-63237ae0fb38', '15e986f4-b0c0-593e-b361-5370c9d8a67e', 'D', 'Conjunction with philosophy', 'தத்துவத்துடன் இணைப்பு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ed72acda-7037-50fa-8325-7a4d8924d388', '15e986f4-b0c0-593e-b361-5370c9d8a67e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2afcbd14-6c67-55d4-9f1b-6bc68ab8fb60', '15e986f4-b0c0-593e-b361-5370c9d8a67e', 'D', 'The history of science is deeply intertwined with philosophy, as philosophical ideas often shape scientific inquiry and vice-versa. Understanding this conjunction provides a comprehensive view of scientific evolution.', 'அறிவியல் வரலாறு தத்துவத்துடன் நெருக்கமாகப் பிணைக்கப்பட்டுள்ளது, ஏனெனில் தத்துவக் கருத்துக்கள் அறிவியல் ஆராய்ச்சியை வடிவமைக்கின்றன. இந்த இணைப்பைப் புரிந்துகொள்வது அறிவியல் வளர்ச்சியின் ஒரு முழுமையான பார்வையை அளிக்கிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '15e986f4-b0c0-593e-b361-5370c9d8a67e', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('74a0f544-bb77-5a98-bd7a-6e1d15bb956b', 'TNPSC_G1_2022_0008', 8, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Carbon Dioxide is a major greenhouse gas contributing to climate change, but El Niño is a specific phenomenon causing *adverse changes in global climate pattern* resulting in floods and droughts.", "trap_reason_ta": "கார்பன் டை ஆக்சைடு காலநிலை மாற்றத்திற்கு பங்களிக்கும் ஒரு முக்கிய பசுமை இல்ல வாயு. ஆனால், வெள்ளம் மற்றும் வறட்சிக்கு காரணமான *உலகளாவிய காலநிலை மாற்றங்களை* ஏற்படுத்தும் ஒரு குறிப்பிட்ட நிகழ்வு எல் நினோ ஆகும்.", "shortcut_tip_en": "Distinguish between general causes of climate change (like CO2) and specific climate phenomena with immediate widespread impacts (like El Niño).", "shortcut_tip_ta": "காலநிலை மாற்றத்தின் பொதுவான காரணங்களுக்கும் (CO2 போன்றவை) உடனடி பரவலான தாக்கங்களைக் கொண்ட குறிப்பிட்ட காலநிலை நிகழ்வுகளுக்கும் (எல் நினோ போன்றவை) உள்ள வேறுபாட்டைப் புரிந்து கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fe56b9e7-a9f5-5f98-b065-4131347012ee', '74a0f544-bb77-5a98-bd7a-6e1d15bb956b', 'en', 'Which one of the following phenomenon cause adverse changes in global climate pattern and wreak havoc world wide in the form of floods and droughts?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d1cf1050-2ff3-5602-b8b3-47d523bceebd', '74a0f544-bb77-5a98-bd7a-6e1d15bb956b', 'ta', 'கீழ்க்காண்பவற்றில் எந்த ஒன்று, உலக அளவில், வெள்ளம் வரட்சி என்ற வடிவங்களில், புவித் தட்பவெப்ப முறைகளில் பாதகமான மாற்றங்களை ஏற்படுத்தி, இயற்கைப் பேரழிவுகள் நிகழக் காரணமாக இருக்கிறது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('47259c3a-c391-5464-8263-12ebc9602220', '74a0f544-bb77-5a98-bd7a-6e1d15bb956b', 'A', 'Carbon Dioxide', 'கரிமில வாயு', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5c5a1e41-3e4e-5811-9116-0f5810ad45a3', '74a0f544-bb77-5a98-bd7a-6e1d15bb956b', 'B', 'El-Nino', 'எல் - நினோ', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4b7383e8-f03d-5e68-9c3b-fed8a0cb2ecb', '74a0f544-bb77-5a98-bd7a-6e1d15bb956b', 'C', 'Tropical cyclones', 'வெப்பமண்டல சூறாவளி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cb7977df-46a0-5a40-90a7-ee7128512d12', '74a0f544-bb77-5a98-bd7a-6e1d15bb956b', 'D', 'Itai-Itai', 'இட்டாய் - இட்டாய்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4dc94f77-718a-59fd-b1ca-cf9cceb65c58', '74a0f544-bb77-5a98-bd7a-6e1d15bb956b', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('78441c4a-2017-5d58-bf76-b0d12c9dcbf2', '74a0f544-bb77-5a98-bd7a-6e1d15bb956b', 'B', 'El Niño is a climate pattern that describes the unusual warming of surface waters in the eastern tropical Pacific Ocean, leading to significant disruptions in global weather patterns, causing floods and droughts.', 'எல் நினோ என்பது கிழக்கு பசிபிக் பெருங்கடலில் மேற்பரப்பு நீர் வெப்பமடைவதைக் குறிக்கும் ஒரு காலநிலை அமைப்பு. இது உலகளாவிய வானிலை முறைகளில் குறிப்பிடத்தக்க மாற்றங்களை ஏற்படுத்தி, வெள்ளம் மற்றும் வறட்சிக்கு வழிவகுக்கிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '74a0f544-bb77-5a98-bd7a-6e1d15bb956b', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('8446db46-62d2-50d2-8a37-48505fde96da', 'TNPSC_G1_2022_0009', 9, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Option C correctly identifies (a) and (d) but incorrectly matches Bt Toxin with Herbicide and Glyphosate with Insecticide, reversing their actual functions.", "trap_reason_ta": "விருப்பம் C, (a) மற்றும் (d) ஆகியவற்றை சரியாகக் குறிப்பிட்டாலும், Bt நச்சுக்களை களைக்கொல்லியுடனும் கிளைபோசேட்டை பூச்சிக்கொல்லியுடனும் தவறாகப் பொருத்துகிறது, அவற்றின் உண்மையான செயல்பாடுகளை மாற்றியமைக்கிறது.", "shortcut_tip_en": "Start by matching the most distinct and commonly known items like Bt Toxin (Insecticide) and Glyphosate (Herbicide) to quickly narrow down the choices.", "shortcut_tip_ta": "Bt நச்சுக்கள் (பூச்சிக்கொல்லி) மற்றும் கிளைபோசேட் (களைக்கொல்லி) போன்ற மிகவும் வேறுபட்ட மற்றும் பொதுவாக அறியப்பட்ட பொருள்களை பொருத்துவதன் மூலம் விருப்பத்தேர்வுகளை விரைவாகக் குறைக்கலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9fa4124b-85b6-5092-a5fc-0cb99afe3643', '8446db46-62d2-50d2-8a37-48505fde96da', 'en', 'Match the following:')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2cd887bd-59d8-59c1-8450-3553c6edf8f8', '8446db46-62d2-50d2-8a37-48505fde96da', 'ta', 'கீழ்க்கண்டவற்றை பொருத்துக')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1c4d3855-188b-5061-b8ec-707a50ca2761', '8446db46-62d2-50d2-8a37-48505fde96da', 'A', '(a) 3 (b) 4 (c) 1 (d) 2', '(a) 3 (b) 4 (c) 1 (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b67fe3d6-0ec9-53c9-a81e-690f008e3623', '8446db46-62d2-50d2-8a37-48505fde96da', 'B', '(a) 2 (b) 1 (c) 4 (d) 3', '(a) 2 (b) 1 (c) 4 (d) 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8e607d9f-1fc4-553f-afc9-36be9885cc02', '8446db46-62d2-50d2-8a37-48505fde96da', 'C', '(a) 4 (b) 1 (c) 3 (d) 2', '(a) 4 (b) 1 (c) 3 (d) 2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0b1825f2-df5e-582a-bbab-c1b0a2eb7a87', '8446db46-62d2-50d2-8a37-48505fde96da', 'D', '(a) 4 (b) 3 (c) 1 (d) 2', '(a) 4 (b) 3 (c) 1 (d) 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('3d0aa1ef-36b0-5728-a576-63c8c45a8835', '8446db46-62d2-50d2-8a37-48505fde96da', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('aa04f54c-1035-56bf-bbbc-47470f66f414', '8446db46-62d2-50d2-8a37-48505fde96da', 'D', 'Polyethyleneglycol is utilized for protoplast fusion (cell fusion). Bt Toxin is a well-known insecticide. Glyphosate functions as a widely used herbicide. Proline accumulation contributes to plant stress tolerance.', 'பாலீத்திலீன் கிளைக்கால் உயிரணு இணைவுக்குப் (protoplast fusion) பயன்படுகிறது. Bt நச்சுக்கள் பூச்சிக்கொல்லியாகச் செயல்படுகின்றன. கிளைபோசேட் ஒரு களைக்கொல்லி ஆகும். புரோலின் தாவரங்களின் அழுத்த சகிப்புத்தன்மைக்கு பங்களிக்கிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '8446db46-62d2-50d2-8a37-48505fde96da', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4e8487eb-912a-579d-afd8-eb9286408748', 'TNPSC_G1_2022_0010', 10, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Students might incorrectly assume that since nanobots are small, their production is cheap or overlook the complexity of their fabrication.", "trap_reason_ta": "நானோபாட்கள் சிறியவை என்பதால் அவற்றின் உற்பத்தி மலிவானது என்று தவறாகக் கருதியோ அல்லது அவற்றின் தயாரிப்பின் சிக்கலான தன்மையைப் புறக்கணித்தோ மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Always critically evaluate statements about cost and practicality in emerging technologies; advanced tech is rarely ''very cheap'' in its early stages.", "shortcut_tip_ta": "வளர்ந்து வரும் தொழில்நுட்பங்களில் செலவு மற்றும் நடைமுறைத்தன்மை பற்றிய கூற்றுகளை விமர்சன ரீதியாக மதிப்பிடுங்கள்; ஆரம்ப கட்டங்களில் மேம்பட்ட தொழில்நுட்பம் அரிதாகவே ''மிகவும் மலிவானது''."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b84c4017-fab8-5354-892f-517429509fc1', '4e8487eb-912a-579d-afd8-eb9286408748', 'en', 'Which of the following statement is/are correct NANOBOTS are :
(1) Robots that carry out a very specific function at nano scale level
(2) They can be injected into blood stream
(3) They can be used to measure toxic elements in the environment
(4) They are very cheap to produce')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ebc7c8ae-55fb-5cc0-978a-62b157523c12', '4e8487eb-912a-579d-afd8-eb9286408748', 'ta', 'கீழ்க்காண்பவற்றுள் எது/எவை சரியான கூற்று ''NANOBOT'' நானோபாட் எனப்படுவது
(1) ஒரு குறிப்பிட்ட பணியை செய்ய உதவும் நானோமீட்டர் அளவிலான ரோபோட் ஆகும்
(2) இவற்றை இரத்த நாளங்களில் உட்புகுத்தலாம்
(3) இவற்றை சுற்றுச்சூழலில் உள்ள நச்சுப் பொருட்களை அளவிட பயன்படுத்தலாம்
(4) இவற்றை உற்பத்தி செய்வது மிக மலிவானது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('82d7be42-d0e0-5f1a-9347-b737f82bbf66', '4e8487eb-912a-579d-afd8-eb9286408748', 'A', '(1), (2) and (4)', '(1), (2) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('06bd6983-2a00-5031-8d78-045a38a65841', '4e8487eb-912a-579d-afd8-eb9286408748', 'B', '(1), (3) and (4)', '(1), (3) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1415f91c-8364-5362-8307-0dd8f9af769f', '4e8487eb-912a-579d-afd8-eb9286408748', 'C', '(1), (2) and (3)', '(1), (2) மற்றும் (3)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0de5c8cf-eff1-59d6-8901-5c91cc9e6c45', '4e8487eb-912a-579d-afd8-eb9286408748', 'D', '(1), (2), (3) and (4)', '(1), (2), (3) மற்றும் (4)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a8f73699-4a87-54f0-964f-a38fcb160ecf', '4e8487eb-912a-579d-afd8-eb9286408748', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('795512b5-b9ea-5cad-badb-de4348947998', '4e8487eb-912a-579d-afd8-eb9286408748', 'C', 'Nanobots are microscopic robots performing specific tasks at the nanoscale, including medical applications like injection into the bloodstream and environmental monitoring. However, their production is highly complex and currently expensive, not cheap.', 'நானோபாட்கள் நானோமீட்டர் அளவில் குறிப்பிட்ட பணிகளைச் செய்யும் நுண் ரோபோக்கள் ஆகும். இவை இரத்த நாளங்களில் செலுத்தப்பட்டு மருத்துவ பயன்பாடுகளுக்கும் மற்றும் சுற்றுச்சூழல் கண்காணிப்பிற்கும் பயன்படுத்தப்படுகின்றன. ஆனால், இவற்றின் உற்பத்தி செயல்முறை மிகவும் சிக்கலானது மற்றும் செலவு அதிகம், மலிவானது அல்ல.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4e8487eb-912a-579d-afd8-eb9286408748', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('440a4296-eae7-5868-923e-71e688287dcc', 'TNPSC_G1_2022_0011', 11, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Candidates might confuse other solar-related programs like Solar Cities Programme with the specific ''mission'' under NAPCC.", "trap_reason_ta": "மாணவர்கள் NAPCC இன் கீழ் உள்ள குறிப்பிட்ட ''பணி''யுடன் சூரிய நகரங்கள் திட்டம் போன்ற மற்ற சூரிய ஆற்றல் தொடர்பான திட்டங்களை குழப்பக்கூடும்.", "shortcut_tip_en": "Remember NSM as the flagship and first mission for solar energy under the NAPCC, launched in 2010.", "shortcut_tip_ta": "2010 இல் தொடங்கப்பட்ட NAPCC இன் கீழ் சூரிய ஆற்றலுக்கான முதன்மையான மற்றும் முதல் பணி NSM என்பதை நினைவில் கொள்க."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4703c1df-3c71-5ac0-9263-7f240d5e366f', '440a4296-eae7-5868-923e-71e688287dcc', 'en', '_________ was the first mission to be operationalized under the National Action Plan on Climate Change (NAPCC).')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5d7ff6c6-9d4c-592b-8729-b8a7c2f1bef4', '440a4296-eae7-5868-923e-71e688287dcc', 'ta', 'கால நிலை மாற்றம் குறித்த – தேசிய செயல் திட்டத்தின் கீழ் செயல்படுத்தப்பட உள்ள முதல் பணி __________ ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('95eb478b-77be-5901-a1a6-83bbb1da0255', '440a4296-eae7-5868-923e-71e688287dcc', 'A', 'Solar Cities Programme (SCP)', 'சூரிய ஒளி நகரங்கள் திட்டம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('95b68268-3c78-56b4-babb-157ad38d5845', '440a4296-eae7-5868-923e-71e688287dcc', 'B', 'National Solar Mission (NSM)', 'தேசிய சூரிய ஒளி பணி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('97e0b570-426c-5f7b-8261-5ade7af26eb2', '440a4296-eae7-5868-923e-71e688287dcc', 'C', 'Solar Green Building (SGB)', 'சூரிய ஒளி பச்சை கட்டிடம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31f1c14b-231f-54be-babe-5f0225ff6691', '440a4296-eae7-5868-923e-71e688287dcc', 'D', 'Development of Solar Cities (DSC)', 'சூரிய ஒளி நகரங்களின் வளர்ச்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5a42870c-ceb8-572c-9eb0-e44ba15beaa8', '440a4296-eae7-5868-923e-71e688287dcc', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('4072852f-a8b9-567c-82e2-e3e7f9312b65', '440a4296-eae7-5868-923e-71e688287dcc', 'B', 'The National Solar Mission (NSM) was the first mission launched under NAPCC in 2010. It aims to promote solar energy and align with climate goals.', 'தேசிய சூரிய ஒளி பணி (NSM) ஆனது காலநிலை மாற்றம் குறித்த தேசிய செயல் திட்டத்தின் கீழ் 2010 இல் தொடங்கப்பட்ட முதல் பணியாகும். இது சூரிய ஆற்றலை மேம்படுத்துவதை நோக்கமாகக் கொண்டது.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '440a4296-eae7-5868-923e-71e688287dcc', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4ea12091-7b88-54b3-8925-0c3b4461a286', 'TNPSC_G1_2022_0012', 12, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'science-physics-mechanics-motion'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Other well-known biodiversity parks like Yamuna Biodiversity Park might be chosen due to their similar prominence in urban conservation efforts.", "trap_reason_ta": "யமுனா பல்லுயிர்ப்பு பூங்கா போன்ற மற்ற நன்கு அறியப்பட்ட பல்லுயிர்ப்பு பூங்காக்கள், நகர்ப்புற பாதுகாப்பு முயற்சிகளில் அவற்றின் ஒத்த முக்கியத்துவம் காரணமாக தேர்ந்தெடுக்கப்படலாம்.", "shortcut_tip_en": "Focus on the specific tag ''1st OECM site'' and link it to Aravalli for its pioneering ecological restoration.", "shortcut_tip_ta": "''முதல் OECM தளம்'' என்ற குறிப்பிட்ட குறியீட்டில் கவனம் செலுத்தி, அதன் முன்னோடி சுற்றுச்சூழல் மீட்டெடுப்பிற்காக ஆரவல்லியுடன் அதை இணைக்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f55acfed-1b5a-5c08-ae5c-c6b19f174095', '4ea12091-7b88-54b3-8925-0c3b4461a286', 'en', 'Which Biodiversity park in India was announced as the 1st "Other Effective Area – based Conservation Measures" (OECMs) site?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('032a8d12-3a59-5d82-af31-74e6a83c60f2', '4ea12091-7b88-54b3-8925-0c3b4461a286', 'ta', 'இந்தியாவில் உள்ள எந்த பல்லுயிர்ப்பு பூங்கா, முதலாவது பயனுள்ள பகுதி சார்ந்த பாதுகாப்பு தளமாக (OECMs) அறிவிக்கப்பட்டுள்ளது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('852bdd52-caca-598a-adc1-6c5e06514b87', '4ea12091-7b88-54b3-8925-0c3b4461a286', 'A', 'Tilpath Valley Biodiversity Park', 'தில்பத் பள்ளத்தாக்கு பல்லுயிர்ப்பு பூங்கா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7ec550f0-8aa3-5e83-ad7b-1930d1a377e7', '4ea12091-7b88-54b3-8925-0c3b4461a286', 'B', 'Aravalli Biodiversity Park', 'ஆரவல்லி பல்லுயிர்ப்பு பூங்கா', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('17b3851e-33a2-5d1f-82a1-9fa079cf1ab5', '4ea12091-7b88-54b3-8925-0c3b4461a286', 'C', 'Yamuna Biodiversity Park', 'யமுனா பல்லுயிர்ப்பு பூங்கா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8f0871e7-4d9f-55d0-8544-ca8aa46c5577', '4ea12091-7b88-54b3-8925-0c3b4461a286', 'D', 'Adayar Ecopark', 'அடையாறு சுற்றச்சூழல் பூங்கா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('23b034ea-a825-51b5-aa8e-6d29e42afbf0', '4ea12091-7b88-54b3-8925-0c3b4461a286', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c3a7ebb8-ffbf-567e-893c-e955ce7e4ba2', '4ea12091-7b88-54b3-8925-0c3b4461a286', 'B', 'The Aravalli Biodiversity Park in Gurugram was declared India''s first OECM site by the IUCN, recognizing its biodiversity value outside protected areas.', 'குருகிராமில் உள்ள ஆரவல்லி பல்லுயிர்ப்பு பூங்கா, பாதுகாக்கப்பட்ட பகுதிகளுக்கு வெளியே அதன் பல்லுயிர்த்தன்மை மதிப்பை அங்கீகரித்து, IUCN ஆல் இந்தியாவின் முதல் OECM தளமாக அறிவிக்கப்பட்டது.', 'Standard 10 General Science, Physics & Scientific Laws, Topic: Mechanics, Laws of Motion & Gravitation', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4ea12091-7b88-54b3-8925-0c3b4461a286', id, true, 1.0
FROM topics WHERE title_en = 'Mechanics, Laws of Motion & Gravitation' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('6cdeaa7f-bcad-5c67-82f7-b4553f884230', 'TNPSC_G1_2022_0013', 13, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Many aspirants mistakenly believe \"Kisan Vigyan Kendra\" is an acceptable alternative to \"Krishi Vigyan Kendra\" for KVK, leading them to select option D, which includes (i).", "trap_reason_ta": "பல தேர்வர்கள் \"கிசான் விக்யான் கேந்திரா\" என்பது KVK-க்கு \"கிருஷி விக்யான் கேந்திரா\" என்பதன் மாற்றுப் பெயர் என்று தவறாக நம்பி, (i) உட்பட விருப்பம் D-ஐ தேர்வு செய்வார்கள்.", "shortcut_tip_en": "Pay close attention to precise official acronym full forms; minor word changes can alter correctness.", "shortcut_tip_ta": "துல்லியமான அதிகாரப்பூர்வ சுருக்கங்களின் முழு வடிவங்களுக்கு கவனம் செலுத்துங்கள்; சிறிய வார்த்தை மாற்றங்கள் சரியான தன்மையை மாற்றலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('655e4bd6-8af5-5f8f-958e-de4eb6ba8309', '6cdeaa7f-bcad-5c67-82f7-b4553f884230', 'en', 'Which of the following are correctly paired :
(i) KVK - Kisan Vigyan Kendra
(ii) SMAE - Sub Mission on Agriculture Extension
(iii) NSDA - National Skill Development Agency
(iv) ATMA - Agricultural Technology Management Agency')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dbde571a-2508-5810-91dc-dca4c68463ef', '6cdeaa7f-bcad-5c67-82f7-b4553f884230', 'ta', 'பின்வருவனவற்றில் எது சரியாக இணைக்கப்பட்டுள்ளது?
(i) KVK - கிசான் விஞ்ஞான கேந்திரா
(ii) SMAE - வேளாண் விரிவாக்கத் துணை நடவடிக்கை
(iii) NSDA - தேசிய திறன் மேம்பாட்டு முகமை
(iv) ATMA - விவசாய தொழில்நுட்ப மேலாண்மை முகமை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('118b0a16-1acb-5e38-857d-2f37a03bacc6', '6cdeaa7f-bcad-5c67-82f7-b4553f884230', 'A', '(i), (ii) and (iii)', '(i), (ii) மற்றும் (iii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0e45b775-e97b-5ac9-a1b2-0efb568a02f1', '6cdeaa7f-bcad-5c67-82f7-b4553f884230', 'B', '(ii), (iii) and (iv)', '(ii), (iii) மற்றும் (iv)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e827acdc-9a1d-5277-a28e-9f11d9069fd7', '6cdeaa7f-bcad-5c67-82f7-b4553f884230', 'C', '(i), (iii) and (iv)', '(i), (iii) மற்றும் (iv)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7051de91-80c6-5e67-8dad-d069d7adc621', '6cdeaa7f-bcad-5c67-82f7-b4553f884230', 'D', '(i), (ii), (iii) and (iv)', '(i), (ii), (iii) மற்றும் (iv)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aa40397c-cc11-5db6-83dd-5881f68cde46', '6cdeaa7f-bcad-5c67-82f7-b4553f884230', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('8e89dfa0-367d-5598-8e92-52f8228feece', '6cdeaa7f-bcad-5c67-82f7-b4553f884230', 'ALL', 'KVK stands for Krishi Vigyan Kendra (Agricultural Science Center), not Kisan Vigyan Kendra, making (i) incorrectly paired. SMAE (Sub Mission on Agriculture Extension), NSDA (National Skill Development Agency), and ATMA (Agricultural Technology Management Agency) are all correctly paired.', 'KVK என்பதன் முழு வடிவம் கிருஷி விக்யான் கேந்திரா (வேளாண் அறிவியல் மையம்) ஆகும், கிசான் விக்யான் கேந்திரா அல்ல, எனவே (i) தவறாக இணைக்கப்பட்டுள்ளது. SMAE (வேளாண் விரிவாக்க துணை இயக்கம்), NSDA (தேசிய திறன் மேம்பாட்டு முகமை) மற்றும் ATMA (வேளாண் தொழில்நுட்ப மேலாண்மை முகமை) ஆகியவை சரியாக இணைக்கப்பட்டுள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '6cdeaa7f-bcad-5c67-82f7-b4553f884230', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('775012f5-108a-5b61-918a-ea7f39a502a6', 'TNPSC_G1_2022_0014', 14, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse the exact number with other nearby figures or an outdated count, as the number of Ramsar sites has increased over time.", "trap_reason_ta": "ராம்சார் தளங்களின் எண்ணிக்கை காலப்போக்கில் அதிகரித்துள்ளதால், மாணவர்கள் சரியான எண்ணிக்கையை மற்ற அருகிலுள்ள எண்களுடன் அல்லது காலாவதியான எண்ணிக்கையுடன் குழப்பலாம்.", "shortcut_tip_en": "Link the number of Ramsar sites (75) to the 75th Independence Day for easy recall around that date.", "shortcut_tip_ta": "ராம்சார் தளங்களின் எண்ணிக்கையை (75) 75வது சுதந்திர தினத்துடன் இணைத்து எளிதாக நினைவில் கொள்ளலாம்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e3e4b1fe-2dbf-5afe-9d1d-2632742f6faa', '775012f5-108a-5b61-918a-ea7f39a502a6', 'en', 'How many number of Ramsar sites are identified in India till 15th August 2022?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('709c3945-a365-53c1-83e7-07edf52a8e31', '775012f5-108a-5b61-918a-ea7f39a502a6', 'ta', 'இந்தியாவில் எத்தனை ராம்சார் இடங்கள் 15 ஆகஸ்டு 2022 வரை கண்டறியப்பட்டுள்ளன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e67d00d0-1b6e-57c5-aed0-0cf326fd5643', '775012f5-108a-5b61-918a-ea7f39a502a6', 'A', '82', '82', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d53efce1-ba1d-56e3-a844-70f2a9a44dc7', '775012f5-108a-5b61-918a-ea7f39a502a6', 'B', '78', '78', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('14b3e003-aa09-5033-84f1-f18e9eeab03f', '775012f5-108a-5b61-918a-ea7f39a502a6', 'C', '75', '75', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('05ef7e78-2924-504f-8c1a-9afba7d57e58', '775012f5-108a-5b61-918a-ea7f39a502a6', 'D', '70', '70', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7ae4af12-7208-5587-ab42-784c1474bd9b', '775012f5-108a-5b61-918a-ea7f39a502a6', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('318b648d-072a-5458-9d04-15806f882493', '775012f5-108a-5b61-918a-ea7f39a502a6', 'C', 'India celebrated its 75th year of independence by designating 75 Ramsar sites, bringing the total number to 75 as of 15th August 2022.', 'இந்தியா தனது 75வது சுதந்திர தினத்தை முன்னிட்டு 75 ராம்சார் தளங்களை அறிவித்தது, இதனால் 15 ஆகஸ்ட் 2022 நிலவரப்படி மொத்த எண்ணிக்கை 75 ஆக உயர்ந்தது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '775012f5-108a-5b61-918a-ea7f39a502a6', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('4b05aee5-cf1c-5d9d-8965-3849ee2a427e', 'TNPSC_G1_2022_0015', 15, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse GatiShakti with broader development goals like education or empowerment, instead of its specific focus on infrastructure and connectivity.", "trap_reason_ta": "மாணவர்கள் கதிசக்தியை கல்வி அல்லது அதிகாரம் போன்ற பரந்த வளர்ச்சி இலக்குகளுடன் குழப்பலாம், உள்கட்டமைப்பு மற்றும் இணைப்பு குறித்த அதன் குறிப்பிட்ட கவனத்திற்கு பதிலாக.", "shortcut_tip_en": "Remember ''Gati'' implies speed/movement, and ''Shakti'' implies power/strength, directly linking to infrastructure, logistics, and connectivity.", "shortcut_tip_ta": "''கதி'' என்பது வேகம்/இயக்கம் என்பதையும், ''சக்தி'' என்பது ஆற்றல்/வலிமை என்பதையும் குறிக்கிறது என்பதை நினைவில் கொள்க, இது உள்கட்டமைப்பு, தளவாடங்கள் மற்றும் இணைப்புடன் நேரடியாக தொடர்புடையது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('119d8c13-82a3-5cfe-9ae4-972f935f3649', '4b05aee5-cf1c-5d9d-8965-3849ee2a427e', 'en', 'PM Gatishakti is a transformative approach for economic growth and Sustainable Development which focuses on')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cf9e73db-099e-5bb4-bd18-b40b86374808', '4b05aee5-cf1c-5d9d-8965-3849ee2a427e', 'ta', 'PM கதிசக்தி என்பது பொருளாதார வளர்ச்சி மற்றும் நிலையான வளர்ச்சிக்கான மாற்று அணுகு முறையாகும். இது _______ இல் கவனம் செலுத்துகிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a1a608bc-5fd6-54c3-9bb4-8fff91a57805', '4b05aee5-cf1c-5d9d-8965-3849ee2a427e', 'A', 'Educational Development', 'கல்வி வளர்ச்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('56002b9b-0472-5919-bc39-a2d5410f5ca4', '4b05aee5-cf1c-5d9d-8965-3849ee2a427e', 'B', 'Multimodal Connectivity', 'பன்முக இணைப்பு', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('61e86071-b7ba-5c4d-bc7d-1478f9c9d086', '4b05aee5-cf1c-5d9d-8965-3849ee2a427e', 'C', 'Empowerment of SHGs', 'SHGs-ன் அதிகாரம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ea91f138-d91c-5b38-8643-0918cc2e3225', '4b05aee5-cf1c-5d9d-8965-3849ee2a427e', 'D', 'Environmental Development', 'சுற்றுப்புற சூழ்நிலை வளர்ச்சி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('486dd6fe-d263-5987-bcc5-d3f6950e4880', '4b05aee5-cf1c-5d9d-8965-3849ee2a427e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('61cca83c-d916-5275-9366-a3cf20077dfd', '4b05aee5-cf1c-5d9d-8965-3849ee2a427e', 'B', 'PM GatiShakti is a national master plan for multimodal connectivity infrastructure. Its primary focus is on improving logistics efficiency and reducing costs across various sectors.', 'PM கதிசக்தி என்பது பன்முக இணைப்பு உள்கட்டமைப்புக்கான தேசிய மாஸ்டர் திட்டமாகும். தளவாட செயல்திறனை மேம்படுத்துவதையும் பல்வேறு துறைகளில் செலவுகளைக் குறைப்பதையும் இது முதன்மையாகக் கொண்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '4b05aee5-cf1c-5d9d-8965-3849ee2a427e', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a5db0483-2896-5469-8726-a62ec32046f9', 'TNPSC_G1_2022_0016', 16, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might incorrectly assume financial incentives like fixed deposits are part of all girl child welfare schemes, thus misidentifying the ''not'' objective.", "trap_reason_ta": "நிரந்தர வைப்புத்தொகைகள் போன்ற நிதிச் சலுகைகள் அனைத்து பெண் குழந்தைகள் நலத் திட்டங்களின் ஒரு பகுதி என்று மாணவர்கள் தவறாக கருதலாம், இதன் மூலம் ''அல்லாத'' நோக்கத்தை தவறாக அடையாளம் காணலாம்.", "shortcut_tip_en": "Distinguish between the core social empowerment objectives of Beti Bachao Beti Padhao and distinct financial schemes like Sukanya Samriddhi Yojana.", "shortcut_tip_ta": "பேட்டி பச்சாவோ பேட்டி பத்தாவோ திட்டத்தின் முக்கிய சமூக வலுவூட்டல் நோக்கங்களுக்கும், சுகன்யா சம்ரித்தி யோஜனா போன்ற தனிப்பட்ட நிதித் திட்டங்களுக்கும் இடையே வேறுபடுத்திப் பார்க்கவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8d503696-5d09-577f-8913-bf72a79cd729', 'a5db0483-2896-5469-8726-a62ec32046f9', 'en', 'Which one of the following is NOT an objective of the Union Government''s ''Beti Bachao Beti Padhao'' scheme?
(i) Prevention of gender biased sex selective elimination
(ii) Ensuring survival and protection of the Girl child
(iii) Ensuring education and participation of the Girl child
(iv) Creating a fixed deposit in the name of the Girl child concerned')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('cbb5fb56-e221-589f-b051-0775674b7127', 'a5db0483-2896-5469-8726-a62ec32046f9', 'ta', 'கீழ்க்கண்டவற்றுள் எது ‘பேட்டி பச்சாவோ, பேட்டி பத்தாவோ’ எனும் ஒன்றிய அரசின் திட்டத்தின் நோக்கம் கிடையாது?
(i) பாலின அடிப்படையிலான தேர்வு நீக்கத்தினைத் தடை செய்தல்
(ii) பெண் குழந்தைகளின் வாழ்வு மற்றும் பாதுகாப்பினை உறுதி செய்தல்
(iii) பெண் குழந்தைகளின் கல்வி மற்றும் பங்கேற்பினை உறுதி செய்தல்
(iv) சம்பந்தப்பட்ட பெண் குழந்தையின் பெயரில் நிரந்தர வைப்புத் தொகையை ஏற்படுத்துதல்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4d98e85e-9e14-5ab9-99c1-79a875ea2184', 'a5db0483-2896-5469-8726-a62ec32046f9', 'A', '(i) only', '(i) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('4a9fc247-d732-5942-b7ae-f6a5e5b18265', 'a5db0483-2896-5469-8726-a62ec32046f9', 'B', '(i) and (ii)', '(i) மற்றும் (ii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('88b51d84-59ee-57bf-8e00-722bc06f99b9', 'a5db0483-2896-5469-8726-a62ec32046f9', 'C', '(iii) only', '(iii) மட்டும்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('65e287fb-769e-5ac2-a3ae-1dd765e20603', 'a5db0483-2896-5469-8726-a62ec32046f9', 'D', '(iv) only', '(iv) மட்டும்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('679ba46d-3cc1-5eef-90b7-4a68dbacc0a2', 'a5db0483-2896-5469-8726-a62ec32046f9', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a6c49c23-8a1e-578c-9029-22a7b695a7df', 'a5db0483-2896-5469-8726-a62ec32046f9', 'D', 'The Beti Bachao Beti Padhao scheme focuses on preventing sex-selective elimination, ensuring survival and protection, and promoting education and participation of the girl child. Creating a fixed deposit is not a direct objective of this specific scheme, though other schemes like Sukanya Samriddhi Yojana exist for financial incentives.', 'பேட்டி பச்சாவோ பேட்டி பத்தாவோ திட்டம் பாலின அடிப்படையிலான தேர்வு நீக்கத்தைத் தடுத்தல், பெண் குழந்தைகளின் உயிர் பிழைத்தல் மற்றும் பாதுகாப்பை உறுதி செய்தல், கல்வி மற்றும் பங்கேற்பை ஊக்குவிப்பதில் கவனம் செலுத்துகிறது. நிரந்தர வைப்புத்தொகையை உருவாக்குவது இந்த திட்டத்தின் நேரடி நோக்கம் அல்ல, இருப்பினும் சுகன்யா சம்ரித்தி யோஜனா போன்ற பிற நிதி ஊக்கத் திட்டங்கள் உள்ளன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a5db0483-2896-5469-8726-a62ec32046f9', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('40bcfcaa-bd91-5b91-82cd-e2fb440f9d0e', 'TNPSC_G1_2022_0017', 17, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse the relative ranks of constitutional post holders and civil/military service chiefs, or misinterpret the specific ordering when multiple positions share the same rank.", "trap_reason_ta": "மாணவர்கள் அரசியலமைப்பு சார்ந்த பதவிகளுக்கும் சிவில்/இராணுவத் தலைமைப் பதவிகளுக்கும் இடையிலான வரிசையை குழப்பலாம், அல்லது ஒரே தரத்தில் பல பதவிகள் இருக்கும்போது குறிப்பிட்ட வரிசையை தவறாகப் புரிந்து கொள்ளலாம்.", "shortcut_tip_en": "Memorize the key positions in the Indian Warrant of Precedence, focusing on constitutional posts, cabinet ranks, and top bureaucratic/military officials.", "shortcut_tip_ta": "இந்தியப் பதவிகளின் வரிசையில் உள்ள முக்கியப் பதவிகள், அரசியலமைப்புப் பதவிகள், அமைச்சரவைத் தரம் மற்றும் உயர் மட்ட அரசு/இராணுவ அதிகாரிகள் ஆகியவற்றை மனப்பாடம் செய்யுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b3970ba7-9dae-5214-871a-b320b418b4e9', '40bcfcaa-bd91-5b91-82cd-e2fb440f9d0e', 'en', 'Read the list given below carefully of dignitaries and find out among them the correct hierarchical order with respect to their rank and precedence')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1f97a59a-5056-5910-a692-ca7767e6312f', '40bcfcaa-bd91-5b91-82cd-e2fb440f9d0e', 'ta', 'கீழே கொடுக்கப்பட்டுள்ள உயர் பதவி அலுவலர்களின் பட்டியலைக் கவனித்து அவர்கள் பதவியின் அடிப்படையிலான முன்உரிமைப் படிப்பிலைப் பட்டியலைக் கண்டறிக.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bec2ae7e-b431-5c00-8ce7-91144ad3f25d', '40bcfcaa-bd91-5b91-82cd-e2fb440f9d0e', 'A', '(iv), (iii), (i) and (ii)', '(iv), (iii), (i) மற்றும் (ii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5ffb09a8-389f-51fb-9356-14bb1f3b932c', '40bcfcaa-bd91-5b91-82cd-e2fb440f9d0e', 'B', '(iv), (iii), (ii) and (i)', '(iv), (iii), (ii) மற்றும் (i)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ed742d71-0cf4-57e5-b694-e5d6463db2a0', '40bcfcaa-bd91-5b91-82cd-e2fb440f9d0e', 'C', '(i), (iv), (ii) and (iii)', '(i), (iv), (ii) மற்றும் (iii)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('527e9e90-2683-577b-87f5-15144a98dbb6', '40bcfcaa-bd91-5b91-82cd-e2fb440f9d0e', 'D', '(i), (iii), (iv) and (ii)', '(i), (iii), (iv) மற்றும் (ii)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1516be30-ecac-54df-b21c-8e1786b715a3', '40bcfcaa-bd91-5b91-82cd-e2fb440f9d0e', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('9b334fe5-60ea-5948-8882-fe5b1db087e0', '40bcfcaa-bd91-5b91-82cd-e2fb440f9d0e', 'C', 'The correct hierarchical order based on the Indian Warrant of Precedence is: (i) Chief Election Commissioner (Rank 9), (iv) Deputy Speaker Lok Sabha (Rank 9), (ii) Cabinet Secretary (Rank 11), and (iii) Chief of Army Staff (Rank 12). Although CEC and Deputy Speaker share Rank 9, CEC is often given slight priority in linear listings due to the constitutional nature of the office.', 'இந்திய பதவிகளின் வரிசைப்படி சரியான படிநிலையானது: (i) தலைமை தேர்தல் ஆணையர் (தரம் 9), (iv) மக்களவை துணைத் தலைவர் (தரம் 9), (ii) மத்திய அமைச்சரவை செயலாளர் (தரம் 11), மற்றும் (iii) தலைமை இராணுவ அதிகாரி (தரம் 12). தலைமை தேர்தல் ஆணையர் மற்றும் மக்களவை துணைத் தலைவர் இருவரும் தரம் 9 இல் இருந்தாலும், தலைமை தேர்தல் ஆணையர் அரசியலமைப்பு சார்ந்த பதவியின் காரணமாக சற்று முன்னுரிமை பெறலாம்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '40bcfcaa-bd91-5b91-82cd-e2fb440f9d0e', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('a7830268-5200-5e85-b51d-7e97d34fe697', 'TNPSC_G1_2022_0018', 18, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "C", "trap_reason_en": "Other options represent organizations related to energy or renewable energy (like IRENA), but ISA is specifically focused on \"solar-resource rich countries\" and is a prominent Indian-led initiative.", "trap_reason_ta": "மற்ற விருப்பத்தேர்வுகள் ஆற்றல் அல்லது புதுப்பிக்கத்தக்க ஆற்றல் தொடர்பான அமைப்புகளைக் குறிக்கின்றன (IRENA போன்றவை), ஆனால் ISA குறிப்பாக \"சூரிய வளம் நிறைந்த நாடுகள்\" மற்றும் ஒரு முக்கிய இந்திய தலைமையிலான முன்முயற்சியாகும்.", "shortcut_tip_en": "Pay attention to keywords like \"solar-resource rich countries\" and \"coalition\" to identify the specific organization.", "shortcut_tip_ta": "\"சூரிய வளம் நிறைந்த நாடுகள்\" மற்றும் \"கூட்டமைப்பு\" போன்ற முக்கிய சொற்களில் கவனம் செலுத்துவதன் மூலம் குறிப்பிட்ட அமைப்பை அடையாளம் காணவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fccbda93-f373-59f9-8b84-2c72ad5c9fcd', 'a7830268-5200-5e85-b51d-7e97d34fe697', 'en', 'Which is the international coalition of solar-resource rich countries that are collectively addressing common challenges on solar-energy applications?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ec8aedc0-4db2-5960-80e9-242201e8758e', 'a7830268-5200-5e85-b51d-7e97d34fe697', 'ta', 'சூரிய ஆற்றல் பயன்பாடுகளில் பொதுவாக உள்ள சவால்களைத் தீர்ப்பது குறித்து கூட்டாக விவாதிக்க உருவான – சூரிய வளம் மிகுந்த நாடுகளின் கூட்டமைப்பு எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c069f330-4c09-541e-ac51-02a9815ed8c5', 'a7830268-5200-5e85-b51d-7e97d34fe697', 'A', 'International Solar Energy Society (ISES)', 'சர்வதேச சூரிய ஆற்றல் சமூகம் (ISES)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d54c9ac2-f1f2-5d4b-a2fe-492a8fa0ea88', 'a7830268-5200-5e85-b51d-7e97d34fe697', 'B', 'International Solar Alliance (ISA)', 'சர்வதேச சூரிய சக்தி கூட்டணி (ISA)', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ee635f3c-21fb-52e1-b34f-a82b54924dc1', 'a7830268-5200-5e85-b51d-7e97d34fe697', 'C', 'International Renewable Energy Agency (IRENA)', 'சர்வதேச புதுப்பிக்கத்தக்க ஆற்றல் முகமை (IRENA)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('851eb94f-c486-5b83-abad-8cd707a06a6d', 'a7830268-5200-5e85-b51d-7e97d34fe697', 'D', 'International Energy Agency (IEA)', 'சர்வதேச ஆற்றல் முகமை (IEA)', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('63343d04-2f33-59b0-9552-14b9f125dbf0', 'a7830268-5200-5e85-b51d-7e97d34fe697', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('55281bff-8e01-56b3-9fb0-85ca6c8104e1', 'a7830268-5200-5e85-b51d-7e97d34fe697', 'B', 'The International Solar Alliance (ISA) is a treaty-based intergovernmental organization that aims to mobilize investments and promote solar energy deployment in over 120 member countries, primarily those rich in solar resources. It was launched by India and France in 2015 to collectively address challenges in solar energy applications.', 'சர்வதேச சூரிய சக்தி கூட்டணி (ISA) என்பது ஒப்பந்த அடிப்படையிலான ஒரு அரசுகளுக்கிடையேயான அமைப்பாகும், இது சூரிய வளம் மிகுந்த 120க்கும் மேற்பட்ட உறுப்பு நாடுகளில் சூரிய ஆற்றல் பயன்பாட்டை ஊக்குவிப்பதையும் முதலீடுகளைத் திரட்டுவதையும் நோக்கமாகக் கொண்டுள்ளது. இது 2015 ஆம் ஆண்டு இந்தியாவாலும் பிரான்சாலும் தொடங்கப்பட்டது, சூரிய ஆற்றல் பயன்பாடுகளில் உள்ள சவால்களைக் கூட்டாகச் சமாளிக்கிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'a7830268-5200-5e85-b51d-7e97d34fe697', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('968f45d2-2d21-51f3-bd3a-e8f00752b4c3', 'TNPSC_G1_2022_0019', 19, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Candidates might confuse the exact order of Sakshi Malik and Lovlina Borgohain''s Olympic years or their respective medal wins.", "trap_reason_ta": "சாக்ஷி மாலிக் மற்றும் லவ்லினா போர்கோகைன் ஆகியோரின் ஒலிம்பிக் ஆண்டுகள் அல்லது அவர்களின் பதக்க வெற்றி வரிசையை போட்டியாளர்கள் குழப்பலாம்.", "shortcut_tip_en": "Recall the earliest and latest medal winners first: Karnam Malleswari (2000) was first, Lovlina Borgohain (2020/21) was last.", "shortcut_tip_ta": "ஆரம்ப மற்றும் சமீபத்திய பதக்க வெற்றியாளர்களை முதலில் நினைவில் கொள்ளுங்கள்: கர்ணம் மல்லேஸ்வரி (2000) முதல், லவ்லினா போர்கோகைன் (2020/21) கடைசி.", "correct_option_value": "C"}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2f0d22b6-4d98-5532-8619-e42b09179fcc', '968f45d2-2d21-51f3-bd3a-e8f00752b4c3', 'en', 'Arrange the following Indian Women Olympic Medal Winners in Chronological order
1. Saina Nehwal
2. Lovlina Borgohain
3. Sakshi Malik
4. Karnam Malleswari')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3b109dbf-d324-5b33-a762-bcbf87f3a273', '968f45d2-2d21-51f3-bd3a-e8f00752b4c3', 'ta', 'ஒலிம்பிக் போட்டியில் பதக்கம் வென்ற பின்வரும் இந்திய மகளிரை காலவரிசைப்படி முறைப்படுத்தவும்
1. சயனா நெவால்
2. லவ்லினா போர்கோகைன்
3. சாக்ஷி மாலிக்
4. கர்ணம் மல்லேஸ்வரி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d3cf8c8e-a2a2-5890-97ae-5723cf24e721', '968f45d2-2d21-51f3-bd3a-e8f00752b4c3', 'A', '2, 4, 1, 3', '2, 4, 1, 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('09f9acf4-458a-551c-9e17-d9435fa458d6', '968f45d2-2d21-51f3-bd3a-e8f00752b4c3', 'B', '1, 4, 2, 3', '1, 4, 2, 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('62aaa2ba-c547-590d-a0b3-37dfe87fbf2a', '968f45d2-2d21-51f3-bd3a-e8f00752b4c3', 'C', '4, 1, 3, 2', '4, 1, 3, 2', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('38775054-04d5-5958-ac15-d2ac845819ab', '968f45d2-2d21-51f3-bd3a-e8f00752b4c3', 'D', '4, 1, 2, 3', '4, 1, 2, 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8b862b78-2de7-5807-926d-8ac48f4c8517', '968f45d2-2d21-51f3-bd3a-e8f00752b4c3', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('f4421386-dddb-58a0-81b0-965a0ed9bc5b', '968f45d2-2d21-51f3-bd3a-e8f00752b4c3', 'C', 'Karnam Malleswari (Sydney 2000), Saina Nehwal (London 2012), Sakshi Malik (Rio 2016), and Lovlina Borgohain (Tokyo 2020/21) won Olympic medals in this chronological order.
Therefore, the correct arrangement is 4, 1, 3, 2.', 'கர்ணம் மல்லேஸ்வரி (சிட்னி 2000), சயனா நெவால் (லண்டன் 2012), சாக்ஷி மாலிக் (ரியோ 2016), மற்றும் லவ்லினா போர்கோகைன் (டோக்கியோ 2020/21) ஆகியோர் இந்த காலவரிசைப்படி ஒலிம்பிக் பதக்கங்களை வென்றனர்.
எனவே, சரியான வரிசை 4, 1, 3, 2.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '968f45d2-2d21-51f3-bd3a-e8f00752b4c3', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('1ff56e94-c49e-5087-ba61-359ad68aa96d', 'TNPSC_G1_2022_0020', 20, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "D", "trap_reason_en": "Without specific knowledge of the Palmer Index, candidates might guess other common natural disasters or even the opposite, like floods.", "trap_reason_ta": "பால்மர் குறியீடு பற்றிய குறிப்பிட்ட அறிவு இல்லாமல், போட்டியாளர்கள் மற்ற பொதுவான இயற்கை சீற்றங்கள் அல்லது வெள்ளம் போன்ற அதன் எதிர் விளைவுகளை யூகிக்கலாம்.", "shortcut_tip_en": "Direct knowledge of the ''Palmer Drought Severity Index'' (PDSI) immediately links Palmer with drought.", "shortcut_tip_ta": "''பால்மர் வறட்சி தீவிர குறியீடு'' (PDSI) பற்றிய நேரடி அறிவு, பால்மர் என்பதை வறட்சியுடன் உடனடியாக இணைக்கிறது.", "correct_option_value": "C"}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e800379b-98d8-5409-ad5c-39e3ae10efae', '1ff56e94-c49e-5087-ba61-359ad68aa96d', 'en', 'Palmer index is associated with which of the following natural disaster?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9e9199de-822b-511f-8c8c-439c8a1e3a15', '1ff56e94-c49e-5087-ba61-359ad68aa96d', 'ta', 'பால்மர் குறியீடு கீழ்க்காணும் ஒரு இயற்கை சீற்றத்தோடு தொடர்புடையது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('55a3efdf-a675-55b8-9f3f-2dc82888d22a', '1ff56e94-c49e-5087-ba61-359ad68aa96d', 'A', 'Earth quake', 'நிலநடுக்கம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6b435a64-663b-57da-a703-85c313d2541e', '1ff56e94-c49e-5087-ba61-359ad68aa96d', 'B', 'Volcano', 'எரிமலை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('cbdef849-28ac-548c-b286-33fde1047f1a', '1ff56e94-c49e-5087-ba61-359ad68aa96d', 'C', 'Drought', 'வறட்சி', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('dc6917ae-a49a-51b1-b2f3-75917aef0b72', '1ff56e94-c49e-5087-ba61-359ad68aa96d', 'D', 'Flood', 'வெள்ளம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0370f37c-daa8-51a8-b6f7-a60b885cfd39', '1ff56e94-c49e-5087-ba61-359ad68aa96d', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('70e25a30-ab66-5dd7-9c2b-b89e155f49b6', '1ff56e94-c49e-5087-ba61-359ad68aa96d', 'C', 'The Palmer Drought Severity Index (PDSI) is a measure used to assess the severity of long-term drought conditions.
It is widely used to monitor drought over various time scales.', 'பால்மர் வறட்சி தீவிர குறியீடு (PDSI) என்பது நீண்ட கால வறட்சி நிலைகளின் தீவிரத்தை மதிப்பிடுவதற்குப் பயன்படுத்தப்படும் ஒரு அளவீடு ஆகும்.
இது பல்வேறு நேர அளவுகளில் வறட்சியைக் கண்காணிக்க பரவலாகப் பயன்படுத்தப்படுகிறது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '1ff56e94-c49e-5087-ba61-359ad68aa96d', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7368bc0b-3ba6-5517-840b-8a6f448886fa', 'TNPSC_G1_2022_0021', 21, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse the purpose of YUVIKA (school students) with the virtual museum (SPARK) or misassociate ITTP with space science.", "trap_reason_ta": "மாணவர்கள் YUVIKA (பள்ளி மாணவர்களுக்கு) திட்டத்தை மெய்நிகர் அருங்காட்சியகத்துடன் (SPARK) தவறாகப் பொருத்துவார்கள் அல்லது ITTP-ஐ விண்வெளி அறிவியலுடன் தவறாக இணைக்கலாம்.", "shortcut_tip_en": "Memorize the full forms and primary functions of key ISRO acronyms (URSC, ITTP, SPARK, YUVIKA) to accurately match them.", "shortcut_tip_ta": "முக்கிய ISRO சுருக்கங்களின் (URSC, ITTP, SPARK, YUVIKA) முழு வடிவங்களையும் முதன்மை செயல்பாடுகளையும் மனப்பாடம் செய்வது துல்லியமாக பொருத்த உதவும்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('02296d50-145c-5358-9993-fdbf9f382426', '7368bc0b-3ba6-5517-840b-8a6f448886fa', 'en', 'Match the following and choose the correct option related to ISRO :
(a) URSC
(b) ITTP
(c) SPARK
(d) YUVIKA
1. ISRO''s virtual space Museum
2. ISRO satellite centre
3. Space science for school students
4. Technical training for ISRO staff')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('173681ea-745e-53bf-8a06-a3deee18fd10', '7368bc0b-3ba6-5517-840b-8a6f448886fa', 'ta', 'ISRO தொடர்பான கீழ்காண்பவற்றை பொருத்தி சரியான விடையை தேர்ந்தெடுக்கவும்
(a) URSC
(b) ITTP
(c) SPARK
(d) YUVIKA
1. ISRO வின் விர்ச்சுவல் ஸ்பேஸ் மியூசியம்
2. ISRO துணைக்கோள் நிலையம்
3. பள்ளி மாணவர்களுக்கான விண்வெளி அறிவியல்
4. ISRO வின் பணியாளர்களுக்கான தொழில் நுட்பப் பயிற்சி')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8d41420c-11ae-5bf7-8cc7-64b0d23c8285', '7368bc0b-3ba6-5517-840b-8a6f448886fa', 'A', '(a)-2, (b)-3, (c)-4, (d)-1', '(a)-2, (b)-3, (c)-4, (d)-1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('00407aaf-b525-5b0b-bd6c-e16871bd175a', '7368bc0b-3ba6-5517-840b-8a6f448886fa', 'B', '(a)-3, (b)-1, (c)-4, (d)-2', '(a)-3, (b)-1, (c)-4, (d)-2', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('67589d82-992d-5a5b-ab5e-04758b78bf69', '7368bc0b-3ba6-5517-840b-8a6f448886fa', 'C', '(a)-2, (b)-4, (c)-1, (d)-3', '(a)-2, (b)-4, (c)-1, (d)-3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('386b1abc-6222-5e82-a016-b7819c2a5f39', '7368bc0b-3ba6-5517-840b-8a6f448886fa', 'D', '(a)-4, (b)-3, (c)-2, (d)-1', '(a)-4, (b)-3, (c)-2, (d)-1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9249e278-a69f-5676-96b0-30107b37257d', '7368bc0b-3ba6-5517-840b-8a6f448886fa', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('28c28ce4-efbc-5366-a00f-956e8bf6f8a9', '7368bc0b-3ba6-5517-840b-8a6f448886fa', 'C', 'URSC is U R Rao Satellite Centre, ISRO''s lead centre for satellite technology. ITTP is the ISRO Technical Training Programme for staff. SPARK is ISRO''s virtual space museum, and YUVIKA is a program for school children.', 'URSC என்பது யு ஆர் ராவ் செயற்கைக்கோள் மையம், இது ISRO-வின் செயற்கைக்கோள் தொழில்நுட்பத்திற்கான முன்னணி மையம் ஆகும். ITTP என்பது ISRO ஊழியர்களுக்கான தொழில்நுட்ப பயிற்சி திட்டமாகும். SPARK என்பது ISRO-வின் மெய்நிகர் விண்வெளி அருங்காட்சியகம், மற்றும் YUVIKA என்பது பள்ளி மாணவர்களுக்கான திட்டமாகும்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7368bc0b-3ba6-5517-840b-8a6f448886fa', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('7222b5ab-e04e-5df9-8f91-f214d1a919f0', 'TNPSC_G1_2022_0022', 22, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might pick other major colonial cities (Delhi, Bombay, Calcutta) due to their prominence, overlooking the specific origin point of the survey.", "trap_reason_ta": "மற்ற முக்கிய காலனித்துவ நகரங்களின் (டெல்லி, பம்பாய், கல்கத்தா) முக்கியத்துவம் காரணமாக மாணவர்கள் குழப்பமடையலாம்.", "shortcut_tip_en": "Remember the specific historical detail: the survey started from a baseline near Madras.", "shortcut_tip_ta": "சர்வே மதராஸ் அருகிலுள்ள ஒரு குறிப்பிட்ட புள்ளியில் இருந்து தொடங்கியது என்பதை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3debe718-0752-5811-86b8-0e465397cd32', '7222b5ab-e04e-5df9-8f91-f214d1a919f0', 'en', 'On April 10, 1802, the Great Trigonometrical Survey of India Commenced its work from _________ city.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('3fc23914-22f8-5dba-a6f5-fc0139fe3e86', '7222b5ab-e04e-5df9-8f91-f214d1a919f0', 'ta', 'இந்திய முக்கோணவியல் ஆய்வு நிறுவனம் ஏப்ரல் 10, 1802 – ஆம் ஆண்டு __________ நகரில் தனது ஆய்வினைத் தொடங்கியது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('be016983-06fe-5d9e-afc9-8a405f0c4d18', '7222b5ab-e04e-5df9-8f91-f214d1a919f0', 'A', 'Delhi', 'டில்லி', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('2f81067f-18b7-55cf-ad4c-f0d7598000ed', '7222b5ab-e04e-5df9-8f91-f214d1a919f0', 'B', 'Calcutta', 'கல்கத்தா', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('6b43db7e-c68f-5478-8ed6-a23bd6b5a068', '7222b5ab-e04e-5df9-8f91-f214d1a919f0', 'C', 'Bombay', 'பம்பாய்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('30a83bdd-8eb7-5e53-9462-b5ed7847b2cf', '7222b5ab-e04e-5df9-8f91-f214d1a919f0', 'D', 'Madras', 'மதராஸ்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('9901ec19-9f25-5d30-bc8d-be32f81704ed', '7222b5ab-e04e-5df9-8f91-f214d1a919f0', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('b74a686b-c380-5c37-8c40-d40fcccea95e', '7222b5ab-e04e-5df9-8f91-f214d1a919f0', 'D', 'The Great Trigonometrical Survey of India officially commenced on April 10, 1802, from St. Thomas Mount near Madras (now Chennai). William Lambton initiated this monumental project to accurately map the Indian subcontinent.', 'இந்திய முக்கோணவியல் ஆய்வு ஏப்ரல் 10, 1802 அன்று மதராஸ் (இப்போது சென்னை) அருகிலுள்ள செயின்ட் தாமஸ் மலையிலிருந்து தொடங்கியது. வில்லியம் லேம்ப்டன் இத்திட்டத்தைத் தொடங்கினார்.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '7222b5ab-e04e-5df9-8f91-f214d1a919f0', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('ca89c5a2-6221-5f84-a043-0962bd853bc2', 'TNPSC_G1_2022_0023', 23, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse the 2022 Chemistry Nobel Prize with other recent Nobel Prizes in Chemistry or related fields due to similar scientific advancements.", "trap_reason_ta": "மாணவர்கள் 2022 ஆம் ஆண்டுக்கான வேதியியல் நோபல் பரிசை பிற சமீபத்திய வேதியியல் நோபல் பரிசுகளுடன் குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Associate the specific names of the laureates with their groundbreaking work in click and bioorthogonal chemistry for 2022.", "shortcut_tip_ta": "நோபல் பரிசு பெற்றவர்களின் பெயர்களை அவர்களின் கிளிக் மற்றும் பயோஆர்தோகானல் வேதியியல் பணிகளுடன் இணைத்து நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c0ba1295-c18f-5d8b-a20b-514f38cda573', 'ca89c5a2-6221-5f84-a043-0962bd853bc2', 'en', 'Carolyn Bertozzi, Morten meldal and Barry sharglers won the 2022 Nobel prize in Chemistry for?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d7fb1de1-ceec-5daf-b39a-0a3cdc675e16', 'ca89c5a2-6221-5f84-a043-0962bd853bc2', 'ta', 'கரோலின் பெர்டோசி, மோர்டன் மெல்டால் மற்றும் பேரி ஷார்ப்லெஸ் ஆகியோர் 2022 ஆம் ஆண்டுக்கான வேதியியலில் எதற்காக நோபல் பரிசை வென்றனர்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1c6fd990-f2eb-5c31-a494-c54e34efe665', 'ca89c5a2-6221-5f84-a043-0962bd853bc2', 'A', 'For the development of click chemistry and bioorthogonal chemistry', 'கிளிக் கெமிஸ்ட்ரி மற்றும் பயோஆர்தோகானல் கெமிஸ்ட்ரியின் வளர்ச்சிக்காக', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('acee5bf0-4792-5da8-a972-c29ae75ecb08', 'ca89c5a2-6221-5f84-a043-0962bd853bc2', 'B', 'For discoveries concerning the genomes of extinct hominins and human evolution.', 'அழிந்துபோன ஹோமினின்களின் மரபணுக்கள் மற்றும் மனித பரிணாமம் பற்றிய கண்டுபிடிப்புகளுக்காக', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d250f816-51f9-5a2e-bf6b-38efcdb87b5a', 'ca89c5a2-6221-5f84-a043-0962bd853bc2', 'C', 'For the development of asymmetric organocatalysis', 'சமச்சீரற்ற ஆர்கனோகாடலிசிஸின் வளர்ச்சிக்காக', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a5e84ee9-684b-5a83-9ae5-07a18e3c4c77', 'ca89c5a2-6221-5f84-a043-0962bd853bc2', 'D', 'For the development of a method for genome editing', 'மரபணு எடிட்டிங் முறையின் வளர்ச்சிக்காக', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('579f7fa9-9934-565f-985b-683aabb289f4', 'ca89c5a2-6221-5f84-a043-0962bd853bc2', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('abe2d42c-93ad-5f7a-a348-e84f21838f7d', 'ca89c5a2-6221-5f84-a043-0962bd853bc2', 'A', 'The 2022 Nobel Prize in Chemistry was awarded to Carolyn Bertozzi, Morten Meldal, and K. Barry Sharpless for their pioneering work on click chemistry and bioorthogonal chemistry. These fields have revolutionized molecular assembly and drug discovery.', 'கரோலின் பெர்டோசி, மோர்டன் மெல்டால் மற்றும் கே. பேரி ஷார்ப்லெஸ் ஆகியோர் கிளிக் கெமிஸ்ட்ரி மற்றும் பயோஆர்தோகானல் கெமிஸ்ட்ரி வளர்ச்சியில் முன்னோடி பணிக்காக 2022 ஆம் ஆண்டு வேதியியலுக்கான நோபல் பரிசை வென்றனர்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'ca89c5a2-6221-5f84-a043-0962bd853bc2', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('0acc6ae2-4cdf-53c2-ae64-86293267d7f1', 'TNPSC_G1_2022_0024', 24, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Confusing athletes with similar-sounding names or general sports knowledge leads to incorrect pairings.", "trap_reason_ta": "பொதுவான விளையாட்டு அறிவில் ஏற்படும் குழப்பம் அல்லது விளையாட்டு வீரர்களின் பெயர்களில் ஏற்படும் பிழைகள் தவறான பொருத்தலுக்கு வழிவகுக்கும்.", "shortcut_tip_en": "Identify one or two strong pairings you are sure about and eliminate options. Nikhat Zareen is famously a boxer (d-1), and Mirabai Chanu is famously a weightlifter (c-2), which immediately points to option B.", "shortcut_tip_ta": "ஒன்று அல்லது இரண்டு சரியான இணைகளை உறுதிசெய்து, அதற்கேற்ப விருப்பங்களை நீக்கவும். நிகத் ஷரீன் ஒரு குத்துச்சண்டை வீராங்கனை (d-1), மற்றும் மீராபாய் சானு ஒரு பளு தூக்கும் வீராங்கனை (c-2) என்பது உடனடியாக விருப்பம் B ஐ சுட்டிக்காட்டுகிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('95c4afaa-2005-5278-965b-15020caf7688', '0acc6ae2-4cdf-53c2-ae64-86293267d7f1', 'en', 'Match the winner of medal in common wealth games 2022 with their sport.
Player
(a) Sharath Kamal
(b) Lakshya Sen
(c) Mirabai Chanu
(d) Nikhat Zareen

Sport
1. Boxing
2. Weight lifting
3. Table Tennis
4. Badminton')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9ed99a1d-bfb1-5963-993d-22d3e98e2684', '0acc6ae2-4cdf-53c2-ae64-86293267d7f1', 'ta', 'காமன் வெல்த் 2022 விளையாட்டில் பதக்கம் வென்றவர்களை அவர்களது விளையாட்டின் பொருத்துக:
விளையாட்டு வீரர்
(a) ஷரத் கமல்
(b) லக்‌ஷியா சென்
(c) மீராபாய் சானு
(d) நிகத் ஷரீன்

விளையாட்டு
1. குத்து சண்டை
2. பளு தூக்குதல்
3. மேஜை பந்து
4. பூப்பந்து')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('70ef1b81-feb9-578c-82bc-0bc3253c938c', '0acc6ae2-4cdf-53c2-ae64-86293267d7f1', 'A', '1 2 3 4', '1 2 3 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('de957bc8-8e69-558b-b1ee-c42eb57b3ad8', '0acc6ae2-4cdf-53c2-ae64-86293267d7f1', 'B', '3 4 2 1', '3 4 2 1', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b1dd37c6-66f7-56cb-9262-d76bbf4d3b98', '0acc6ae2-4cdf-53c2-ae64-86293267d7f1', 'C', '4 2 1 3', '4 2 1 3', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a6603da9-8565-5bc9-b026-cd749b09a751', '0acc6ae2-4cdf-53c2-ae64-86293267d7f1', 'D', '2 3 4 1', '2 3 4 1', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('02be2080-15c0-561a-990d-e1fd6dd8e6e9', '0acc6ae2-4cdf-53c2-ae64-86293267d7f1', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('c3d2f665-cae6-56f3-b27d-f376929f32f2', '0acc6ae2-4cdf-53c2-ae64-86293267d7f1', 'B', 'Sharath Kamal is known for Table Tennis (3), Lakshya Sen for Badminton (4), Mirabai Chanu for Weightlifting (2), and Nikhat Zareen for Boxing (1). All these athletes won medals at the Commonwealth Games 2022 in their respective sports.', 'ஷரத் கமல் மேஜை பந்தாட்டத்திலும் (3), லக்‌ஷியா சென் பூப்பந்தாட்டத்திலும் (4), மீராபாய் சானு பளு தூக்குதலிலும் (2), நிகத் ஷரீன் குத்து சண்டையிலும் (1) பிரபலமானவர்கள். இந்த விளையாட்டு வீரர்கள் அனைவரும் 2022 காமன்வெல்த் போட்டிகளில் பதக்கங்களை வென்றனர்.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '0acc6ae2-4cdf-53c2-ae64-86293267d7f1', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('2d248e89-587b-5051-9692-0555fbb0f119', 'TNPSC_G1_2022_0025', 25, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse CPI with economic indicators like per capita income, or assume it''s a general measure of economic well-being.", "trap_reason_ta": "மாணவர்கள் CPI-யை தனிநபர் வருமானத்தைப் போன்ற பொருளாதார குறிகாட்டிகளுடன் குழப்பிக் கொள்ளலாம் அல்லது அது பொருளாதார நலனின் பொதுவான அளவீடு என்று கருதலாம்.", "shortcut_tip_en": "Recall the three main components of HDI: health, education, and standard of living. CPI does not fit these categories.", "shortcut_tip_ta": "HDI-யின் மூன்று முக்கிய கூறுகளை நினைவில் கொள்ளுங்கள்: உடல்நலம், கல்வி மற்றும் வாழ்க்கைத் தரம். CPI இந்தக் வகைகளில் பொருந்தாது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a6fccabe-d933-5164-9fe4-d093735e84b4', '2d248e89-587b-5051-9692-0555fbb0f119', 'en', 'Which one of the following Indicator is not used to calculate Human Development Index (HDI)?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('045ea3eb-ee4e-583e-943f-1894c96f075e', '2d248e89-587b-5051-9692-0555fbb0f119', 'ta', 'Which one of the following Indicator is not used to calculate Human Development Index (HDI)?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('70c1adb8-2a30-5e24-b66a-f92a306c3d6e', '2d248e89-587b-5051-9692-0555fbb0f119', 'A', 'Life Expectancy', 'Life Expectancy', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('16b393ae-a44e-57d2-bab0-e6ca86a46306', '2d248e89-587b-5051-9692-0555fbb0f119', 'B', 'CPI', 'CPI', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('823f2816-3e55-5b6d-910c-5d3c2c09a9d2', '2d248e89-587b-5051-9692-0555fbb0f119', 'C', 'Education Index', 'Education Index', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('639e3bda-e366-5f35-9b23-3c4691a5f2f0', '2d248e89-587b-5051-9692-0555fbb0f119', 'D', 'Per Capita Income', 'Per Capita Income', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('414ec620-cb7b-584e-8b40-16c3c2eef277', '2d248e89-587b-5051-9692-0555fbb0f119', 'E', 'Answer not known', 'Answer not known', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('ab574fc2-9fda-5b08-92db-4e0c64dea35b', '2d248e89-587b-5051-9692-0555fbb0f119', 'B', 'The Human Development Index (HDI) is calculated using Life Expectancy, Education Index, and GNI per capita. CPI (Consumer Price Index) is not a direct component of HDI.', 'மனித மேம்பாட்டுக் குறியீட்டெண் (HDI) ஆயுட்காலம், கல்வி குறியீட்டெண் மற்றும் தனிநபர் வருமானம் ஆகியவற்றைப் பயன்படுத்தி கணக்கிடப்படுகிறது. நுகர்வோர் விலைக் குறியீட்டெண் (CPI) HDI-யின் நேரடிப் பகுதியாக இல்லை.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '2d248e89-587b-5051-9692-0555fbb0f119', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('36f29962-b3d5-5e31-9c70-a11246e0658a', 'TNPSC_G1_2022_0026', 26, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "The term ''Inaiyam'' might be confused with ''blockchain'' due to its technological connotation, leading students to select option A.", "trap_reason_ta": " ''இணையம்'' என்ற சொல் அதன் தொழில்நுட்பத் தொடர்பு காரணமாக ''பிளாக்செயின்'' உடன் குழப்பப்படலாம், இதனால் மாணவர்கள் விருப்பம் A ஐத் தேர்ந்தெடுக்கலாம்.", "shortcut_tip_en": "Focus on the core objective of government service delivery projects. Nambikkai Inaiyam focuses on unified access to existing e-services.", "shortcut_tip_ta": "அரசு சேவை வழங்கல் திட்டங்களின் முக்கிய நோக்கங்களில் கவனம் செலுத்துங்கள். நம்பிக்கை இணையம் தற்போதுள்ள மின்-சேவைகளுக்கான ஒருங்கிணைந்த அணுகலை மையமாகக் கொண்டுள்ளது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f5028386-10f8-5cfe-885d-362d052ea9b7', '36f29962-b3d5-5e31-9c70-a11246e0658a', 'en', '“Nambikkai Inaiyam (NI)” a Tamil Nadu Government project about')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e702a3f4-9f5c-5c0c-92a5-42e84f7c0668', '36f29962-b3d5-5e31-9c70-a11246e0658a', 'ta', '“Nambikkai Inaiyam (NI)” a Tamil Nadu Government project about')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('11ecd050-8f5e-50d5-bb4b-260a57d8270a', '36f29962-b3d5-5e31-9c70-a11246e0658a', 'A', 'Statewide Block chain infrastructure', 'Statewide Block chain infrastructure', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('a96b1cc7-d797-5103-a5d7-103a43d3c5bc', '36f29962-b3d5-5e31-9c70-a11246e0658a', 'B', 'Source of resident data for Tamil Nadu', 'Source of resident data for Tamil Nadu', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('0c2d4aa6-99aa-59b3-943e-13f0db1444c7', '36f29962-b3d5-5e31-9c70-a11246e0658a', 'C', 'Unified access to e-services of different government departments', 'Unified access to e-services of different government departments', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('aa2d6cde-c43f-5ce7-bd21-ec2e546b786a', '36f29962-b3d5-5e31-9c70-a11246e0658a', 'D', 'Providing professional resources and training to decision makers', 'Providing professional resources and training to decision makers', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('5e1e9f35-f4ff-5415-b12f-cce506bbba30', '36f29962-b3d5-5e31-9c70-a11246e0658a', 'E', 'Answer not known', 'Answer not known', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('aa6da026-c7d2-5975-ad90-35c675f5ae1f', '36f29962-b3d5-5e31-9c70-a11246e0658a', 'A', 'Nambikkai Inaiyam (NI) project aims to provide unified access to e-services of various government departments, enabling citizens to access services easily and efficiently through a single platform.', 'நம்பிக்கை இணையம் (NI) திட்டம், பல்வேறு அரசுத் துறைகளின் மின்-சேவைகளை ஒரே தளத்தில் ஒருங்கிணைத்து, குடிமக்கள் சேவைகளை எளிதாகவும் திறமையாகவும் அணுக வழிவகுப்பதை நோக்கமாகக் கொண்டுள்ளது.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '36f29962-b3d5-5e31-9c70-a11246e0658a', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('9476e313-8c42-53b9-8b2f-705e4553b61a', 'TNPSC_G1_2022_0030', 30, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'aptitude-compound-interest'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students may confuse Namaste with other unrelated government schemes or acronyms.", "trap_reason_ta": "மாணவர்கள் நமஸ்தே என்பதை மற்ற தொடர்பில்லாத அரசு திட்டங்கள் அல்லது சுருக்கெழுத்துக்களுடன் குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Recall that Namaste is a greeting and often associated with cultural or social initiatives.", "shortcut_tip_ta": "நமஸ்தே என்பது ஒரு வணக்கம் என்றும், பெரும்பாலும் கலாச்சார அல்லது சமூக முன்முயற்சிகளுடன் தொடர்புடையது என்றும் நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('17f0d5fb-56cd-5e60-bd8e-0d713e14b935', '9476e313-8c42-53b9-8b2f-705e4553b61a', 'en', 'Which among the following is a scheme of Govt. of India for ensuring the safety and dignity of sanitation workers?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('08c3e036-9fee-55eb-8561-9621266077f2', '9476e313-8c42-53b9-8b2f-705e4553b61a', 'ta', 'இந்திய அரசின் பின்வரும் திட்டங்களுள் துப்புரவு தொழிலாளர்களின் பாதுகாப்பு மற்றும் கண்ணியத்தை உறுதி செய்வதற்காக அறிமுகப்படுத்தப்பட்டது எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b2753a3e-5a19-5444-9c8a-21ac0096c47b', '9476e313-8c42-53b9-8b2f-705e4553b61a', 'A', 'Smile', 'ஸ்மைல்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ac8d6227-ac3b-59e4-b379-81578bdb01e2', '9476e313-8c42-53b9-8b2f-705e4553b61a', 'B', 'Namaste', 'நமஸ்தே', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7f7c7db7-25ef-5993-a4a9-efc21bb3c3fd', '9476e313-8c42-53b9-8b2f-705e4553b61a', 'C', 'Amber', 'அம்பர்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('7840b869-803a-5f5c-8788-19557273f9a3', '9476e313-8c42-53b9-8b2f-705e4553b61a', 'D', 'West', 'வெஸ்ட்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('bc49640b-76a7-5a3b-ab9a-5f16798efbc6', '9476e313-8c42-53b9-8b2f-705e4553b61a', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('57c3df3e-41ea-5c51-89af-59ba3d7cc0e3', '9476e313-8c42-53b9-8b2f-705e4553b61a', 'B', 'The Namaste Scheme was launched by the Ministry of Social Justice and Empowerment in India.
It aims to provide financial assistance, health insurance, and skill development to sanitation workers.', 'நமஸ்தே திட்டம் இந்திய அரசின் சமூக நீதி மற்றும் அதிகாரமளித்தல் அமைச்சகத்தால் தொடங்கப்பட்டது.
இது துப்புரவு தொழிலாளர்களுக்கு நிதி உதவி, சுகாதார காப்பீடு மற்றும் திறன் மேம்பாடு ஆகியவற்றை வழங்குவதை நோக்கமாகக் கொண்டுள்ளது.', 'Standard 10 Aptitude, Quantitative Aptitude, Topic: Simple Interest & Compound Interest', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '9476e313-8c42-53b9-8b2f-705e4553b61a', id, true, 1.0
FROM topics WHERE title_en = 'Simple Interest & Compound Interest' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('09492995-0cc3-5b05-acaf-e03fbe5f16fb', 'TNPSC_G1_2022_0031', 31, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Students might confuse the Chola period with other prominent South Indian dynasties like Chera or Pandya.", "trap_reason_ta": "மாணவர்கள் சோழர் காலத்தை சேரர் அல்லது பாண்டியர் போன்ற பிற முக்கிய தென்னிந்திய வம்சங்களுடன் குழப்பிக் கொள்ளலாம்.", "shortcut_tip_en": "Nataraja sculptures are a hallmark of Chola art; remember this strong association.", "shortcut_tip_ta": "நடராஜர் சிற்பங்கள் சோழர் கலையின் தனிச்சிறப்பு; இந்த வலுவான தொடர்பை நினைவில் கொள்ளுங்கள்."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('dd8161ed-4686-51e0-8eea-06bc6c2c61c8', '09492995-0cc3-5b05-acaf-e03fbe5f16fb', 'en', 'During which Period Bronze Icons of Nataraja deity with four hands was casted?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8a5ef6fa-bae9-54e9-839c-c0b035e16158', '09492995-0cc3-5b05-acaf-e03fbe5f16fb', 'ta', 'நடராஜப் பெருமானின் நான்கு கைகள் கொண்ட வெண்கலச் சிலைகள் எந்தக் காலத்தில் வார்ப்பிக்கப்பட்டன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ffddb36b-e50c-5945-a20d-9e748a34acad', '09492995-0cc3-5b05-acaf-e03fbe5f16fb', 'A', 'Chera Period', 'சேரர் காலம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('d4d351c3-664b-51a0-ad16-e49595687c5d', '09492995-0cc3-5b05-acaf-e03fbe5f16fb', 'B', 'Chola Period', 'சோழர் காலம்', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8b7c3e8c-bd93-5cf6-93c0-37aeb0eb3b8b', '09492995-0cc3-5b05-acaf-e03fbe5f16fb', 'C', 'Pandiyas Period', 'பாண்டியர் காலம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('e925111d-d8c4-5649-b955-c9d921d81de4', '09492995-0cc3-5b05-acaf-e03fbe5f16fb', 'D', 'Shunga Period', 'சுங்கர் காலம்', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('b6f255a7-12cd-5c67-a6cb-4a06467cab13', '09492995-0cc3-5b05-acaf-e03fbe5f16fb', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('2b91f0b0-7ca0-5aa9-bfb5-ca2fae23bd36', '09492995-0cc3-5b05-acaf-e03fbe5f16fb', 'B', 'The iconic Bronze Nataraja sculptures, particularly those with four hands, are most famously associated with the Chola dynasty.
These sculptures represent the peak of Chola bronze casting artistry.', 'நான்கு கைகள் கொண்ட நடராஜரின் வெண்கலச் சிற்பங்கள் சோழர் காலத்துடன் மிகவும் பிரபலமாகத் தொடர்புடையவை.
இந்தச் சிற்பங்கள் சோழர் வெண்கல வார்ப்பு கலையின் உச்சத்தைக் குறிக்கின்றன.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '09492995-0cc3-5b05-acaf-e03fbe5f16fb', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('f6304553-b14f-53f3-9729-e56dda2de5ef', 'TNPSC_G1_2022_0033', 33, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'general-studies'), 1, '{"most_common_trap_option": "B", "trap_reason_en": "Students might confuse ''President'' with ''Deputy President'' for statement 4 and broadly interpret statement 3 as her pioneering entry into any male institution for higher studies.", "trap_reason_ta": "மாணவர்கள் நான்காவது கூற்றில் ''தலைவர்'' என்பதற்குப் பதிலாக ''துணைத் தலைவர்'' என்று தவறாக நினைக்கலாம் மற்றும் மூன்றாவது கூற்றை பொதுவாக ஒரு ஆண் நிறுவனத்தில் உயர் கல்விக்காக நுழைந்ததாகப் புரிந்து கொள்ளலாம்.", "shortcut_tip_en": "Always verify specific titles and institutional names. Knowing statement 4 (President vs. Deputy President) is a definite factual error helps eliminate options containing it.", "shortcut_tip_ta": "குறிப்பிட்ட பதவிகள் மற்றும் நிறுவனப் பெயர்களை எப்போதும் சரிபார்க்கவும். கூற்று 4 (தலைவர் vs. துணைத் தலைவர்) ஒரு தெளிவான உண்மைப் பிழை என்பதை அறிவது, அதைக் கொண்ட விருப்பத்தேர்வுகளை நீக்க உதவுகிறது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('77bd4db6-ea9a-5531-969b-f239c73f2c0e', 'f6304553-b14f-53f3-9729-e56dda2de5ef', 'en', 'Which of the following statements are true in respect of Dr. Muthulakshmi Reddy?
1. She was the first woman in India to get a degree in medicine.
2. She was the first woman Legislator in British India.
3. She was the first female student to be admitted in Maharaja''s college.
4. She was the first woman President of the legislative council.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('82a2dc25-d97f-5da9-80a2-8f19f447fd9f', 'f6304553-b14f-53f3-9729-e56dda2de5ef', 'ta', 'டாக்டர். முத்துலட்சுமி ரெட்டி யைப் பொருத்தவரை பின்வரும் கூற்றுகளில் எது உண்மையானது?
1. இந்தியாவில் மருத்துவத்தில் பட்டம் பெற்ற முதல் பெண் ஆவார்.
2. பிரிட்டிஷ் இந்தியாவின் முதல் சட்டமன்ற உறுப்பினர்.
3. மகாராஜா கல்லூரியில் சேர்ந்த முதல் பெண் மாணவியாவார்.
4. சட்ட சபையின் முதல் பெண் தலைவராவார்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('98ab927a-4b48-520c-9c01-26a9cf04637d', 'f6304553-b14f-53f3-9729-e56dda2de5ef', 'A', '1, 2 and 3', '1, 2 மற்றும் 3', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('31fc5aaf-1d27-5751-afae-47d0684586a8', 'f6304553-b14f-53f3-9729-e56dda2de5ef', 'B', '2, 3 and 4', '2, 3 மற்றும் 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('01f13c1c-a44a-5517-8590-95ef0a267e0e', 'f6304553-b14f-53f3-9729-e56dda2de5ef', 'C', '1, 3 and 4', '1, 3 மற்றும் 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('867f47a3-2ee5-5f13-b165-f4ef0641f40b', 'f6304553-b14f-53f3-9729-e56dda2de5ef', 'D', '1, 2, 3 and 4', '1, 2, 3 மற்றும் 4', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('1b175520-a09b-59ac-bc0b-cc13ae5906b8', 'f6304553-b14f-53f3-9729-e56dda2de5ef', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('1b151ea7-8da8-503e-ac21-d91ad8320367', 'f6304553-b14f-53f3-9729-e56dda2de5ef', 'A', 'Statements 1, 2, and 3 are historically accurate. Dr. Muthulakshmi Reddy was the first Indian woman doctor, the first woman legislator in British India, and was admitted to Maharaja''s College for Boys for her matriculation. Statement 4 is incorrect as she was the Deputy President, not President, of the Madras Legislative Council.', 'கூற்று 1, 2, மற்றும் 3 ஆகியவை வரலாற்று ரீதியாக சரியானவை. டாக்டர். முத்துலட்சுமி ரெட்டி இந்தியாவின் முதல் பெண் மருத்துவர், பிரிட்டிஷ் இந்தியாவில் முதல் பெண் சட்டமன்ற உறுப்பினர், மற்றும் மகாராஜா ஆண்கள் கல்லூரியில் தனது மெட்ரிக் படிப்பிற்காக அனுமதிக்கப்பட்டார். கூற்று 4 தவறானது, ஏனெனில் அவர் சென்னை சட்டமன்ற சபையின் துணைத் தலைவர் ஆவார், தலைவர் அல்ல.', 'Standard 10 General Knowledge, General Studies, Topic: General Studies & Current Affairs', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT 'f6304553-b14f-53f3-9729-e56dda2de5ef', id, true, 1.0
FROM topics WHERE title_en = 'General Studies & Current Affairs' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('288c5b09-6404-53c8-94ea-283f8be98e30', 'TNPSC_G1_2022_0034', 34, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = 'polity-preamble'), 1, '{"most_common_trap_option": "A", "trap_reason_en": "Options like A (Modifications in three-tier system) describe general aspects of Panchayat Raj, but are not the unique significance of the 2016 amendment.", "trap_reason_ta": "விருப்பத்தேர்வு A (மூன்றடுக்கு முறையில் மாற்றப்பட்டது) போன்ற விருப்பங்கள் பஞ்சாயத்து ராஜின் பொதுவான அம்சங்களை விவரிக்கின்றன, ஆனால் 2016 திருத்தச் சட்டத்தின் தனிப்பட்ட முக்கியத்துவம் அல்ல.", "shortcut_tip_en": "When asked about a specific amendment year, focus on its unique contributions or changes, such as the increase in reservation for women in this case.", "shortcut_tip_ta": "ஒரு குறிப்பிட்ட திருத்த ஆண்டு பற்றி கேட்கப்படும் போது, அதன் தனிப்பட்ட பங்களிப்புகள் அல்லது மாற்றங்கள் மீது கவனம் செலுத்தவும், இம்முறையில் பெண்களுக்கான இடஒதுக்கீடு அதிகரிப்பு முக்கியமானது."}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('acd8fed6-1769-5530-92e1-4bd690b14710', '288c5b09-6404-53c8-94ea-283f8be98e30', 'en', 'The significance of Tamil Nadu Panchayat Raj (Amendment) Act 2016')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('7a58f467-4918-54b9-997f-5c787376b77b', '288c5b09-6404-53c8-94ea-283f8be98e30', 'ta', 'தமிழ்நாடு பஞ்சாயத்து ராஜ் (சட்ட திருத்த மசோதா) சட்டம் 2016ன் சிறப்புப்பம்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('597ec60a-feeb-504b-ac67-5e5094527c85', '288c5b09-6404-53c8-94ea-283f8be98e30', 'A', 'Modifications in three-tier system', 'மூன்றடுக்கு முறையில் மாற்றப்பட்டது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('17173272-a070-5efd-bf78-b18fb7541098', '288c5b09-6404-53c8-94ea-283f8be98e30', 'B', 'Constitution of District Planning Committees', 'மாவாட்ட திட்டக் குழுக்களை அமைத்தது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('8e0a601a-b70e-5b32-b42c-90484f537426', '288c5b09-6404-53c8-94ea-283f8be98e30', 'C', 'Transferred specific functions and powers to Panchayats from the State Government', 'குறிப்பிட்ட அதிகாரங்களை மாநில அரசிலிருந்து பஞ்சாயத்துகளுக்கு மாற்றப்பட்டது', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('ce79af08-0fb2-557a-ab23-8e107df6046b', '288c5b09-6404-53c8-94ea-283f8be98e30', 'D', '50 percent reservation for women', '50 சதவிகித இட ஒதுக்கீடு பெண்களுக்கு கொடுக்கப்பட்டது', true)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('c7240307-01f0-592e-a700-1a9b3d0be0b8', '288c5b09-6404-53c8-94ea-283f8be98e30', 'E', 'Answer not known', 'விடை தெரியவில்லை', false)
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;


INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('a6c27be6-fd16-5266-865a-cfe84ebd10c8', '288c5b09-6404-53c8-94ea-283f8be98e30', 'D', 'The Tamil Nadu Panchayat Raj (Amendment) Act 2016 (Act 15 of 2016) significantly increased the reservation for women in local bodies from 33% to 50%, marking a major step towards women''s empowerment in local governance.', 'தமிழ்நாடு பஞ்சாயத்து ராஜ் (திருத்தச்) சட்டம் 2016 (சட்டம் 15 இன் 2016) ஆனது உள்ளாட்சி அமைப்புகளில் பெண்களுக்கு வழங்கப்பட்ட இடஒதுக்கீட்டை 33% லிருந்து 50% ஆக உயர்த்தியது. இது உள்ளாட்சி நிர்வாகத்தில் பெண்களின் அதிகாரமயமாக்கலுக்கு ஒரு முக்கிய படியாகும்.', 'Standard 10 Polity, Constitutional Framework & Principles, Topic: Preamble to the Constitution', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;


INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '288c5b09-6404-53c8-94ea-283f8be98e30', id, true, 1.0
FROM topics WHERE title_en = 'Preamble to the Constitution' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;

COMMIT;