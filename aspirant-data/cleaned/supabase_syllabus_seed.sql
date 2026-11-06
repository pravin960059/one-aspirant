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


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('c882ca58-16aa-5e80-820c-7977343ba71c', 'f3d76f17-87ca-51de-8f11-ab0f6cfaf8eb', 'Inertia', 'The inherent property of a body to resist any change in its state of rest or the state of uniform motion, unless it is influenced upon by an external unbalanced force, is known as ‘inertia’.', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('35a61d7a-5bf2-522a-af24-620b264050be', 'f3d76f17-87ca-51de-8f11-ab0f6cfaf8eb', 'Types of Inertia', '', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('d35d77c7-0c31-5f64-9c3b-91651ca50343', 'f3d76f17-87ca-51de-8f11-ab0f6cfaf8eb', 'Inertia of rest', 'The resistance of a body to change its state of rest.', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('062cad1b-acfa-5e56-9a82-8f4d90c27669', 'f3d76f17-87ca-51de-8f11-ab0f6cfaf8eb', 'Inertia of motion', 'The resistance of a body to change its state of motion.', 4)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('3669316d-0c81-5033-95ae-7b2320c4a08f', 'f3d76f17-87ca-51de-8f11-ab0f6cfaf8eb', 'Inertia of direction', 'The resistance of a body to change its direction of motion.', 5)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('3970b84b-80fc-5467-877c-6747846989f7', 'f3d76f17-87ca-51de-8f11-ab0f6cfaf8eb', 'Linear Momentum', 'The impact of a force is more if the velocity and the mass of the body are larger. The product of mass and velocity gives the magnitude of linear momentum. Formula: p = m * v. SI unit: kg m s^-1.', 6)
ON CONFLICT (id) DO NOTHING;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('d3ade22a-338c-5cc4-934a-0a3f3c2ac9cb', '1965c310-2778-516c-a572-76630e6cd309', '1.2', 'NEWTON''S LAWS OF MOTION', 'topic-1.2', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('602086a0-5c64-55ee-953d-3a04e3f96783', 'd3ade22a-338c-5cc4-934a-0a3f3c2ac9cb', 'Newton''s First Law', 'Every body continues to be in its state of rest or the state of uniform motion along a straight line unless it is acted upon by some external force. It gives the definition of force and inertia.', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('4e13d4e5-3eb7-57d7-8df9-9c1afc8aae08', 'd3ade22a-338c-5cc4-934a-0a3f3c2ac9cb', 'Newton''s Second Law of Motion', 'The force acting on a body is directly proportional to the rate of change of linear momentum: F = m * a. This law helps us to measure the magnitude of force, so it is also called the Law of Force.', 2)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('83de6d81-2083-5fc3-af6a-9a595d71608d', 'd3ade22a-338c-5cc4-934a-0a3f3c2ac9cb', 'Newton''s Third Law', 'For every action, there is an equal and opposite reaction: F_B = - F_A. Examples: Bird flight, bullet recoil from a gun, motion of rockets.', 3)
ON CONFLICT (id) DO NOTHING;


INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('5ef44f9c-da65-5e78-9361-eaad03b534dc', 'e1544d6d-badb-557d-bc2d-ca6fabde58d5', 2, 'OPTICS', 'unit-2')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('521fbbaa-3bee-5b84-ba42-4baac1f04be6', '5ef44f9c-da65-5e78-9361-eaad03b534dc', 2, 'OPTICS', 'chapter-2', 1, 1)
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;


INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', '521fbbaa-3bee-5b84-ba42-4baac1f04be6', '2.1', 'PROPERTIES OF LIGHT', 'topic-2.1', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('7273d1a6-78fa-522a-b890-d30cd861b53d', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'Refraction', 'When a ray of light travels from one transparent medium into another obliquely, the path of the light undergoes deviation. This phenomenon is called refraction of light.', 1)
ON CONFLICT (id) DO NOTHING;


INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('6fc5f65f-a7b2-5b35-ad22-15d0633e8e3b', 'ccdc0c9f-5083-5d5c-bcd0-e90b94be3d06', 'Snell''s Law', 'The ratio of the sine of the angle of incidence to the sine of the angle of refraction is equal to the ratio of refractive indices: sin(i) / sin(r) = mu2 / mu1.', 2)
ON CONFLICT (id) DO NOTHING;

COMMIT;