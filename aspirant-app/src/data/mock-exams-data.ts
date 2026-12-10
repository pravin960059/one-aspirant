// ==============================================================================
// Aspirant Platform - Mock Exams Catalog & Initial Reports Data
// ==============================================================================

import { MockExamMeta, QuestionReport } from '@/types';

export const MOCK_EXAMS_CATALOG: MockExamMeta[] = [
  {
    id: 'tnpsc-g4-2024-full',
    exam_code: 'TNPSC_G4_2024',
    title_ta: 'TNPSC குரூப் 4 முழு மாதிரித் தேர்வு 1 (2024 அதிகாரப்பூர்வ முறை)',
    title_en: 'TNPSC Group 4 Full Mock Test 1 (2024 Official Pattern)',
    category: 'Full Mock',
    year: 2024,
    total_questions: 200,
    total_marks: 300,
    duration_minutes: 180,
    description_ta: 'பகுதி அ: பொதுத் தமிழ் (100 வினாக்கள்) + பகுதி ஆ: பொது அறிவு (75 வினாக்கள்) & திறனறிவு (25 வினாக்கள்). எதிர்மறை மதிப்பெண்கள் இல்லை. விடை தெரியவில்லை என்றால் "E" தெரிவு கட்டாயம்.',
    description_en: 'Part A: General Tamil (100 Qs) + Part B: General Studies (75 Qs) & Aptitude (25 Qs). Zero negative marking. Option E is mandatory for unanswered questions.',
    is_full_length: true,
    sections: [
      {
        id: 'sec-tamil-2024',
        name_ta: 'பகுதி அ: பொதுத் தமிழ் (இலக்கணம், இலக்கியம், அறிஞர்கள்)',
        name_en: 'Part A: General Tamil (Grammar, Literature, Scholars)',
        start_idx: 1,
        end_idx: 100,
        question_count: 100,
        marks_per_question: 1.5
      },
      {
        id: 'sec-gs-2024',
        name_ta: 'பகுதி ஆ: பொது அறிவு (அறிவியல், வரலாறு, புவியியல், ஆட்சியியல், பொருளாதாரம்)',
        name_en: 'Part B: General Studies (Science, History, Geography, Polity, Economy)',
        start_idx: 101,
        end_idx: 175,
        question_count: 75,
        marks_per_question: 1.5
      },
      {
        id: 'sec-apt-2024',
        name_ta: 'பகுதி ஆ: திறனறிவும் மனக்கணக்கும் (அலகு 10 - கணிதம் & பகுப்பாய்வு)',
        name_en: 'Part B: Aptitude & Mental Ability (Unit 10 - Math & Reasoning)',
        start_idx: 176,
        end_idx: 200,
        question_count: 25,
        marks_per_question: 1.5
      }
    ]
  },
  {
    id: 'tnpsc-g4-2022-full',
    exam_code: 'TNPSC_G4_2022',
    title_ta: 'TNPSC குரூப் 4 முழு மாதிரித் தேர்வு 2 (2022 அதிகாரப்பூர்வ முறை)',
    title_en: 'TNPSC Group 4 Full Mock Test 2 (2022 Official Pattern)',
    category: 'Full Mock',
    year: 2022,
    total_questions: 200,
    total_marks: 300,
    duration_minutes: 180,
    description_ta: '2022 ஆம் ஆண்டு நடைபெற்ற ஒருங்கிணைந்த குடிமைப் பணிகள் தேர்வு IV-ன் முழுமையான 200 வினாக்கள். அதிகாரப்பூர்வ விடைக்குறிப்பு மற்றும் தீர்வுடன்.',
    description_en: 'Complete 200 official questions from the 2022 Combined Civil Services Exam IV with verified answer keys and solutions.',
    is_full_length: true,
    sections: [
      {
        id: 'sec-tamil-2022',
        name_ta: 'பகுதி அ: பொதுத் தமிழ் (1-100 வினாக்கள்)',
        name_en: 'Part A: General Tamil (Q1 - Q100)',
        start_idx: 1,
        end_idx: 100,
        question_count: 100,
        marks_per_question: 1.5
      },
      {
        id: 'sec-gs-apt-2022',
        name_ta: 'பகுதி ஆ: பொது அறிவு & திறனறிவு (101-200 வினாக்கள்)',
        name_en: 'Part B: General Studies & Aptitude (Q101 - Q200)',
        start_idx: 101,
        end_idx: 200,
        question_count: 100,
        marks_per_question: 1.5
      }
    ]
  },
  {
    id: 'mini-gs-drill',
    exam_code: 'MINI_GS_DRILL',
    title_ta: 'பொது அறிவு விரைவு மாதிரித் தேர்வு (25 வினாக்கள் / 20 நிமிடங்கள்)',
    title_en: 'General Studies Speed Drill (25 Qs / 20 Mins)',
    category: 'Mini Drill',
    year: 2024,
    total_questions: 25,
    total_marks: 37.5,
    duration_minutes: 20,
    description_ta: 'இந்திய ஆட்சியியல், தேசிய இயக்கம், அறிவியல் மற்றும் புவியியல் முக்கிய வினாக்கள். அதிவேக பயிற்சிக்கு உகந்தது.',
    description_en: 'High-yield General Studies questions covering Indian Polity, INM, Science, and Geography.',
    is_full_length: false,
    sections: [
      {
        id: 'sec-mini-gs',
        name_ta: 'பொது அறிவு விரைவுப் பகுதி',
        name_en: 'General Studies Sprint Section',
        start_idx: 1,
        end_idx: 25,
        question_count: 25,
        marks_per_question: 1.5
      }
    ]
  },
  {
    id: 'mini-aptitude-sprint',
    exam_code: 'MINI_APT_SPRINT',
    title_ta: 'அலகு 10 கணிதம் & பகுப்பாய்வு சுருக்குவழி தேர்வு (25 வினாக்கள்)',
    title_en: 'Unit 10 Aptitude & Mental Ability Sprint (25 Qs / 20 Mins)',
    category: 'Mini Drill',
    year: 2024,
    total_questions: 25,
    total_marks: 37.5,
    duration_minutes: 20,
    description_ta: 'சுருக்குதல், கூட்டு வட்டி, தனி வட்டி, காலம் மற்றும் வேலை, மீ.பொ.வ மற்றும் அளவியல் குறுக்குவழி வினாக்கள்.',
    description_en: 'Arithmetic, Mensuration, Compound Interest, Time & Work shortcuts and reasoning logic.',
    is_full_length: false,
    sections: [
      {
        id: 'sec-mini-apt',
        name_ta: 'திறனறிவும் மனக்கணக்கும்',
        name_en: 'Aptitude & Mental Ability',
        start_idx: 1,
        end_idx: 25,
        question_count: 25,
        marks_per_question: 1.5
      }
    ]
  },
  {
    id: 'general-tamil-booster',
    exam_code: 'TAMIL_BOOSTER_50',
    title_ta: 'பொதுத் தமிழ் 50 வினாக்கள் ஊக்கத் தேர்வு (இலக்கணம் & இலக்கியம்)',
    title_en: 'General Tamil 50-Question Booster (Grammar & Literature)',
    category: 'Subject Booster',
    year: 2024,
    total_questions: 50,
    total_marks: 75,
    duration_minutes: 45,
    description_ta: '100-க்கு 100 மதிப்பெண் பெற உதவும் இலக்கண விதிகள், திருக்குறள் மற்றும் தமிழ் அறிஞர்கள் தேர்வு.',
    description_en: 'Comprehensive test to master 100/100 in General Tamil covering Ilakkanam, Thirukkural, and Tamil literature.',
    is_full_length: false,
    sections: [
      {
        id: 'sec-tamil-booster',
        name_ta: 'பொதுத் தமிழ் முழுப் பகுதி',
        name_en: 'General Tamil Comprehensive Section',
        start_idx: 1,
        end_idx: 50,
        question_count: 50,
        marks_per_question: 1.5
      }
    ]
  }
];

