-- ===================================================================
-- Aspirant Syllabus Hierarchy Seed: Standard 10 Science (English)
-- ===================================================================
BEGIN;


INSERT INTO standards (id, standard_number, name_en, name_ta)
VALUES ('625d27e9-3889-5063-8533-fe34ccc0706c', 10, 'Standard 10', 'வகுப்பு 10')
ON CONFLICT (standard_number) DO UPDATE SET name_en = EXCLUDED.name_en;


INSERT INTO subjects (id, standard_id, code, name_en, slug)
VALUES ('e1544d6d-badb-557d-bc2d-ca6fabde58d5', '625d27e9-3889-5063-8533-fe34ccc0706c', 'STD10_SCI', 'Science', 'standard-10-science')
ON CONFLICT (standard_id, code) DO UPDATE SET name_en = EXCLUDED.name_en;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('000f339e-acca-5034-92ca-8e1d7ec2267f', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 1, 'LAWS OF MOTION', 'unit-1')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('1965c310-2778-516c-a572-76630e6cd309', '000f339e-acca-5034-92ca-8e1d7ec2267f', 1, 'LAWS OF MOTION', 'chapter-1', 1, 1)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('f3d76f17-87ca-51de-8f11-ab0f6cfaf8eb', '1965c310-2778-516c-a572-76630e6cd309', '1.1', 'FORCE AND MOTION', 'topic-1.1', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('d3ade22a-338c-5cc4-934a-0a3f3c2ac9cb', '1965c310-2778-516c-a572-76630e6cd309', '1.2', 'NEWTON''S LAWS OF MOTION', 'topic-1.2', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', '1965c310-2778-516c-a572-76630e6cd309', '2.1', 'PROPERTIES OF LIGHT', 'topic-2.1', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('7273d1a6-78fa-522a-b890-d30cd861b53d', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'UNIT 1', 'LAWS OF MOTION', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('6fc5f65f-a7b2-5b35-ad22-15d0633e8e3b', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'Inertia of direction', 'The inherent property of a body to resist any change in its state of rest or the state of uniform motion, unless it is influenced upon by an external unbalanced force, is known as ‘inertia’. The resistance of a body to change its state of rest. The resistance of a body to change its state of motion. The resistance of a body to change its direction of motion.', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('d94ca7cf-3ff1-5f30-a0f5-541da4e06e02', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'Linear Momentum', 'The impact of a force is more if the velocity and the mass of the body are larger. The product of mass and velocity gives the magnitude of linear momentum. Formula: p = m * v. SI unit: kg m s^-1.', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('c5f7a913-d7f1-54c5-b1c5-362fb2a59d2a', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'Newton''s First Law', 'Every body continues to be in its state of rest or the state of uniform motion along a straight line unless it is acted upon by some external force. It gives the definition of force and inertia.', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('2e33ca51-80f5-5b4a-a03b-4de072bc85fd', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'Newton''s Second Law of Motion', 'The force acting on a body is directly proportional to the rate of change of linear momentum: F = m * a. This law helps us to measure the magnitude of force, so it is also called the Law of Force.', 5)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('a286d3e8-95d0-5589-9fe7-52442544e830', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'Newton''s Third Law', 'For every action, there is an equal and opposite reaction: F_B = - F_A. Examples: Bird flight, bullet recoil from a gun, motion of rockets.', 6)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('08cd5b9c-487c-57c0-94ff-84b5106f8fb4', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'UNIT 2', 'OPTICS', 7)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('89ae45ef-6386-558a-862c-b1a69e25a79d', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'Refraction', 'When a ray of light travels from one transparent medium into another obliquely, the path of the light undergoes deviation. This phenomenon is called refraction of light.', 8)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('6b4399f7-8a53-5bba-a895-c57b8f2e142b', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'Snell''s Law', 'The ratio of the sine of the angle of incidence to the sine of the angle of refraction is equal to the ratio of refractive indices: sin(i) / sin(r) = mu2 / mu1.', 9)
ON CONFLICT (id) DO NOTHING;

COMMIT;