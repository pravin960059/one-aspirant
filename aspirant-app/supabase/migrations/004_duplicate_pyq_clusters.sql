--
-- SPRINT 8: Cross-Year Repeated PYQ Clusters & Vector Indexes
--
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS duplicate_cluster_id UUID;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS asked_count SMALLINT DEFAULT 1;
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS repeated_in TEXT[] DEFAULT '{}';

-- Update duplicate_cluster_id and repetition metadata
UPDATE public.questions SET duplicate_cluster_id = '71130b85-a499-56fa-80cb-30d367838b91', asked_count = 3, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 4 (2022)'] WHERE id = '26801dda-bc59-599b-a597-11df979d3810';
UPDATE public.questions SET duplicate_cluster_id = '71130b85-a499-56fa-80cb-30d367838b91', asked_count = 3, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 4 (2022)'] WHERE id = '71b2c019-f0e0-56fd-989a-3f925f7eb630';
UPDATE public.questions SET duplicate_cluster_id = '71130b85-a499-56fa-80cb-30d367838b91', asked_count = 3, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 4 (2022)'] WHERE id = 'bda902f0-dbb2-57e9-aa98-817c0f65cbbc';
UPDATE public.questions SET duplicate_cluster_id = '4c6f65c6-a862-5e55-928c-1d800413910d', asked_count = 2, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 4 (2022)'] WHERE id = '99964396-7a74-5925-b8cf-4aed4f367301';
UPDATE public.questions SET duplicate_cluster_id = '4c6f65c6-a862-5e55-928c-1d800413910d', asked_count = 2, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 4 (2022)'] WHERE id = '4e53fb03-5a2b-5860-ab8c-dc7eb36ab385';
UPDATE public.questions SET duplicate_cluster_id = 'fedaadb6-cd0f-5be0-b490-66e4ed1ac878', asked_count = 4, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 2/2A (2024)', 'TNPSC Group 1 (2024)'] WHERE id = 'a8ead18f-d569-56a2-846e-68c40786b977';
UPDATE public.questions SET duplicate_cluster_id = 'fedaadb6-cd0f-5be0-b490-66e4ed1ac878', asked_count = 4, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 2/2A (2024)', 'TNPSC Group 1 (2024)'] WHERE id = 'fd346d3e-940a-5a61-a445-f9a1c9b71ec9';
UPDATE public.questions SET duplicate_cluster_id = 'fedaadb6-cd0f-5be0-b490-66e4ed1ac878', asked_count = 4, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 2/2A (2024)', 'TNPSC Group 1 (2024)'] WHERE id = 'c3ebaee8-1413-57af-b570-8cacff26d00b';
UPDATE public.questions SET duplicate_cluster_id = 'fedaadb6-cd0f-5be0-b490-66e4ed1ac878', asked_count = 4, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 2/2A (2024)', 'TNPSC Group 1 (2024)'] WHERE id = '9db10223-32bf-5e7d-a1a0-79346f05bd94';
UPDATE public.questions SET duplicate_cluster_id = 'a6643d83-1e79-5958-8a8d-16a465f2c09b', asked_count = 2, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 4 (2022)'] WHERE id = '3e9f5d0e-b461-552b-9cb1-0cf6e5f64c2d';
UPDATE public.questions SET duplicate_cluster_id = 'a6643d83-1e79-5958-8a8d-16a465f2c09b', asked_count = 2, repeated_in = ARRAY['TNPSC Group 4 (2024)', 'TNPSC Group 4 (2022)'] WHERE id = 'c5f059cd-2bcd-5a91-8680-f0f05700bcc2';
UPDATE public.questions SET duplicate_cluster_id = 'c9039373-c828-5d82-b87f-025e0210fc51', asked_count = 2, repeated_in = ARRAY['TNPSC Group 4 (2022)', 'TNPSC Group 2/2A (2024)'] WHERE id = '6a32149e-e64c-56b9-8b9e-7657987ab546';
UPDATE public.questions SET duplicate_cluster_id = 'c9039373-c828-5d82-b87f-025e0210fc51', asked_count = 2, repeated_in = ARRAY['TNPSC Group 4 (2022)', 'TNPSC Group 2/2A (2024)'] WHERE id = '7269e047-7a6e-505f-b625-98e4d5fea53f';