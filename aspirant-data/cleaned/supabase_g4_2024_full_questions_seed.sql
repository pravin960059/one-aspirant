-- ===================================================================
-- Aspirant Question Bank Batch: 23 Questions
-- ===================================================================
BEGIN;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('41ed0d73-4ea1-5151-8598-309c5d6f1f91', 'Q_12070e58', 101, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('862ae6a3-bcb9-53d9-a9c9-0aa100473407', '41ed0d73-4ea1-5151-8598-309c5d6f1f91', 'en', '101. The acids present in Grape and Tomato are ___________,')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e25f5f17-0eb7-540c-a8ff-b4be5ccf3f7b', '41ed0d73-4ea1-5151-8598-309c5d6f1f91', 'ta', '101. திராட்சை மற்றும் தக்காளியில் உள்ள அமிலங்கள் ___________ ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('73e22826-27ff-5f93-b712-1194f4962bca', '41ed0d73-4ea1-5151-8598-309c5d6f1f91', 'C', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('a99d63b6-5256-5c2b-9ce3-805c865772cc', 'Q_3630a33c', 102, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('34384128-6e21-578e-b0e4-ebd8c7693897', 'a99d63b6-5256-5c2b-9ce3-805c865772cc', 'en', 'Match the following :
(a) Cerebral cortex – 1. Temperature control
(b) Hypothalamus – 2. Sensory perception
(c) Cerebellum – 3. Role in sleep-awake cycle
(d) Pons – 4. Maintenance of posture and balance')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e283aac3-44ba-5be0-b97c-051f6a27e498', 'a99d63b6-5256-5c2b-9ce3-805c865772cc', 'ta', 'கீழ்க்காண்பவற்றை பொருத்துக :
(a) பெருமூளைப் புறணி – 1. உடல் வெப்பநிலையைக் கட்டுப்படுத்துதல்
(b) ஹைப்போதலாமஸ் – 2. உணர்வுகளைப் பெறுதல்
(c) சிறுமூளை – 3. உறக்க-விழிப்பு சுழற்சி
(d) பான்ஸ் – 4. உடல் சமநிலை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('8bb6a81b-c9dd-5b33-aea4-1f80197f3d75', 'a99d63b6-5256-5c2b-9ce3-805c865772cc', 'D', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('c6769434-b38c-599b-a552-5fbef6a6814a', 'Q_53171ebe', 103, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f57a8421-3c13-5597-b18a-7a0df96a17ae', 'c6769434-b38c-599b-a552-5fbef6a6814a', 'en', '103. Match the following :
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
VALUES ('4a8789e5-213b-58a6-a112-5a545368fad6', 'c6769434-b38c-599b-a552-5fbef6a6814a', 'ta', '103. கீழ்க்காண்பனவற்றை பொருத்துக :
(a) கேனிமீட்
(b) டைட்டன்
(c) நெப்டியூன்
(d) டிரைட்டான்
1. அதன் கோளின் சுழற்சிக்கு எதிர் திசையில் சுற்றும்
2. பச்சை நிற விண்மீன் போன்ற தோற்றம்
3. சூரிய மண்டலத்தின் மேகங்களுடன் கூடிய நிலவு
4. சூரிய மண்டலத்தின் மிகப் பெரிய நிலவு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('34b81a12-5c64-50cc-b138-545c3d695986', 'c6769434-b38c-599b-a552-5fbef6a6814a', 'A', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('4b1457cb-c105-55be-9bfd-6ef1774bca98', 'Q_6467c8c4', 104, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('fec3a187-c347-5eef-a61d-06b3e750aa5a', '4b1457cb-c105-55be-9bfd-6ef1774bca98', 'en', 'Who is the Chief Executive Authority of the Municipal Corporation?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c046a7ff-4884-5eb5-b2c8-7df1a751af42', '4b1457cb-c105-55be-9bfd-6ef1774bca98', 'ta', 'நகராட்சி நிர்வாகத்தின் முதன்மை நிர்வாக அலுவலர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('df5562ba-4633-5e2f-85d8-5e3477c5b38d', '4b1457cb-c105-55be-9bfd-6ef1774bca98', 'B', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('d93bd7fb-f35e-5746-8fe1-34290ae92f3d', 'Q_ad563eb8', 105, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('1cc82a23-2842-5d50-9381-5b92680aae1c', 'd93bd7fb-f35e-5746-8fe1-34290ae92f3d', 'en', 'One of history''s great oration, “I have a dream” was given by')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('612186cb-bb5e-599a-b61c-c0b55835b51b', 'd93bd7fb-f35e-5746-8fe1-34290ae92f3d', 'ta', 'வரலாற்றில் சிறந்த சொற்பொழிவுகளில் ஒன்றான, “எனக்கு ஒரு கனவு இருக்கிறது” என்று கூறியது')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('a47e0747-7b0c-5b58-b5c1-c48ce23d49c2', 'd93bd7fb-f35e-5746-8fe1-34290ae92f3d', 'C', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('1191b3a2-3db3-5f26-90e6-602feffaf1df', 'Q_9abff793', 108, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d0c3e35c-021b-5d86-b57c-8ef9e8c32e1d', '1191b3a2-3db3-5f26-90e6-602feffaf1df', 'en', 'Match the Religion and Place of worship :
Religion                     Places of worship
(a) Jainism                   1. Synagogue
(b) Judaism                   2. Agiyari
(c) Buddhism                  3. Basadi
(d) Zoroastrianism            4. Vihara')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('ad06f9a6-c076-5da3-a31b-e1d860597313', '1191b3a2-3db3-5f26-90e6-602feffaf1df', 'ta', 'மதம் மற்றும் வழிபாட்டுத் தலங்களைப் பொருத்துக :
மதம்                                 வழிபாட்டுத் தலம்
(a) சமணம்                          1. சினகாக்
(b) ஜூடாய்ஸம்                     2. அகியாரி
(c) புத்தமதம்                       3. பசாதி
(d) ஜொராஸ்ட்ரியம்                  4. விஹாரா')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('fbf83c48-89a6-5996-aeff-b0eb9aa28dca', '1191b3a2-3db3-5f26-90e6-602feffaf1df', 'D', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('95bff4cc-633c-574d-bc42-4ad2d26cc5ec', 'Q_371c0dab', 109, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f5794224-8651-5ff9-8de3-e9af62cf33c6', '95bff4cc-633c-574d-bc42-4ad2d26cc5ec', 'en', 'Consider the following statement (Reason and Assertion type):
Assertion [A] : Make in India program was launched in 2014.
Reason [R] : Intended to boost the domestic manufacturing sector and also augment investment into the country.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('26ad7408-a70a-5b8b-8594-b020297a5d34', '95bff4cc-633c-574d-bc42-4ad2d26cc5ec', 'ta', 'கீழ்கண்ட வாக்கியங்களை கவனி (கூற்று மற்றும் காரணம் வகை):
கூற்று [A] : இந்தியாவில் உற்பத்தி செய்யும் திட்டம் 2014-ல் அறிமுகமானது.
காரணம் [R] : இதன் முக்கிய நோக்கம் உள்நாட்டு உற்பத்தித் துறையை ஊக்குவிப்பதும் மற்றும் நாட்டிற்கான முதலீடுகளை அதிகரிப்பதே ஆகும்.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('2b222d53-cb82-570a-8230-1e0d93c27ed8', '95bff4cc-633c-574d-bc42-4ad2d26cc5ec', 'B', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('c96e96fd-0538-5605-b87c-81e5ffe659f0', 'Q_f0b2521e', 110, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2b5712a3-ee10-503e-bc75-44e0c7917af3', 'c96e96fd-0538-5605-b87c-81e5ffe659f0', 'en', 'Which of the following statements are true about the Himalayas?
(i) Zaskar, Ladakh, Kailash and Karakoram ranges are found in the trans – Himalayas.
(ii) The Greater Himalayas receives lesser rainfall as compared to the lesser Himalayas and the Siwaliks.
(iii) The Outer Himalayas is the most continuous range.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('38a4dd93-55ca-5923-b7cf-40fd51fb1d02', 'c96e96fd-0538-5605-b87c-81e5ffe659f0', 'ta', 'கீழ்க்காணும் வாக்கியங்களில் எவை சரியாக இமயமலையுடன் தொடர்புடையது?
(i) சாஸ்கர், லடாக், கைலாஸ் மற்றும் காரகோரம் ஆகிய முக்கியமான மலைத்தொடர்கள் ட்ரான்ஸ் இமயமலையில் அமைந்துள்து.
(ii) சிறிய இமயமலை மற்றும் சிவாலிக் குன்றுகளை ஒப்பிடும்போது இப்பகுதி குறைவான மழையைப் பெறுகிறது.
(iii) வெளி இமயமலை மிகவும் தொடர்ச்சியான மலைத்தொடராக அமைந்துள்து.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('e64a0dac-7676-51a0-bd14-1bd60604532a', 'c96e96fd-0538-5605-b87c-81e5ffe659f0', 'B', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('ea6d9553-b6d1-5404-8c91-ad184709d261', 'Q_52799fa6', 111, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('9d778cf1-1af7-5e2c-89a9-4fc3aca82098', 'ea6d9553-b6d1-5404-8c91-ad184709d261', 'en', 'Which animal was not known to the Harappans?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('d680510f-2de5-5913-9f65-864041fb4e08', 'ea6d9553-b6d1-5404-8c91-ad184709d261', 'ta', 'ஹரப்பர்களால் அறியப்படாத விலங்கு எது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('ff3d7eee-7dca-542c-a21b-dd4aee895ff1', 'ea6d9553-b6d1-5404-8c91-ad184709d261', 'C', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('ea6e7dd3-bb12-5fa0-a80b-15411286a333', 'Q_4a44d042', 112, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('062b477c-699a-505d-a393-3ff9962e8b58', 'ea6e7dd3-bb12-5fa0-a80b-15411286a333', 'en', 'Match the following with their correct answers:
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
VALUES ('f582b93b-e2bb-5c2e-a70e-6a43cdebc8c6', 'ea6e7dd3-bb12-5fa0-a80b-15411286a333', 'ta', 'பின்வருவனவற்றை அவற்றின் சரியான பதிலுடன் பொருத்தவும் :
(a) பேஷ்வா
(b) சூர்நாவிஸ்
(c) நியாயதீஸ்
(d) பண்டிட் ராவ்

1. செயலர்
2. தலைமை நீதிபதி
3. தலைமை அர்ச்சகர்
4. பிரதம அமைச்சர்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('ac6cffc5-5b61-5095-b0b3-8620a6c7cc54', 'ea6e7dd3-bb12-5fa0-a80b-15411286a333', 'B', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('20f5da53-9505-5028-9db4-3223ae8ee7e1', 'Q_be4e372b', 113, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('5e1d9968-ccc7-53b1-869d-c89be254b42e', '20f5da53-9505-5028-9db4-3223ae8ee7e1', 'en', 'Which of the following states have a Common High Court?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('33410751-89c8-5146-9325-dd7a31efce76', '20f5da53-9505-5028-9db4-3223ae8ee7e1', 'ta', 'கீழ்க்காணும் எந்த மாநிலங்கள் பொதுவான உயர்நீதி மன்றத்தைப் பெற்றுள்ளன?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('0d14c46c-c0b3-5632-8347-41077a0b6b40', '20f5da53-9505-5028-9db4-3223ae8ee7e1', 'C', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('ae52ffd7-c66f-56c7-9167-11ae0d89b874', 'Q_e7946c7d', 114, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c90ad117-bf60-50a2-95ca-1d8f45361ce3', 'ae52ffd7-c66f-56c7-9167-11ae0d89b874', 'en', 'In which year did the Govt. of India declare Tamil as the first Classical Language?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b8379663-35d5-5eba-966c-1f1bebc608b2', 'ae52ffd7-c66f-56c7-9167-11ae0d89b874', 'ta', 'எந்த ஆண்டு இந்திய அரசால் முதல் செம்மொழியாக தமிழ் மொழி அறிவிக்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('41b3405a-f68c-5b37-8ed9-23ddbcf2a98a', 'ae52ffd7-c66f-56c7-9167-11ae0d89b874', 'C', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('57be4102-6c6a-5ca6-8ea3-80d39620f1f4', 'Q_c348b62f', 115, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('8446bd8d-d626-5b77-ba8e-a97df5f6c558', '57be4102-6c6a-5ca6-8ea3-80d39620f1f4', 'en', 'Human Rights Day is celebrated on')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c379d181-f1ed-5ecc-8fe9-2b7e2ef29b8a', '57be4102-6c6a-5ca6-8ea3-80d39620f1f4', 'ta', 'மனித உரிமை நாள் கொண்டாடப்படுவது ஆகும்')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('5a25a34c-c746-5d4f-aa3e-f31413190b35', '57be4102-6c6a-5ca6-8ea3-80d39620f1f4', 'C', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('7987f99a-bde8-5821-a2ca-2ee201aa2ad2', 'Q_e5108d72', 116, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('df166784-75df-5313-b861-638bb22d9802', '7987f99a-bde8-5821-a2ca-2ee201aa2ad2', 'en', 'Arrange the following Committees in the correct chronological order:
I. G.V.K. Rao Committee
II. Balwant Rai Mehta Committee
III. L.M. Singhvi Committee
IV. Ashok Mehta Committee')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('267bdb6f-fdf8-5164-99ec-644d921bc72a', '7987f99a-bde8-5821-a2ca-2ee201aa2ad2', 'ta', 'கீழே கொடுக்கப்பட்டுள்ள குழுக்களை காலவரிசைப்படி எழுதுக :
I. ஜி.வி.கே. ராவ் குழு
II. பல்வந்த்ராய் மேத்தா குழு
III. எல்.எம். சிங்வி குழு
IV. அசோக் மேத்தா குழு')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('ebdd3a2f-f281-5846-ae05-e2b19aa5a022', '7987f99a-bde8-5821-a2ca-2ee201aa2ad2', 'D', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('539d47bd-3b90-58ef-bafa-354f8d2c0ed1', 'Q_e052a274', 118, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('c7c61573-65b5-5801-bfd7-bc892582371f', '539d47bd-3b90-58ef-bafa-354f8d2c0ed1', 'en', 'The Industrial Policy of India, which abolished the MRTP Act in 1969 was')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('66bb0618-f255-5ceb-a14e-9fa209d58b93', '539d47bd-3b90-58ef-bafa-354f8d2c0ed1', 'ta', 'எந்த தொழில் கொள்கையானது இந்தியாவில் MRTP 1969 சட்டத்தை ஒழித்தது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('3d7ad574-da15-52d6-8f65-d7a7e1ef849e', '539d47bd-3b90-58ef-bafa-354f8d2c0ed1', 'A', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('42e7a1fb-617d-5a88-8ff3-53f966cb9e09', 'Q_824bdeb2', 119, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b40786bd-5c57-5674-b9e4-cc7298da3f3f', '42e7a1fb-617d-5a88-8ff3-53f966cb9e09', 'en', 'Kisan Credit Card (KCC) was launched in 1998 by')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4c0d964f-6736-5e1d-a3f1-24ae8144556a', '42e7a1fb-617d-5a88-8ff3-53f966cb9e09', 'ta', 'உழவர் கடன் அட்டை (KCC) 1998-ல் யாரால் தொடங்கப்பட்டது?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('04b88385-0a73-5d14-a116-dc60e35786f6', '42e7a1fb-617d-5a88-8ff3-53f966cb9e09', 'D', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('94e557a3-71fe-581a-a4d9-276c81629eef', 'Q_08c70d17', 120, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('89f2ab1b-3729-5972-aabc-4ff1f8c920f9', '94e557a3-71fe-581a-a4d9-276c81629eef', 'en', '120. Assertion [A]: The Ministry of Education (Formerly Human Resource Development-MHRD) in India formulates education Policy in India and also undertakes Education Programs.
Reason [R]: The centre is represented by the Ministry of Education decides the India''s Education budget.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('b92c46a5-b7d4-553f-a0b4-bedfb4f30588', '94e557a3-71fe-581a-a4d9-276c81629eef', 'ta', '120. கூற்று [A]: மத்தியக் கல்வி அமைச்சகம் (இதற்கு முன் மனிதவள மேம்பாட்டு அமைச்சகம்-MHRD) நம் நாட்டின் கல்விக் கொள்கைகளையும் திட்டங்களையும் வகுத்து நடைமுறைப்படுத்தி வருகிறது.
காரணம் [R]: மத்தியக் கல்வி அமைச்சகம் கல்விக்கான வரவு செலவு திட்டத்தை முடிவு செய்கிறது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('f417e21f-d131-5c11-b2f3-9ae6c7ab0c20', '94e557a3-71fe-581a-a4d9-276c81629eef', 'A', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('b2a4fd1a-d924-5090-a342-fad40b8fcc20', 'Q_a3a40470', 121, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('4b33f137-f692-5931-b718-f80edd6b9a14', 'b2a4fd1a-d924-5090-a342-fad40b8fcc20', 'en', '"The Swadeshi Steam Navigation Company" started with capital amount of')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('75a98ff3-f9f4-5d36-9754-4b463c2fbbe3', 'b2a4fd1a-d924-5090-a342-fad40b8fcc20', 'ta', '"சுதேசி நீராவிக்கு கப்பல் கம்பெனியின்" ஆரம்ப மொத்த முதலீட்டு தொகை')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('3a24a323-d646-530e-8a14-17163aeb3e78', 'b2a4fd1a-d924-5090-a342-fad40b8fcc20', 'D', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('f0e99f03-b89f-5b77-bf5a-a60d684b673c', 'Q_be52ab77', 122, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('83cb4e2d-295e-5be3-89f6-f727e82511a8', 'f0e99f03-b89f-5b77-bf5a-a60d684b673c', 'en', 'Ram Prasad Bismil and Ashfaqualla Khan were arrested and tried in the __________ case.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('89242a4d-1308-525d-a32f-854c9deb5549', 'f0e99f03-b89f-5b77-bf5a-a60d684b673c', 'ta', '__________ நடவடிக்கைகளுக்காக ராம்பிரசாத் பிஸ்மில் மற்றும் அஷ்ஃபாக்குல்லா கானும் கைது செய்யப்பட்டு சிறைத்தண்டனை விதிக்கப்பட்டது.')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('803b896d-7420-5978-9829-9a80a0f05a10', 'f0e99f03-b89f-5b77-bf5a-a60d684b673c', 'B', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('211e2954-1b21-5698-92a8-140ce5355a9d', 'Q_6195db97', 123, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('a687d0bd-4358-5d12-a95a-84d71122504f', '211e2954-1b21-5698-92a8-140ce5355a9d', 'en', 'Who appeared in the court in defence of revolutionary nationalists in the Alipur blast case?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('da67d7a4-bb6b-5079-9334-937b0f330e21', '211e2954-1b21-5698-92a8-140ce5355a9d', 'ta', 'அலிப்பூர் குண்டு வெடிப்பு வழக்கில் புரட்சிகர தேசியவாதிகளுக்காக வாதாடியவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('5e44c7ad-d2a4-55a7-b617-18edda07c863', '211e2954-1b21-5698-92a8-140ce5355a9d', 'A', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('86ac1792-c4cf-5988-b115-7956c08b4af0', 'Q_3fcc5ec3', 124, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('648a9053-44e1-52a5-a33f-90f7c532f05e', '86ac1792-c4cf-5988-b115-7956c08b4af0', 'en', 'Who was honoured with such titles as Rao Sahib (1926), Rao Bahadur (1930) and Divan Bahadur (1936) for his selfless social services?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('0a9717b5-ab97-52a7-939e-8b5d29007fa4', '86ac1792-c4cf-5988-b115-7956c08b4af0', 'ta', 'தன்னலமற்ற சேவைக்காக ராவ் சாகிப் (1926), ராவ் பகதூர் (1930), திவான் பகதூர் (1936) ஆகிய பட்டங்களைப் பெற்றவர் யார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('309414e1-e9f6-55e3-aba7-a9f23217a9a0', '86ac1792-c4cf-5988-b115-7956c08b4af0', 'A', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('5f7ecf4d-6a92-56cb-8be7-2fc45c256630', 'Q_5435d5f8', 125, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('476cbf91-7bac-55ea-98f7-bebd5eed2343', '5f7ecf4d-6a92-56cb-8be7-2fc45c256630', 'en', 'What removes inner negativity of a Mankind like a lamp according to Valluvar?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('2152e2bc-18e1-5e40-aaa7-a5eff47ec1ed', '5f7ecf4d-6a92-56cb-8be7-2fc45c256630', 'ta', 'அகத்தின் இருளைப் போக்கும் விளக்காக வள்ளுவர் எதனைக் கூறுகின்றார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('ab10a869-26f6-56b9-a011-c8f412034b03', '5f7ecf4d-6a92-56cb-8be7-2fc45c256630', 'D', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;


INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram)
VALUES ('00c85a82-5d3a-5a3b-ad98-c8800e4912b7', 'Q_c721847d', 126, 'needs_manual_review', false)
ON CONFLICT (public_id) DO UPDATE SET verification_status = EXCLUDED.verification_status;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('e3671874-43ce-569a-afed-f8fcb7510799', '00c85a82-5d3a-5a3b-ad98-c8800e4912b7', 'en', 'A person invested Rs.12,000 in a fixed deposit scheme for 2 years at the rate of 5% compound interest. How much amount will be got on maturity of the fixed deposit?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('f30a3ec6-7e10-5320-921d-80d8290668fe', '00c85a82-5d3a-5a3b-ad98-c8800e4912b7', 'ta', 'ஒருவர் ரூ. 12,000 ஐ 5% கூட்டுவட்டி விகிதத்தில் 2 ஆண்டுகளுக்கு நிரந்தர வைப்பு திட்டத்தில் செலுத்துகிறார். நிரந்தர வைப்பு முதிர்வு தொகையாக அவர் எவ்வளவு பெறுவார்?')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;


INSERT INTO question_answers (id, question_id, correct_option, textbook_reference, is_verified)
VALUES ('bcdc0eb0-9e98-5882-9f66-1464234641a5', '00c85a82-5d3a-5a3b-ad98-c8800e4912b7', 'C', 'Standard 10 None, None, Topic: None', false)
ON CONFLICT (question_id) DO UPDATE SET correct_option = EXCLUDED.correct_option;

COMMIT;