export const INITIAL_QUESTION_REPORTS: QuestionReport[] = [
  {
    id: 'rep_101',
    question_id: '2bb87738-628e-52d3-80a6-369326a218d7',
    question_number: 1,
    exam_id: 'TNPSC_G4_2024',
    exam_name: 'TNPSC Group 4 (2024)',
    issue_type: 'typo',
    description: 'வேர்ச்சொல் வினா விளக்கத்தில் ஒரு சிறிய எழுத்துப் பிழை உள்ளது (வினைமுற்று விளக்கம்).',
    reporter_name: 'Anbarasan M (Madurai)',
    status: 'pending',
    created_at: new Date(Date.now() - 3600000 * 4).toISOString()
  },
  {
    id: 'rep_102',
    question_id: 'q_g4_2024_174',
    question_number: 174,
    exam_id: 'TNPSC_G4_2024',
    exam_name: 'TNPSC Group 4 (2024)',
    issue_type: 'missing_diagram',
    description: 'Diagram for Venn diagram problem took 3 seconds to render on slow 3G connection.',
    reporter_name: 'Priya K (Coimbatore)',
    status: 'pending',
    created_at: new Date(Date.now() - 3600000 * 18).toISOString()
  },
  {
    id: 'rep_103',
    question_id: 'TNPSC_G4_2022_0012',
    question_number: 12,
    exam_id: 'TNPSC_G4_2022',
    exam_name: 'TNPSC Group 4 (2022)',
    issue_type: 'bad_formula',
    description: 'LaTeX formula was using single dollar instead of double dollar for block equation.',
    reporter_name: 'Venkatesh R (Trichy)',
    status: 'pending',
    created_at: new Date(Date.now() - 3600000 * 28).toISOString()
  },
  {
    id: 'rep_104',
    question_id: 'q_g4_2024_140',
    question_number: 140,
    exam_id: 'TNPSC_G4_2024',
    exam_name: 'TNPSC Group 4 (2024)',
    issue_type: 'incorrect_key',
    description: 'Official final key was updated by TNPSC from Option B to Option C in revised bulletin.',
    reporter_name: 'Suresh Kumar (Chennai)',
    status: 'resolved',
    created_at: new Date(Date.now() - 3600000 * 72).toISOString(),
    resolved_at: new Date(Date.now() - 3600000 * 20).toISOString()
  }
];

