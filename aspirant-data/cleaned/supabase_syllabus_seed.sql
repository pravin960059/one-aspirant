-- ===================================================================
-- Aspirant Syllabus Hierarchy Seed: Standard 10 Science (Bilingual (English & Tamil))
-- ===================================================================
BEGIN;


INSERT INTO standards (id, standard_number, name_en, name_ta)
VALUES ('625d27e9-3889-5063-8533-fe34ccc0706c', 10, 'Standard 10', 'வகுப்பு 10')
ON CONFLICT (standard_number) DO UPDATE SET name_en = EXCLUDED.name_en;


INSERT INTO subjects (id, standard_id, code, name_en, slug)
VALUES ('e1544d6d-badb-557d-bc2d-ca6fabde58d5', '625d27e9-3889-5063-8533-fe34ccc0706c', 'STD10_SCI', 'Science', 'standard-10-science')
ON CONFLICT (standard_id, code) DO UPDATE SET name_en = EXCLUDED.name_en;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('000f339e-acca-5034-92ca-8e1d7ec2267f', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 1, 'Laws of Motion', 'unit-1')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('1965c310-2778-516c-a572-76630e6cd309', '000f339e-acca-5034-92ca-8e1d7ec2267f', 1, 'Laws of Motion', 'chapter-1', 1, 14)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('0203d5ce-3df4-5523-8319-52009980de49', '1965c310-2778-516c-a572-76630e6cd309', '10_SCI_01_01', 'Force and Motion', 'topic-10_SCI_01_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('9fdbe130-9839-5667-870f-791fa07bf214', '0203d5ce-3df4-5523-8319-52009980de49', 'Force and Motion', 'Core concepts and principles of Force and Motion in Unit 1 (Laws of Motion).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('76104c99-720b-5840-b598-639d573ac59d', '1965c310-2778-516c-a572-76630e6cd309', '10_SCI_01_02', 'Newton''s Laws of Motion', 'topic-10_SCI_01_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('c8aff154-5fb0-50bd-8d5c-c56f30a59709', '76104c99-720b-5840-b598-639d573ac59d', 'Newton''s Laws of Motion', 'Core concepts and principles of Newton''s Laws of Motion in Unit 1 (Laws of Motion).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('c73fdcbc-4898-538f-8212-93ce2d4951c4', '1965c310-2778-516c-a572-76630e6cd309', '10_SCI_01_03', 'Linear Momentum', 'topic-10_SCI_01_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('c9c155b8-b4d6-5094-bf81-a2df037bb179', 'c73fdcbc-4898-538f-8212-93ce2d4951c4', 'Linear Momentum', 'Core concepts and principles of Linear Momentum in Unit 1 (Laws of Motion).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ecc156f5-b5d0-5796-9c4d-31e060afcfcc', '1965c310-2778-516c-a572-76630e6cd309', '10_SCI_01_04', 'Apparent Weight', 'topic-10_SCI_01_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('7339cea2-9c89-5b31-a75c-5fbe0e125253', 'ecc156f5-b5d0-5796-9c4d-31e060afcfcc', 'Apparent Weight', 'Core concepts and principles of Apparent Weight in Unit 1 (Laws of Motion).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('eba7489c-3cb3-5d5f-aa97-a21e05c2de08', '1965c310-2778-516c-a572-76630e6cd309', '10_SCI_01_05', 'Weightlessness', 'topic-10_SCI_01_05', 5)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('d0b07dc6-85b6-579e-b43a-cefab07746c9', 'eba7489c-3cb3-5d5f-aa97-a21e05c2de08', 'Weightlessness', 'Core concepts and principles of Weightlessness in Unit 1 (Laws of Motion).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('5ef44f9c-da65-5e78-9361-eaad03b534dc', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 2, 'Optics', 'unit-2')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('521fbbaa-3bee-5b84-ba42-4baac1f04be6', '5ef44f9c-da65-5e78-9361-eaad03b534dc', 2, 'Optics', 'chapter-2', 15, 28)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ce5b4962-337b-5b92-8cdc-99058d70d2ba', '521fbbaa-3bee-5b84-ba42-4baac1f04be6', '10_SCI_02_01', 'Properties of Light', 'topic-10_SCI_02_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('38a74d2b-029f-5251-a51f-27be33b052f9', 'ce5b4962-337b-5b92-8cdc-99058d70d2ba', 'Properties of Light', 'Core concepts and principles of Properties of Light in Unit 2 (Optics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('e1fee061-8dc0-50ca-977a-0bcbb531c55e', '521fbbaa-3bee-5b84-ba42-4baac1f04be6', '10_SCI_02_02', 'Refraction of Light', 'topic-10_SCI_02_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('2ba460f7-9e88-593a-adc0-0843951b1f1a', 'e1fee061-8dc0-50ca-977a-0bcbb531c55e', 'Refraction of Light', 'Core concepts and principles of Refraction of Light in Unit 2 (Optics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ed59520a-82be-5fa2-8219-63fe1cd00195', '521fbbaa-3bee-5b84-ba42-4baac1f04be6', '10_SCI_02_03', 'Refraction through Lenses', 'topic-10_SCI_02_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('d5e90c56-c89a-5cf3-a593-348106aac162', 'ed59520a-82be-5fa2-8219-63fe1cd00195', 'Refraction through Lenses', 'Core concepts and principles of Refraction through Lenses in Unit 2 (Optics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('31f5d0f2-57cc-521b-9da7-181ad152111a', '521fbbaa-3bee-5b84-ba42-4baac1f04be6', '10_SCI_02_04', 'Lens Formula', 'topic-10_SCI_02_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('34a14b98-e701-5063-b642-3fbe5371a089', '31f5d0f2-57cc-521b-9da7-181ad152111a', 'Lens Formula', 'Core concepts and principles of Lens Formula in Unit 2 (Optics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('a98c790f-ec93-5282-842b-aaf0ad1daf9d', '521fbbaa-3bee-5b84-ba42-4baac1f04be6', '10_SCI_02_05', 'Human Eye & Optical Instruments', 'topic-10_SCI_02_05', 5)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('bf07f08f-5fee-5a94-af3f-f2529bba45b2', 'a98c790f-ec93-5282-842b-aaf0ad1daf9d', 'Human Eye & Optical Instruments', 'Core concepts and principles of Human Eye & Optical Instruments in Unit 2 (Optics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('7425f7ac-3019-5124-ac9b-2ed4f3fa7ae0', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 3, 'Thermal Physics', 'unit-3')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('a5757bff-7e3d-569a-8fc6-08a741455812', '7425f7ac-3019-5124-ac9b-2ed4f3fa7ae0', 3, 'Thermal Physics', 'chapter-3', 29, 42)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('cc5ff810-33dc-5209-bbb9-0067b4cdd63b', 'a5757bff-7e3d-569a-8fc6-08a741455812', '10_SCI_03_01', 'Temperature', 'topic-10_SCI_03_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('28efbf58-5673-5677-bbac-6295eecedcb2', 'cc5ff810-33dc-5209-bbb9-0067b4cdd63b', 'Temperature', 'Core concepts and principles of Temperature in Unit 3 (Thermal Physics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('e072a659-5b9f-5374-8786-ddc79515082f', 'a5757bff-7e3d-569a-8fc6-08a741455812', '10_SCI_03_02', 'Thermal Energy', 'topic-10_SCI_03_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('14843532-72f5-5716-ad13-bb037a578555', 'e072a659-5b9f-5374-8786-ddc79515082f', 'Thermal Energy', 'Core concepts and principles of Thermal Energy in Unit 3 (Thermal Physics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('7de6fdf8-3aa5-52b0-b97e-ffa98a6adf9f', 'a5757bff-7e3d-569a-8fc6-08a741455812', '10_SCI_03_03', 'Linear, Areal and Volumetric Expansion', 'topic-10_SCI_03_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('8e5d11da-18cc-5cf6-96c9-f7feadb1ae29', '7de6fdf8-3aa5-52b0-b97e-ffa98a6adf9f', 'Linear, Areal and Volumetric Expansion', 'Core concepts and principles of Linear, Areal and Volumetric Expansion in Unit 3 (Thermal Physics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('cf730684-5ea2-5ac1-a908-c78e25f47da5', 'a5757bff-7e3d-569a-8fc6-08a741455812', '10_SCI_03_04', 'Fundamental Laws of Gases', 'topic-10_SCI_03_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('24055f80-b27a-5ea2-a474-8e3057958797', 'cf730684-5ea2-5ac1-a908-c78e25f47da5', 'Fundamental Laws of Gases', 'Core concepts and principles of Fundamental Laws of Gases in Unit 3 (Thermal Physics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('89e2abf8-d0f2-542b-88c7-7fbed84e3626', 'a5757bff-7e3d-569a-8fc6-08a741455812', '10_SCI_03_05', 'Ideal Gas Equation', 'topic-10_SCI_03_05', 5)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('50b85d54-d561-5603-802d-d4a9829a300b', '89e2abf8-d0f2-542b-88c7-7fbed84e3626', 'Ideal Gas Equation', 'Core concepts and principles of Ideal Gas Equation in Unit 3 (Thermal Physics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('9f2df1f7-389d-5bc9-b28e-d0cfadf090b0', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 4, 'Electricity', 'unit-4')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('9fdb27f8-d9d8-5f69-ac8e-725fa12f6099', '9f2df1f7-389d-5bc9-b28e-d0cfadf090b0', 4, 'Electricity', 'chapter-4', 43, 56)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('8929b40c-8dc4-5e34-af5d-27f9f59449e4', '9fdb27f8-d9d8-5f69-ac8e-725fa12f6099', '10_SCI_04_01', 'Electric Current & Circuit', 'topic-10_SCI_04_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('5bc868b5-304e-5284-bca0-ce41e441198b', '8929b40c-8dc4-5e34-af5d-27f9f59449e4', 'Electric Current & Circuit', 'Core concepts and principles of Electric Current & Circuit in Unit 4 (Electricity).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('b33cd05b-c900-53b7-a199-5d899ecfb245', '9fdb27f8-d9d8-5f69-ac8e-725fa12f6099', '10_SCI_04_02', 'Electric Potential and Potential Difference', 'topic-10_SCI_04_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('4ffe6613-0936-5130-8d32-0ecd9b49c3af', 'b33cd05b-c900-53b7-a199-5d899ecfb245', 'Electric Potential and Potential Difference', 'Core concepts and principles of Electric Potential and Potential Difference in Unit 4 (Electricity).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('79de5f93-61a0-5042-908b-7ce8e689c001', '9fdb27f8-d9d8-5f69-ac8e-725fa12f6099', '10_SCI_04_03', 'Ohm''s Law', 'topic-10_SCI_04_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('bdde2ade-ab63-5049-818d-f86225b8be7f', '79de5f93-61a0-5042-908b-7ce8e689c001', 'Ohm''s Law', 'Core concepts and principles of Ohm''s Law in Unit 4 (Electricity).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('35e9b64b-1b4e-5ef1-841d-81fc41f13913', '9fdb27f8-d9d8-5f69-ac8e-725fa12f6099', '10_SCI_04_04', 'Joule''s Law of Heating', 'topic-10_SCI_04_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('50fb9392-8223-507d-8ff2-2101a8279418', '35e9b64b-1b4e-5ef1-841d-81fc41f13913', 'Joule''s Law of Heating', 'Core concepts and principles of Joule''s Law of Heating in Unit 4 (Electricity).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ce8a7b5e-bb28-5271-bf8b-21d4a7ae8225', '9fdb27f8-d9d8-5f69-ac8e-725fa12f6099', '10_SCI_04_05', 'Electric Power', 'topic-10_SCI_04_05', 5)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('438d5c03-3e4e-5ac4-8f9b-dea9c42af3fb', 'ce8a7b5e-bb28-5271-bf8b-21d4a7ae8225', 'Electric Power', 'Core concepts and principles of Electric Power in Unit 4 (Electricity).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('5e63734f-bda9-59e2-b7e1-7a52bc45509c', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 5, 'Acoustics', 'unit-5')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('54267750-5bcd-5e18-91fb-ff44f062f3af', '5e63734f-bda9-59e2-b7e1-7a52bc45509c', 5, 'Acoustics', 'chapter-5', 57, 70)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('daf4357a-82dd-5f63-b69e-98a694c8ce5d', '54267750-5bcd-5e18-91fb-ff44f062f3af', '10_SCI_05_01', 'Sound Waves', 'topic-10_SCI_05_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('e64407e8-1c0d-5c6e-9f8c-e5864173a74b', 'daf4357a-82dd-5f63-b69e-98a694c8ce5d', 'Sound Waves', 'Core concepts and principles of Sound Waves in Unit 5 (Acoustics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('caae4245-4e89-5ecc-a493-e0c9415a28d8', '54267750-5bcd-5e18-91fb-ff44f062f3af', '10_SCI_05_02', 'Reflection of Sound Waves', 'topic-10_SCI_05_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('639a6431-8748-5279-94b9-2bab03b473e4', 'caae4245-4e89-5ecc-a493-e0c9415a28d8', 'Reflection of Sound Waves', 'Core concepts and principles of Reflection of Sound Waves in Unit 5 (Acoustics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('eb9b831f-0aa8-53ca-b7bb-db19a22452e2', '54267750-5bcd-5e18-91fb-ff44f062f3af', '10_SCI_05_03', 'Echoes & Reverberation', 'topic-10_SCI_05_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('15dd4e06-e507-5e79-9ab4-0a31da15027b', 'eb9b831f-0aa8-53ca-b7bb-db19a22452e2', 'Echoes & Reverberation', 'Core concepts and principles of Echoes & Reverberation in Unit 5 (Acoustics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('54ddd192-f8de-5fc5-a956-58487fa7f1fd', '54267750-5bcd-5e18-91fb-ff44f062f3af', '10_SCI_05_04', 'Doppler Effect', 'topic-10_SCI_05_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('75f65010-54b9-57d8-bd25-2a90661659cf', '54ddd192-f8de-5fc5-a956-58487fa7f1fd', 'Doppler Effect', 'Core concepts and principles of Doppler Effect in Unit 5 (Acoustics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('6cece274-79cf-53a5-a4a3-f4457e118806', '54267750-5bcd-5e18-91fb-ff44f062f3af', '10_SCI_05_05', 'Applications of Ultrasonic Waves', 'topic-10_SCI_05_05', 5)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('00545d04-004d-5e6c-8ca9-84261e183e74', '6cece274-79cf-53a5-a4a3-f4457e118806', 'Applications of Ultrasonic Waves', 'Core concepts and principles of Applications of Ultrasonic Waves in Unit 5 (Acoustics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('df68f4d5-4fb3-5eb5-93ca-18e7c10d4866', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 6, 'Nuclear Physics', 'unit-6')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('cc9670d8-faa1-5371-849e-07e7dc4667bb', 'df68f4d5-4fb3-5eb5-93ca-18e7c10d4866', 6, 'Nuclear Physics', 'chapter-6', 71, 84)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('9dad569a-5c29-533e-8645-e936a006b0b4', 'cc9670d8-faa1-5371-849e-07e7dc4667bb', '10_SCI_06_01', 'Radioactivity', 'topic-10_SCI_06_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('b55a2ca0-b0b7-50a7-9cbc-e41471cf57e8', '9dad569a-5c29-533e-8645-e936a006b0b4', 'Radioactivity', 'Core concepts and principles of Radioactivity in Unit 6 (Nuclear Physics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('a2ac3208-7195-5a89-8791-2ce26561081b', 'cc9670d8-faa1-5371-849e-07e7dc4667bb', '10_SCI_06_02', 'Alpha, Beta and Gamma Rays', 'topic-10_SCI_06_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('7b8edf4d-4fb6-5270-801b-4b852361e018', 'a2ac3208-7195-5a89-8791-2ce26561081b', 'Alpha, Beta and Gamma Rays', 'Core concepts and principles of Alpha, Beta and Gamma Rays in Unit 6 (Nuclear Physics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ee55a05e-3e64-5994-a084-94c3615868d5', 'cc9670d8-faa1-5371-849e-07e7dc4667bb', '10_SCI_06_03', 'Nuclear Fission & Fusion', 'topic-10_SCI_06_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('0194b15f-a334-579b-975c-6cbd58d97001', 'ee55a05e-3e64-5994-a084-94c3615868d5', 'Nuclear Fission & Fusion', 'Core concepts and principles of Nuclear Fission & Fusion in Unit 6 (Nuclear Physics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('db4be883-254d-5c13-9c1c-669a0fe298b2', 'cc9670d8-faa1-5371-849e-07e7dc4667bb', '10_SCI_06_04', 'Radiation Hazards and Safety', 'topic-10_SCI_06_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('c20570fa-3fcc-56ff-b8b2-7429858358d9', 'db4be883-254d-5c13-9c1c-669a0fe298b2', 'Radiation Hazards and Safety', 'Core concepts and principles of Radiation Hazards and Safety in Unit 6 (Nuclear Physics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('eff55ffb-9c13-5428-9f7c-59ed43d9828f', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 7, 'Atoms and Molecules', 'unit-7')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('89997c21-903f-5c04-b147-df41e8683799', 'eff55ffb-9c13-5428-9f7c-59ed43d9828f', 7, 'Atoms and Molecules', 'chapter-7', 85, 98)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('439144bc-da6c-5016-b674-43637e2256f6', '89997c21-903f-5c04-b147-df41e8683799', '10_SCI_07_01', 'Relative Atomic Mass', 'topic-10_SCI_07_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('f1b0722e-57e2-5d51-a931-a1dbdc29bd13', '439144bc-da6c-5016-b674-43637e2256f6', 'Relative Atomic Mass', 'Core concepts and principles of Relative Atomic Mass in Unit 7 (Atoms and Molecules).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ccdd9086-99b6-590f-9f1d-01f13c0d6c46', '89997c21-903f-5c04-b147-df41e8683799', '10_SCI_07_02', 'Mole Concept', 'topic-10_SCI_07_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('f3cee1c5-6b9f-5531-911c-b2631825c3f1', 'ccdd9086-99b6-590f-9f1d-01f13c0d6c46', 'Mole Concept', 'Core concepts and principles of Mole Concept in Unit 7 (Atoms and Molecules).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('cc29b9d8-39ce-5ee7-849b-eb20792f3618', '89997c21-903f-5c04-b147-df41e8683799', '10_SCI_07_03', 'Avogadro''s Hypothesis', 'topic-10_SCI_07_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('9c7bc913-1ce5-50e7-8d14-be83cbf328e5', 'cc29b9d8-39ce-5ee7-849b-eb20792f3618', 'Avogadro''s Hypothesis', 'Core concepts and principles of Avogadro''s Hypothesis in Unit 7 (Atoms and Molecules).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('845b0f0a-44b2-568d-9ef8-727243a899d9', '89997c21-903f-5c04-b147-df41e8683799', '10_SCI_07_04', 'Molar Volume', 'topic-10_SCI_07_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('ca6eadbc-e798-5928-96bc-07a8115e996c', '845b0f0a-44b2-568d-9ef8-727243a899d9', 'Molar Volume', 'Core concepts and principles of Molar Volume in Unit 7 (Atoms and Molecules).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('7a807e18-0a9d-5dc3-9ebc-07d89507d5dc', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 8, 'Periodic Classification of Elements', 'unit-8')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('ef467c7e-7f77-5c2d-a6de-8d7a08a8c02d', '7a807e18-0a9d-5dc3-9ebc-07d89507d5dc', 8, 'Periodic Classification of Elements', 'chapter-8', 99, 112)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('e39add5c-d813-5978-92b0-f059103b73c9', 'ef467c7e-7f77-5c2d-a6de-8d7a08a8c02d', '10_SCI_08_01', 'Modern Periodic Table', 'topic-10_SCI_08_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('e28d5133-7ae6-520c-9f81-282ca3489850', 'e39add5c-d813-5978-92b0-f059103b73c9', 'Modern Periodic Table', 'Core concepts and principles of Modern Periodic Table in Unit 8 (Periodic Classification of Elements).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('25e6263f-18cc-5067-9964-b303dcb0a603', 'ef467c7e-7f77-5c2d-a6de-8d7a08a8c02d', '10_SCI_08_02', 'Periodic Trends in Properties', 'topic-10_SCI_08_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('27ec19ca-da81-5c08-966f-2a59863fb8cb', '25e6263f-18cc-5067-9964-b303dcb0a603', 'Periodic Trends in Properties', 'Core concepts and principles of Periodic Trends in Properties in Unit 8 (Periodic Classification of Elements).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('dfcb0125-b76f-59c4-9ad6-b5457f97b2d3', 'ef467c7e-7f77-5c2d-a6de-8d7a08a8c02d', '10_SCI_08_03', 'Metallurgy', 'topic-10_SCI_08_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('2b09d69a-e2e2-5d7a-9367-d1b651b47910', 'dfcb0125-b76f-59c4-9ad6-b5457f97b2d3', 'Metallurgy', 'Core concepts and principles of Metallurgy in Unit 8 (Periodic Classification of Elements).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('9ad15103-a054-5e6d-9f6c-b89ef61fafb1', 'ef467c7e-7f77-5c2d-a6de-8d7a08a8c02d', '10_SCI_08_04', 'Alloys', 'topic-10_SCI_08_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('d00247b6-ac68-55d1-a515-e06b45e64001', '9ad15103-a054-5e6d-9f6c-b89ef61fafb1', 'Alloys', 'Core concepts and principles of Alloys in Unit 8 (Periodic Classification of Elements).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('96024fb7-4098-53e6-9fc6-0cd8932c2dcf', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 9, 'Solutions', 'unit-9')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('a74901f0-5e78-51af-bf0f-d7523a702e7f', '96024fb7-4098-53e6-9fc6-0cd8932c2dcf', 9, 'Solutions', 'chapter-9', 113, 126)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('895c68d0-1d2a-5a8e-8332-d6c853a879f4', 'a74901f0-5e78-51af-bf0f-d7523a702e7f', '10_SCI_09_01', 'Types of Solutions', 'topic-10_SCI_09_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('516df43a-b29b-5c48-8e5e-54e6d7500212', '895c68d0-1d2a-5a8e-8332-d6c853a879f4', 'Types of Solutions', 'Core concepts and principles of Types of Solutions in Unit 9 (Solutions).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('7f8037fd-1a51-56dc-a591-b53743a905a4', 'a74901f0-5e78-51af-bf0f-d7523a702e7f', '10_SCI_09_02', 'Solubility and Factors Affecting Solubility', 'topic-10_SCI_09_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('2cf06895-3b85-571a-b969-f321926da9ef', '7f8037fd-1a51-56dc-a591-b53743a905a4', 'Solubility and Factors Affecting Solubility', 'Core concepts and principles of Solubility and Factors Affecting Solubility in Unit 9 (Solutions).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('24b78a82-1344-596a-82e9-aa68b06cadba', 'a74901f0-5e78-51af-bf0f-d7523a702e7f', '10_SCI_09_03', 'Hydrated Salts', 'topic-10_SCI_09_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('5b4310db-73ad-5102-8d8e-2b3e47e9cabc', '24b78a82-1344-596a-82e9-aa68b06cadba', 'Hydrated Salts', 'Core concepts and principles of Hydrated Salts in Unit 9 (Solutions).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('16bc4c4d-50e6-5488-b125-bace097c843c', 'a74901f0-5e78-51af-bf0f-d7523a702e7f', '10_SCI_09_04', 'Hygroscopic and Deliquescent Substances', 'topic-10_SCI_09_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('414efe88-a563-5e39-8aad-0ebdaebbcb49', '16bc4c4d-50e6-5488-b125-bace097c843c', 'Hygroscopic and Deliquescent Substances', 'Core concepts and principles of Hygroscopic and Deliquescent Substances in Unit 9 (Solutions).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('94e7b715-3175-5572-b3d4-22b8f218cd46', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 10, 'Types of Chemical Reactions', 'unit-10')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('1485e02c-d78b-51b5-ade9-d4b84552f1b9', '94e7b715-3175-5572-b3d4-22b8f218cd46', 10, 'Types of Chemical Reactions', 'chapter-10', 127, 140)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('f9798b9c-f6ff-5306-8f18-bd96072e28a1', '1485e02c-d78b-51b5-ade9-d4b84552f1b9', '10_SCI_10_01', 'Combination and Decomposition', 'topic-10_SCI_10_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('b5ba13a1-ef08-5ae1-b016-56699352bd52', 'f9798b9c-f6ff-5306-8f18-bd96072e28a1', 'Combination and Decomposition', 'Core concepts and principles of Combination and Decomposition in Unit 10 (Types of Chemical Reactions).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('c5f86bdf-b0bf-50c8-8132-5360ce1905c4', '1485e02c-d78b-51b5-ade9-d4b84552f1b9', '10_SCI_10_02', 'Single and Double Displacement', 'topic-10_SCI_10_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('226b40e4-e23f-58de-97cc-00aef842ab43', 'c5f86bdf-b0bf-50c8-8132-5360ce1905c4', 'Single and Double Displacement', 'Core concepts and principles of Single and Double Displacement in Unit 10 (Types of Chemical Reactions).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('29863474-a231-5e2d-ba9d-4690057970b2', '1485e02c-d78b-51b5-ade9-d4b84552f1b9', '10_SCI_10_03', 'Rate of Reaction', 'topic-10_SCI_10_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('3893afb5-c73e-5537-85c2-2542973042c1', '29863474-a231-5e2d-ba9d-4690057970b2', 'Rate of Reaction', 'Core concepts and principles of Rate of Reaction in Unit 10 (Types of Chemical Reactions).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('2bbba735-9cfa-56e4-9897-ffe60a38b6e4', '1485e02c-d78b-51b5-ade9-d4b84552f1b9', '10_SCI_10_04', 'pH Scale & Calculations', 'topic-10_SCI_10_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('aac613b7-d916-55b3-b6ce-c81f4df2e192', '2bbba735-9cfa-56e4-9897-ffe60a38b6e4', 'pH Scale & Calculations', 'Core concepts and principles of pH Scale & Calculations in Unit 10 (Types of Chemical Reactions).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('5858bf4e-7136-5f36-b778-29a525e524b3', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 11, 'Carbon and its Compounds', 'unit-11')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('aec6825a-0ab2-51f2-acbc-c3880fc2bfe0', '5858bf4e-7136-5f36-b778-29a525e524b3', 11, 'Carbon and its Compounds', 'chapter-11', 141, 154)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('4c22d789-dde3-5b2b-8714-424a185041a3', 'aec6825a-0ab2-51f2-acbc-c3880fc2bfe0', '10_SCI_11_01', 'Hydrocarbons', 'topic-10_SCI_11_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('0363b3f1-efae-59ed-b6fa-a32a444632f3', '4c22d789-dde3-5b2b-8714-424a185041a3', 'Hydrocarbons', 'Core concepts and principles of Hydrocarbons in Unit 11 (Carbon and its Compounds).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ae74f66a-bb61-5854-affe-e38a97dce1cc', 'aec6825a-0ab2-51f2-acbc-c3880fc2bfe0', '10_SCI_11_02', 'Functional Groups', 'topic-10_SCI_11_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('b048e1ae-edf4-5e65-a7e1-ad18d4f501e1', 'ae74f66a-bb61-5854-affe-e38a97dce1cc', 'Functional Groups', 'Core concepts and principles of Functional Groups in Unit 11 (Carbon and its Compounds).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('b9b17d46-0151-56b9-90af-99815acd4fd3', 'aec6825a-0ab2-51f2-acbc-c3880fc2bfe0', '10_SCI_11_03', 'Nomenclature of Organic Compounds', 'topic-10_SCI_11_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('b6324afd-c21c-5fa0-8421-1ff80c898a81', 'b9b17d46-0151-56b9-90af-99815acd4fd3', 'Nomenclature of Organic Compounds', 'Core concepts and principles of Nomenclature of Organic Compounds in Unit 11 (Carbon and its Compounds).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('22ee60c5-174b-5c6d-9654-9fed437f1a35', 'aec6825a-0ab2-51f2-acbc-c3880fc2bfe0', '10_SCI_11_04', 'Ethanol and Ethanoic Acid', 'topic-10_SCI_11_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('6dbb1df4-3d22-58bc-b781-03e76b1335c1', '22ee60c5-174b-5c6d-9654-9fed437f1a35', 'Ethanol and Ethanoic Acid', 'Core concepts and principles of Ethanol and Ethanoic Acid in Unit 11 (Carbon and its Compounds).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('2b2c536c-7ec0-5f64-8e73-cf1e9f70bc65', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 12, 'Plant Anatomy and Plant Physiology', 'unit-12')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('8636690b-8ebe-5d3a-927d-d1c1a7056bae', '2b2c536c-7ec0-5f64-8e73-cf1e9f70bc65', 12, 'Plant Anatomy and Plant Physiology', 'chapter-12', 155, 168)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('2857ff38-16c2-5b5f-b9be-71c0d7bd9360', '8636690b-8ebe-5d3a-927d-d1c1a7056bae', '10_SCI_12_01', 'Tissue Systems', 'topic-10_SCI_12_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('156d69a0-a170-5eb2-a9c8-cf54d5fd8905', '2857ff38-16c2-5b5f-b9be-71c0d7bd9360', 'Tissue Systems', 'Core concepts and principles of Tissue Systems in Unit 12 (Plant Anatomy and Plant Physiology).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('2e2a9244-c820-5c4f-b79a-f976f08de9bd', '8636690b-8ebe-5d3a-927d-d1c1a7056bae', '10_SCI_12_02', 'Anatomy of Dicot and Monocot Root, Stem, Leaf', 'topic-10_SCI_12_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('5a2cf785-06b8-54a1-b4e1-6501ce6f8c68', '2e2a9244-c820-5c4f-b79a-f976f08de9bd', 'Anatomy of Dicot and Monocot Root, Stem, Leaf', 'Core concepts and principles of Anatomy of Dicot and Monocot Root, Stem, Leaf in Unit 12 (Plant Anatomy and Plant Physiology).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('050d7d13-2b5b-598c-b46b-324ea528730b', '8636690b-8ebe-5d3a-927d-d1c1a7056bae', '10_SCI_12_03', 'Plastids', 'topic-10_SCI_12_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('0cc16c48-6d90-5183-b228-cf1acbead9d4', '050d7d13-2b5b-598c-b46b-324ea528730b', 'Plastids', 'Core concepts and principles of Plastids in Unit 12 (Plant Anatomy and Plant Physiology).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('24158ccc-3dac-529b-b190-a1c6268c846b', '8636690b-8ebe-5d3a-927d-d1c1a7056bae', '10_SCI_12_04', 'Photosynthesis', 'topic-10_SCI_12_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('7f7db545-586c-5098-ae87-3778ae2df180', '24158ccc-3dac-529b-b190-a1c6268c846b', 'Photosynthesis', 'Core concepts and principles of Photosynthesis in Unit 12 (Plant Anatomy and Plant Physiology).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('dd2ee962-8422-57ce-a687-940ba3dc7ea2', '8636690b-8ebe-5d3a-927d-d1c1a7056bae', '10_SCI_12_05', 'Respiration', 'topic-10_SCI_12_05', 5)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('f6e9c217-bd51-58ae-923c-212e7996e206', 'dd2ee962-8422-57ce-a687-940ba3dc7ea2', 'Respiration', 'Core concepts and principles of Respiration in Unit 12 (Plant Anatomy and Plant Physiology).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('deacb34d-1a10-5656-9c9b-afb453b38937', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 13, 'Structural Organisation of Animals', 'unit-13')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('080058ad-8498-5847-97e0-5764ac3b3597', 'deacb34d-1a10-5656-9c9b-afb453b38937', 13, 'Structural Organisation of Animals', 'chapter-13', 169, 182)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ff606054-796e-5f55-801d-aab603a0330f', '080058ad-8498-5847-97e0-5764ac3b3597', '10_SCI_13_01', 'Indian Cattle Leech', 'topic-10_SCI_13_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('35e5fae1-0821-5719-bc24-8a4f58c82c03', 'ff606054-796e-5f55-801d-aab603a0330f', 'Indian Cattle Leech', 'Core concepts and principles of Indian Cattle Leech in Unit 13 (Structural Organisation of Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('b09d66df-3d8e-5f41-a0b7-8e14ab23b4a8', '080058ad-8498-5847-97e0-5764ac3b3597', '10_SCI_13_02', 'Morphology & Anatomy of Leech', 'topic-10_SCI_13_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('ee58bf22-f274-5561-9e4a-3396bddba1d4', 'b09d66df-3d8e-5f41-a0b7-8e14ab23b4a8', 'Morphology & Anatomy of Leech', 'Core concepts and principles of Morphology & Anatomy of Leech in Unit 13 (Structural Organisation of Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('88e4718c-f77b-5746-bceb-8b47a0b434e0', '080058ad-8498-5847-97e0-5764ac3b3597', '10_SCI_13_03', 'Digestive and Circulatory Systems', 'topic-10_SCI_13_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('c9c078be-6722-5b82-b649-69ef27d4a8cc', '88e4718c-f77b-5746-bceb-8b47a0b434e0', 'Digestive and Circulatory Systems', 'Core concepts and principles of Digestive and Circulatory Systems in Unit 13 (Structural Organisation of Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('f547b246-d8f3-5af0-b843-d064d70b772a', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 14, 'Transportation in Plants and Circulation in Animals', 'unit-14')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('a00b3b00-8f0d-5eb9-a183-6907ebc08870', 'f547b246-d8f3-5af0-b843-d064d70b772a', 14, 'Transportation in Plants and Circulation in Animals', 'chapter-14', 183, 196)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('7e64f57a-1123-5b46-a39f-3352ff8051c5', 'a00b3b00-8f0d-5eb9-a183-6907ebc08870', '10_SCI_14_01', 'Means of Transport', 'topic-10_SCI_14_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('f380e202-2fa9-5657-bf3a-a8cbee089aec', '7e64f57a-1123-5b46-a39f-3352ff8051c5', 'Means of Transport', 'Core concepts and principles of Means of Transport in Unit 14 (Transportation in Plants and Circulation in Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('525e40e7-ec99-5f56-b3cd-0124391d6df5', 'a00b3b00-8f0d-5eb9-a183-6907ebc08870', '10_SCI_14_02', 'Ascent of Sap', 'topic-10_SCI_14_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('b8cb93e2-5f47-57ea-8913-be38f1af5ad3', '525e40e7-ec99-5f56-b3cd-0124391d6df5', 'Ascent of Sap', 'Core concepts and principles of Ascent of Sap in Unit 14 (Transportation in Plants and Circulation in Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('04405fb2-c08c-5e64-9bed-156090c7d69f', 'a00b3b00-8f0d-5eb9-a183-6907ebc08870', '10_SCI_14_03', 'Blood Components', 'topic-10_SCI_14_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('f33b4ff0-e609-5957-9f2e-f74d68ca447b', '04405fb2-c08c-5e64-9bed-156090c7d69f', 'Blood Components', 'Core concepts and principles of Blood Components in Unit 14 (Transportation in Plants and Circulation in Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('f7fdfb0a-0fc8-5e99-a726-54bbdffa5b99', 'a00b3b00-8f0d-5eb9-a183-6907ebc08870', '10_SCI_14_04', 'Structure of Human Heart', 'topic-10_SCI_14_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('14cb4bfb-3143-5a56-962e-5ae7e316d87f', 'f7fdfb0a-0fc8-5e99-a726-54bbdffa5b99', 'Structure of Human Heart', 'Core concepts and principles of Structure of Human Heart in Unit 14 (Transportation in Plants and Circulation in Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('e5b84b16-852f-5393-b374-223d3c3f29a6', 'a00b3b00-8f0d-5eb9-a183-6907ebc08870', '10_SCI_14_05', 'Blood Pressure', 'topic-10_SCI_14_05', 5)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('2525cd09-9ac9-5fb3-b44d-221d294ed4f6', 'e5b84b16-852f-5393-b374-223d3c3f29a6', 'Blood Pressure', 'Core concepts and principles of Blood Pressure in Unit 14 (Transportation in Plants and Circulation in Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('db5b64fc-0acb-5be4-93ae-f07e33a4e301', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 15, 'Nervous System', 'unit-15')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('e75b39e0-96af-577c-a364-60ae9c7b1271', 'db5b64fc-0acb-5be4-93ae-f07e33a4e301', 15, 'Nervous System', 'chapter-15', 197, 210)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('2e04a9e2-8ad6-54fe-be06-f221f5d1990a', 'e75b39e0-96af-577c-a364-60ae9c7b1271', '10_SCI_15_01', 'Structure of Neuron', 'topic-10_SCI_15_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('69f8f579-7633-5411-af81-13600889e951', '2e04a9e2-8ad6-54fe-be06-f221f5d1990a', 'Structure of Neuron', 'Core concepts and principles of Structure of Neuron in Unit 15 (Nervous System).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('c7995f24-d92b-5bc3-a4dc-73593d5beb63', 'e75b39e0-96af-577c-a364-60ae9c7b1271', '10_SCI_15_02', 'Central Nervous System (Brain & Spinal Cord)', 'topic-10_SCI_15_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('7533c66f-a8d9-54bc-9276-c118e5c4a9aa', 'c7995f24-d92b-5bc3-a4dc-73593d5beb63', 'Central Nervous System (Brain & Spinal Cord)', 'Core concepts and principles of Central Nervous System (Brain & Spinal Cord) in Unit 15 (Nervous System).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('4430357d-f0ba-5f00-af57-32ef4a46498b', 'e75b39e0-96af-577c-a364-60ae9c7b1271', '10_SCI_15_03', 'Reflex Action', 'topic-10_SCI_15_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('1f65ccce-56ff-501a-a58b-63a4fdb04e8c', '4430357d-f0ba-5f00-af57-32ef4a46498b', 'Reflex Action', 'Core concepts and principles of Reflex Action in Unit 15 (Nervous System).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('a9e25d82-f71a-5c8f-a48f-82ab8fc6546f', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 16, 'Plant and Animal Hormones', 'unit-16')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('6b64c117-d545-5bc9-9bc2-872827966b3c', 'a9e25d82-f71a-5c8f-a48f-82ab8fc6546f', 16, 'Plant and Animal Hormones', 'chapter-16', 211, 224)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('7e981927-3950-5fce-8cd3-f23b6b7668a5', '6b64c117-d545-5bc9-9bc2-872827966b3c', '10_SCI_16_01', 'Plant Hormones (Auxins, Gibberellins, Cytokinins)', 'topic-10_SCI_16_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('dac05d52-69a2-5687-85e6-1097d44d0f83', '7e981927-3950-5fce-8cd3-f23b6b7668a5', 'Plant Hormones (Auxins, Gibberellins, Cytokinins)', 'Core concepts and principles of Plant Hormones (Auxins, Gibberellins, Cytokinins) in Unit 16 (Plant and Animal Hormones).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('21981e32-01d2-5cb2-a5b8-b1416e95a17c', '6b64c117-d545-5bc9-9bc2-872827966b3c', '10_SCI_16_02', 'Endocrine Glands (Pituitary, Thyroid, Pancreas, Adrenal)', 'topic-10_SCI_16_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('f80c9cd5-0e78-5dcb-9e13-d46cf3f073e7', '21981e32-01d2-5cb2-a5b8-b1416e95a17c', 'Endocrine Glands (Pituitary, Thyroid, Pancreas, Adrenal)', 'Core concepts and principles of Endocrine Glands (Pituitary, Thyroid, Pancreas, Adrenal) in Unit 16 (Plant and Animal Hormones).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('e66ff35b-7067-5c42-a13d-285910dd5fc4', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 17, 'Reproduction in Plants and Animals', 'unit-17')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('73bef744-3c8a-5cfa-8c40-26119a064720', 'e66ff35b-7067-5c42-a13d-285910dd5fc4', 17, 'Reproduction in Plants and Animals', 'chapter-17', 225, 238)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('668323e9-56b0-558e-81f3-418090f30f09', '73bef744-3c8a-5cfa-8c40-26119a064720', '10_SCI_17_01', 'Vegetative and Sexual Reproduction in Plants', 'topic-10_SCI_17_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('42d0134e-0ab3-52bd-8a61-5dd42b00dd77', '668323e9-56b0-558e-81f3-418090f30f09', 'Vegetative and Sexual Reproduction in Plants', 'Core concepts and principles of Vegetative and Sexual Reproduction in Plants in Unit 17 (Reproduction in Plants and Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('9032b878-756c-5439-a136-ef1bd8501c6d', '73bef744-3c8a-5cfa-8c40-26119a064720', '10_SCI_17_02', 'Pollination and Fertilization', 'topic-10_SCI_17_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('3e53e9d3-488d-553c-b306-e00f087721aa', '9032b878-756c-5439-a136-ef1bd8501c6d', 'Pollination and Fertilization', 'Core concepts and principles of Pollination and Fertilization in Unit 17 (Reproduction in Plants and Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('657323b3-c7eb-5238-9714-b45c18a44852', '73bef744-3c8a-5cfa-8c40-26119a064720', '10_SCI_17_03', 'Human Reproductive System', 'topic-10_SCI_17_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('530e0303-169c-551a-9c71-874182f55b48', '657323b3-c7eb-5238-9714-b45c18a44852', 'Human Reproductive System', 'Core concepts and principles of Human Reproductive System in Unit 17 (Reproduction in Plants and Animals).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('e133d03a-53e2-59f4-8c4f-f25f6205fb49', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 18, 'Genetics', 'unit-18')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('de5e0b90-5f98-5b80-abbe-ed15af26e08a', 'e133d03a-53e2-59f4-8c4f-f25f6205fb49', 18, 'Genetics', 'chapter-18', 239, 252)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('70088dc9-e1bc-52d7-b518-c969847c5b8e', 'de5e0b90-5f98-5b80-abbe-ed15af26e08a', '10_SCI_18_01', 'Mendel''s Laws of Inheritance', 'topic-10_SCI_18_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('fc512be0-72d4-5a55-bdcf-a2a4702641a8', '70088dc9-e1bc-52d7-b518-c969847c5b8e', 'Mendel''s Laws of Inheritance', 'Core concepts and principles of Mendel''s Laws of Inheritance in Unit 18 (Genetics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('02d4c2f2-147c-5a5e-ad03-2830cd9f56d7', 'de5e0b90-5f98-5b80-abbe-ed15af26e08a', '10_SCI_18_02', 'Monohybrid and Dihybrid Cross', 'topic-10_SCI_18_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('240acbb8-a054-5c2d-b8e0-55079691ad1f', '02d4c2f2-147c-5a5e-ad03-2830cd9f56d7', 'Monohybrid and Dihybrid Cross', 'Core concepts and principles of Monohybrid and Dihybrid Cross in Unit 18 (Genetics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('88e03209-65cf-51c3-9bce-63cc7fa669af', 'de5e0b90-5f98-5b80-abbe-ed15af26e08a', '10_SCI_18_03', 'Structure of DNA & Chromosomes', 'topic-10_SCI_18_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('518bc399-f794-58b5-97a9-676397b886a7', '88e03209-65cf-51c3-9bce-63cc7fa669af', 'Structure of DNA & Chromosomes', 'Core concepts and principles of Structure of DNA & Chromosomes in Unit 18 (Genetics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('9405d2b2-e5d8-5909-9bc0-c8778c90ca78', 'de5e0b90-5f98-5b80-abbe-ed15af26e08a', '10_SCI_18_04', 'Mutation', 'topic-10_SCI_18_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('16e7c822-8914-53ff-89c7-ed5ccda10a07', '9405d2b2-e5d8-5909-9bc0-c8778c90ca78', 'Mutation', 'Core concepts and principles of Mutation in Unit 18 (Genetics).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('973d618f-f78b-5f06-aef5-626227245814', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 19, 'Origin and Evolution of Life', 'unit-19')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('a422e41a-77ba-5d15-b92b-25cc48c700c8', '973d618f-f78b-5f06-aef5-626227245814', 19, 'Origin and Evolution of Life', 'chapter-19', 253, 266)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('b8011f68-b9a7-552c-ac87-030d5c0db5f4', 'a422e41a-77ba-5d15-b92b-25cc48c700c8', '10_SCI_19_01', 'Theories of Evolution (Lamarckism, Darwinism)', 'topic-10_SCI_19_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('d47792ba-7d1c-552f-bd95-c6a5e8a76446', 'b8011f68-b9a7-552c-ac87-030d5c0db5f4', 'Theories of Evolution (Lamarckism, Darwinism)', 'Core concepts and principles of Theories of Evolution (Lamarckism, Darwinism) in Unit 19 (Origin and Evolution of Life).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('96e9c4c9-ad5e-5969-aa3f-aafaf9a5f55c', 'a422e41a-77ba-5d15-b92b-25cc48c700c8', '10_SCI_19_02', 'Evidence for Evolution', 'topic-10_SCI_19_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('79c00f8f-b852-5fcc-b34a-798f80ab6eb5', '96e9c4c9-ad5e-5969-aa3f-aafaf9a5f55c', 'Evidence for Evolution', 'Core concepts and principles of Evidence for Evolution in Unit 19 (Origin and Evolution of Life).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('231ab28a-8811-5eb3-ada0-0f36261f8881', 'a422e41a-77ba-5d15-b92b-25cc48c700c8', '10_SCI_19_03', 'Palaeontology', 'topic-10_SCI_19_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('bd76b2f2-12b9-5128-a959-597ae6c51380', '231ab28a-8811-5eb3-ada0-0f36261f8881', 'Palaeontology', 'Core concepts and principles of Palaeontology in Unit 19 (Origin and Evolution of Life).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('dfb0414f-6953-56e2-90bc-cdf2997abb33', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 20, 'Breeding and Biotechnology', 'unit-20')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('1a069d28-7bc2-5c86-a625-0a0c4191c517', 'dfb0414f-6953-56e2-90bc-cdf2997abb33', 20, 'Breeding and Biotechnology', 'chapter-20', 267, 280)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('a47a50f2-94f0-5e4e-b044-5eb07539cd87', '1a069d28-7bc2-5c86-a625-0a0c4191c517', '10_SCI_20_01', 'Plant Breeding Methods', 'topic-10_SCI_20_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('76c97e9a-5887-5833-9091-2f9b0cfbc474', 'a47a50f2-94f0-5e4e-b044-5eb07539cd87', 'Plant Breeding Methods', 'Core concepts and principles of Plant Breeding Methods in Unit 20 (Breeding and Biotechnology).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('e33d1ba0-2620-51fc-bbd4-492e8e2f6205', '1a069d28-7bc2-5c86-a625-0a0c4191c517', '10_SCI_20_02', 'Genetic Engineering & Recombinant DNA', 'topic-10_SCI_20_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('3d098f4d-17d7-5c6d-91b8-f71fb35d18a5', 'e33d1ba0-2620-51fc-bbd4-492e8e2f6205', 'Genetic Engineering & Recombinant DNA', 'Core concepts and principles of Genetic Engineering & Recombinant DNA in Unit 20 (Breeding and Biotechnology).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('4dd1c9d0-6cbb-5176-ba4b-0356aa89f542', '1a069d28-7bc2-5c86-a625-0a0c4191c517', '10_SCI_20_03', 'DNA Fingerprinting', 'topic-10_SCI_20_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('2718639c-5ed7-59e5-8297-a0a759f45fdb', '4dd1c9d0-6cbb-5176-ba4b-0356aa89f542', 'DNA Fingerprinting', 'Core concepts and principles of DNA Fingerprinting in Unit 20 (Breeding and Biotechnology).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('f4e239c0-fc35-5c59-893b-420e63893d2e', '1a069d28-7bc2-5c86-a625-0a0c4191c517', '10_SCI_20_04', 'Stem Cells', 'topic-10_SCI_20_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('1812d60f-92c8-522c-80f8-3c60d84a1384', 'f4e239c0-fc35-5c59-893b-420e63893d2e', 'Stem Cells', 'Core concepts and principles of Stem Cells in Unit 20 (Breeding and Biotechnology).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('497a7fd0-b008-506c-9a2e-2a38bc501dab', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 21, 'Health and Diseases', 'unit-21')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('cbef3ecc-daab-59e9-af9d-eb60d79e5501', '497a7fd0-b008-506c-9a2e-2a38bc501dab', 21, 'Health and Diseases', 'chapter-21', 281, 294)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ec89467d-b48b-58e2-8d39-cdbabd3a258b', 'cbef3ecc-daab-59e9-af9d-eb60d79e5501', '10_SCI_21_01', 'Non-Communicable Diseases (Diabetes, Cancer, Heart Disease)', 'topic-10_SCI_21_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('9ba75302-a382-5857-b555-14836341004b', 'ec89467d-b48b-58e2-8d39-cdbabd3a258b', 'Non-Communicable Diseases (Diabetes, Cancer, Heart Disease)', 'Core concepts and principles of Non-Communicable Diseases (Diabetes, Cancer, Heart Disease) in Unit 21 (Health and Diseases).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('9a56f9f2-4b13-5125-b9d8-37c6620d656f', 'cbef3ecc-daab-59e9-af9d-eb60d79e5501', '10_SCI_21_02', 'AIDS and Transmission', 'topic-10_SCI_21_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('7488a4f5-e9e4-5fb0-a1b0-4b6d6897b498', '9a56f9f2-4b13-5125-b9d8-37c6620d656f', 'AIDS and Transmission', 'Core concepts and principles of AIDS and Transmission in Unit 21 (Health and Diseases).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('a0618bf1-33b1-52e7-a20e-8970be665959', 'cbef3ecc-daab-59e9-af9d-eb60d79e5501', '10_SCI_21_03', 'Drug and Alcohol Abuse', 'topic-10_SCI_21_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('dbb8dfff-5b82-5116-a162-26e36263ead2', 'a0618bf1-33b1-52e7-a20e-8970be665959', 'Drug and Alcohol Abuse', 'Core concepts and principles of Drug and Alcohol Abuse in Unit 21 (Health and Diseases).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('794d0f58-316d-50a9-9c2d-063c980ce785', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 22, 'Environmental Management', 'unit-22')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('c15ed9be-45ad-552d-a4f1-7148e4194c9a', '794d0f58-316d-50a9-9c2d-063c980ce785', 22, 'Environmental Management', 'chapter-22', 295, 308)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('0c0cba0b-46d5-5708-bfee-14f4ed736209', 'c15ed9be-45ad-552d-a4f1-7148e4194c9a', '10_SCI_22_01', 'Conservation of Forests and Wildlife', 'topic-10_SCI_22_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('ed84f923-67c4-59f2-9e33-2ac386b1f6d2', '0c0cba0b-46d5-5708-bfee-14f4ed736209', 'Conservation of Forests and Wildlife', 'Core concepts and principles of Conservation of Forests and Wildlife in Unit 22 (Environmental Management).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('be29f7f9-da30-5e95-82c2-f70ab88afd6e', 'c15ed9be-45ad-552d-a4f1-7148e4194c9a', '10_SCI_22_02', 'Fossil Fuels (Coal & Petroleum)', 'topic-10_SCI_22_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('2240b25d-fe93-5b80-8dff-6ff0b83cc955', 'be29f7f9-da30-5e95-82c2-f70ab88afd6e', 'Fossil Fuels (Coal & Petroleum)', 'Core concepts and principles of Fossil Fuels (Coal & Petroleum) in Unit 22 (Environmental Management).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('3a8836ac-21a3-5556-ba89-057acdd4a9df', 'c15ed9be-45ad-552d-a4f1-7148e4194c9a', '10_SCI_22_03', 'Non-Conventional Energy Sources', 'topic-10_SCI_22_03', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('e2aaaa8b-736e-581e-97d2-843dc0f1307d', '3a8836ac-21a3-5556-ba89-057acdd4a9df', 'Non-Conventional Energy Sources', 'Core concepts and principles of Non-Conventional Energy Sources in Unit 22 (Environmental Management).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('5d8d0397-df82-5624-9346-18937f9ed06f', 'c15ed9be-45ad-552d-a4f1-7148e4194c9a', '10_SCI_22_04', 'Solid Waste Management', 'topic-10_SCI_22_04', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('1b3a2b27-a6cb-5bfa-9c4d-951743961ad6', '5d8d0397-df82-5624-9346-18937f9ed06f', 'Solid Waste Management', 'Core concepts and principles of Solid Waste Management in Unit 22 (Environmental Management).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('cf12ef3c-0fcd-599c-8ada-6013cd3a7a2b', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 23, 'Visual Communication', 'unit-23')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('025c036d-8665-5fca-a3e4-205aa3e07633', 'cf12ef3c-0fcd-599c-8ada-6013cd3a7a2b', 23, 'Visual Communication', 'chapter-23', 309, 322)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('7081f306-9d82-5e36-9b63-02dee0540f98', '025c036d-8665-5fca-a3e4-205aa3e07633', '10_SCI_23_01', 'Basics of Scratch Software', 'topic-10_SCI_23_01', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('35b06e5a-412a-52df-b08a-9010b34d43ff', '7081f306-9d82-5e36-9b63-02dee0540f98', 'Basics of Scratch Software', 'Core concepts and principles of Basics of Scratch Software in Unit 23 (Visual Communication).', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('6bf0a60b-665d-5413-b6c3-0283110d2ed7', '025c036d-8665-5fca-a3e4-205aa3e07633', '10_SCI_23_02', 'Creating Animations and Games', 'topic-10_SCI_23_02', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('3ff42453-15a6-5b6f-a28b-a36eba46e4b7', '6bf0a60b-665d-5413-b6c3-0283110d2ed7', 'Creating Animations and Games', 'Core concepts and principles of Creating Animations and Games in Unit 23 (Visual Communication).', 1)
ON CONFLICT (id) DO NOTHING;

COMMIT;