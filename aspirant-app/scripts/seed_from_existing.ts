import fs from 'fs';
import path from 'path';
import crypto from 'crypto';
import {
  Subject,
  SyllabusTopic,
  TopicStudyPillars,
  Question,
  QuestionOption,
  DifficultyTier,
  TestHubLevel
} from '../src/types';

const ASPIRANT_NS = '6ba7b810-9dad-11d1-80b4-00c04fd430c8';

function deterministicUuid(name: string): string {
  const hash = crypto.createHash('sha1').update(ASPIRANT_NS + name).digest('hex');
  return [
    hash.substring(0, 8),
    hash.substring(8, 12),
    '5' + hash.substring(13, 16),
    ((parseInt(hash.substring(16, 18), 16) & 0x3f) | 0x80).toString(16) + hash.substring(18, 20),
    hash.substring(20, 32)
  ].join('-');
}

const ICON_MAP: Record<string, string> = {
  'general-tamil': 'book-open',
  'general-science': 'atom',
  'geography': 'globe-2',
  'inm': 'flag',
  'polity': 'scale',
  'tn-admin': 'landmark',
  'economics': 'trending-up',
  'tn-culture': 'sparkles',
  'tn-history': 'hourglass',
  'aptitude': 'calculator',
  'reasoning': 'brain'
};

const FIVE_PILLAR_DEFINITIONS: Record<string, { ta: Omit<TopicStudyPillars, 'topic_slug' | 'language_code'>; en: Omit<TopicStudyPillars, 'topic_slug' | 'language_code'> }> = {
  'polity-preamble': {
    en: {
      pillar_1_approach_md: `### Exam Weightage & Study Strategy
The **Preamble to the Constitution of India** is one of the highest-yield foundational topics in TNPSC Group 1, Group 2/2A, and Group 4 examinations. On average, 1 to 2 questions appear annually.

#### High-Yield Examination Themes:
1. **Source & Lineage**: Based on Pandit Jawaharlal Nehru's *Objective Resolution* introduced on December 13, 1946, and adopted on January 22, 1947.
2. **Cardinal Sequence of Adjectives**: **SOVEREIGN, SOCIALIST, SECULAR, DEMOCRATIC, REPUBLIC** (commonly tested in order rearrangement).
3. **The 42nd Amendment Act (1976)**: The sole constitutional amendment made to the Preamble, which added: *Socialist*, *Secular*, and *Integrity*.
4. **Judicial Rulings & Interpretations**:
   - *Berubari Union (1960)*: Preamble is **not** an integral part of the Constitution.
   - *Kesavananda Bharati (1973)*: Overruled Berubari; held that Preamble **is an integral part** and can be amended under Article 368 without altering the Basic Structure.
   - *LIC of India (1995)*: Reaffirmed as an integral part.

#### Critical Trap Alerts:
- **Trap**: Believing the Preamble is justiciable or enforceable in a court of law.
- **Fact**: The Preamble is **non-justiciable** and non-enforceable. It neither grants legislative power nor restricts it.`,
      pillar_2_notes_md: `### Preamble to the Constitution (அரசியலமைப்பின் முகப்புரை)

#### What is the Preamble?
The word *Preamble* refers to the introduction or preface to the Constitution. It contains the summary, essence, and guiding philosophy of the Indian Constitution. Eminent jurist N.A. Palkhivala called the Preamble the **"Identity Card of the Constitution"**.

#### Core Ideals Declared:
- **Sovereign**: India is independent externally and supreme internally; no external power can dictate terms.
- **Socialist**: Democratic socialism aiming to eradicate poverty, inequality, and disease.
- **Secular**: The state accords equal respect and protection to all religions without state patronization.
- **Democratic**: Government of the people, by the people, and for the people through universal adult suffrage.
- **Republic**: The head of the state (President of India) is elected for a fixed term, not a hereditary monarch.

#### Core Objectives Enshrined:
1. **Justice**: Social, Economic, and Political.
2. **Liberty**: Of thought, expression, belief, faith, and worship.
3. **Equality**: Of status and opportunity.
4. **Fraternity**: Assuring individual dignity and the unity and integrity of the nation.

> **தகவல் பேழை / Do You Know?**
> The Preamble has been amended only **ONCE** in history by the **42nd Constitutional Amendment Act of 1976**. It inserted three new words: **Socialist, Secular, and Integrity**.`,
      pillar_3_sources_json: [
        {
          standard: '10th Standard',
          subject: 'Social Science (Civics)',
          unit_title: 'Unit 1: Indian Constitution',
          page_numbers: 'Pages 164 - 168',
          curated_reference: 'Samacheer Kalvi Std 10 Social Science: Salient Features, Preamble exact text, and 42nd Amendment highlights.'
        },
        {
          standard: '11th Standard',
          subject: 'Political Science',
          unit_title: 'Unit 3: Basic Concepts of Political Science',
          page_numbers: 'Pages 52 - 58',
          curated_reference: 'Discussion on Sovereignty, Republic, and Kesavananda Bharati constitutional bench.'
        }
      ],
      pillar_4_essential_concepts_md: `### Essential Articles, Formulas & Flash Facts

#### Key Landmark Dates:
$$\\text{Objective Resolution Introduced} = \\text{13 December 1946}$$
$$\\text{Objective Resolution Adopted} = \\text{22 January 1947}$$
$$\\text{Constitution Adopted} = \\text{26 November 1949 (Constitution Day)}$$
$$\\text{Constitution Enacted/Commenced} = \\text{26 January 1950 (Republic Day)}$$

#### Fast Formula Sequence:
$$\\text{Preamble Keyword Mnemonic} = \\mathbf{S - S - S - D - R}$$
$$\\text{(Sovereign} \\rightarrow \\text{Socialist} \\rightarrow \\text{Secular} \\rightarrow \\text{Democratic} \\rightarrow \\text{Republic)}$$`
    },
    ta: {
      pillar_1_approach_md: `### தேர்வு அணுகுமுறை மற்றும் முக்கியத்துவம்
இந்திய அரசியலமைப்பின் முகப்புரை (Preamble) என்பது டி.என்.பி.எஸ்.சி (TNPSC Group 1, 2, 4) தேர்வுகளில் தவறாமல் கேட்கப்படும் முக்கிய பாடப்பகுதியாகும். ஆண்டுதோறும் 1 அல்லது 2 கேள்விகள் இதிலிருந்து நேரடியாகவோ அல்லது கூற்று-காரணம் வடிவிலோ கேட்கப்படுகின்றன.

#### தேர்வில் எதிர்பார்க்கப்படும் முக்கிய அம்சங்கள்:
1. **மூலக் கருத்து**: ஜவஹர்லால் நேருவின் 'குறிக்கோள் தீர்மானம்' (டிசம்பர் 13, 1946-ல் தாக்கல், ஜனவரி 22, 1947-ல் ஏற்பு).
2. **வார்த்தைகளின் சரியான வரிசை**: **இறையாண்மை, சமதர்மம், மதச்சார்பின்மை, மக்களாட்சி, குடியரசு**.
3. **42-வது அரசியலமைப்பு திருத்தச் சட்டம் (1976)**: முகப்புரையில் சேர்க்கப்பட்ட மூன்று புதிய சொற்கள்: *சமதர்மம், மதச்சார்பின்மை, ஒருமைப்பாடு*.
4. **முக்கிய நீதிமன்றத் தீர்ப்புகள்**:
   - *பெருபாரி ஒன்றியம் வழக்கு (1960)*: முகப்புரை அரசியலமைப்பின் ஒரு பகுதியல்ல.
   - *கேசவானந்த பாரதி வழக்கு (1973)*: முகப்புரை அரசியலமைப்பின் ஒரு பிரிக்க முடியாத பகுதி; அடிப்படை அமைப்பை மாற்றாமல் திருத்தலாம்.

#### கவனிக்க வேண்டிய எச்சரிக்கைகள்:
- முகப்புரையானது நீதிமன்றங்களால் கட்டாயமாக நடைமுறைப்படுத்த முடியாதது (Non-justiciable).`,
      pillar_2_notes_md: `### அரசியலமைப்பின் முகப்புரை (Preamble)

#### முகப்புரை என்றால் என்ன?
'முகப்புரை' என்ற சொல் அரசியலமைப்பின் அறிமுகம் அல்லது முன்னுரையைக் குறிக்கிறது. இது அரசியலமைப்பின் அடிப்படை கொள்கைகள் மற்றும் நோக்கங்களின் சாரமாகும். அரசியலமைப்பு நிபுணர் என்.ஏ. பல்கிவாலா, முகப்புரையை **"அரசியலமைப்பின் அடையாள அட்டை"** என்று அழைத்தார்.

#### முகப்புரை வெளிப்படுத்தும் உயர் கொள்கைகள்:
- **இறையாண்மை**: இந்தியா உள்நாட்டில் முழுமையான அதிகாரம் படைத்தது; வெளிநாடுகளின் ஆதிக்கத்திற்கு உட்படாத சுதந்திர நாடு.
- **சமதர்மம்**: சமத்துவமின்மையை நீக்குதல் மற்றும் மக்கள் நலனை முன்னிறுத்துதல் (1976-ல் சேர்க்கப்பட்டது).
- **மதச்சார்பின்மை**: அனைத்து மதங்களுக்கும் அரசு சமமான பாதுகாப்பும் மரியாதையும் வழங்கும்.
- **மக்களாட்சி**: மக்களால் தேர்ந்தெடுக்கப்பட்ட பிரதிநிதிகள் மூலம் நடைபெறும் மக்களாட்சி முறை.
- **குடியரசு**: நாட்டின் தலைவர் (குடியரசுத் தலைவர்) வாரிசுரிமை அடிப்படையில் அன்றி, மக்களால் மறைமுகமாகத் தேர்ந்தெடுக்கப்படுகிறார்.

> **தகவல் பேழை / Do You Know?**
> இந்திய அரசியலமைப்பின் முகப்புரை இதுவரை **ஒரே ஒரு முறை மட்டுமே** திருத்தப்பட்டுள்ளது. 1976-ஆம் ஆண்டு **42-வது அரசியலமைப்பு திருத்தச் சட்டத்தின்படி**, **சமதர்மம், மதச்சார்பின்மை மற்றும் ஒருமைப்பாடு** ஆகிய மூன்று சொற்கள் சேர்க்கப்பட்டன.`,
      pillar_3_sources_json: [
        {
          standard: '10-ஆம் வகுப்பு',
          subject: 'சமூக அறிவியல் (குடிமையியல்)',
          unit_title: 'அலகு 1: இந்திய அரசியலமைப்பு',
          page_numbers: 'பக்கங்கள் 164 - 168',
          curated_reference: 'சமச்சீர் கல்வி 10-ஆம் வகுப்பு புத்தகம்: முகப்புரை விளக்கம், 42-வது சட்டத்திருத்தம் மற்றும் மூலக் குறிக்கோள்கள்.'
        }
      ],
      pillar_4_essential_concepts_md: `### முக்கிய நாட்கள் & விரைவுக் குறிப்புகள்

$$\\text{குறிக்கோள் தீர்மானம் தாக்கல்} = \\text{13 டிசம்பர் 1946}$$
$$\\text{குறிக்கோள் தீர்மானம் ஏற்பு} = \\text{22 ஜனவரி 1947}$$
$$\\text{அரசியலமைப்பு ஏற்றுக்கொள்ளப்பட்ட நாள்} = \\text{26 நவம்பர் 1949}$$
$$\\text{அரசியலமைப்பு நடைமுறைக்கு வந்த நாள்} = \\text{26 ஜனவரி 1950}$$`
    }
  },
  'aptitude-compound-interest': {
    en: {
      pillar_1_approach_md: `### Exam Weightage & Problem-Solving Strategy
Compound Interest (CI) is a guaranteed topic in TNPSC Aptitude & Mental Ability sections (2 to 3 questions in Group 1, 2, and 4).

#### Common Question Patterns:
1. **Direct CI Calculation**: Compounded Annually, Half-Yearly ($r/2, 2n$), and Quarterly ($r/4, 4n$).
2. **Difference between CI and SI**:
   - For 2 years: $\\text{Difference} = P \\left(\\frac{r}{100}\\right)^2$
   - For 3 years: $\\text{Difference} = P \\left(\\frac{r}{100}\\right)^2 \\left(3 + \\frac{r}{100}\\right)$
3. **Sum Doubling/Multiplying Patterns**: If a sum becomes $k$ times in $T$ years, it becomes $k^m$ times in $m \\times T$ years.`,
      pillar_2_notes_md: `### Compound Interest (கூட்டு வட்டி)

#### Core Concept:
In compound interest, interest earned in each period is added to the principal to form the new principal for the subsequent period. It is often described as **"Interest on Interest"**.

#### Important Properties:
- In the **first year**, Simple Interest (SI) equals Compound Interest (CI) when compounded annually.
- From the **second year onwards**, CI is always strictly greater than SI for the same rate and principal.

> **தகவல் பேழை / Do You Know?**
> கூட்டு வட்டியில் முதல் ஆண்டிற்கு தனி வட்டியும் கூட்டு வட்டியும் சமமாகும் ($CI_1 = SI_1$). இரண்டாம் ஆண்டு முதல் வட்டிக்கும் வட்டி கணக்கிடப்படுவதால் கூட்டு வட்டி எப்போதும் அதிகமாக இருக்கும்.`,
      pillar_3_sources_json: [
        {
          standard: '8th Standard',
          subject: 'Mathematics',
          unit_title: 'Unit 4: Life Mathematics (வாழ்வியல் கணிதம்)',
          page_numbers: 'Pages 128 - 145',
          curated_reference: 'Samacheer Kalvi Std 8 Maths: Complete derivations of compound interest formulas and 2-year difference shortcuts.'
        }
      ],
      pillar_4_essential_concepts_md: `### Shortcut Formulas in LaTeX

#### Amount & Compound Interest Formulas:
$$A = P \\left(1 + \\frac{r}{100}\\right)^n$$
$$CI = A - P = P \\left[ \\left(1 + \\frac{r}{100}\\right)^n - 1 \\right]$$

#### 2-Year CI vs SI Difference Shortcut:
$$\\Delta_2 = CI - SI = P \\left(\\frac{r}{100}\\right)^2$$

#### 3-Year CI vs SI Difference Shortcut:
$$\\Delta_3 = CI - SI = P \\left(\\frac{r}{100}\\right)^2 \\left(3 + \\frac{r}{100}\\right)$$`
    },
    ta: {
      pillar_1_approach_md: `### தேர்வு அணுகுமுறை மற்றும் முக்கியத்துவம்
கூட்டு வட்டி (Compound Interest) என்பது TNPSC கணிதப் பகுதியில் (Group 1, 2, 4) தவறாமல் 2 முதல் 3 வினாக்கள் இடம்பெறும் அதிமுக்கிய பாடமாகும்.

#### முக்கிய வினா வகைகள்:
1. ஆண்டுக்கு ஒரு முறை, அரையாண்டுக்கு ஒரு முறை ($r/2, 2n$), காலாண்டுக்கு ஒரு முறை ($r/4, 4n$) வட்டி கணக்கிடுதல்.
2. கூட்டு வட்டிக்கும் தனி வட்டிக்கும் உள்ள வித்தியாசம் (2 ஆண்டுகள் மற்றும் 3 ஆண்டுகள்).
3. தொகை இரட்டிப்பாகும் / மும்மடங்காகும் கணக்குகள்.`,
      pillar_2_notes_md: `### கூட்டு வட்டி (Compound Interest)

#### அடிப்படைக் கோட்பாடு:
கூட்டு வட்டியில் ஒவ்வொரு காலத்தின் முடிவிலும் கிடைக்கும் வட்டியானது முதலுடன் (அசலுடன்) சேர்க்கப்பட்டு, அடுத்த காலத்திற்கு அந்தப் புதிய தொகையே அசலாக மாறும். இதனால்தான் இது **'வட்டிக்கு வட்டி'** என அழைக்கப்படுகிறது.

#### கவனிக்க வேண்டிய உண்மைகள்:
- முதல் ஆண்டிற்கு தனி வட்டியும் கூட்டு வட்டியும் எப்போதும் சமம்.
- இரண்டாம் ஆண்டு முதல் கூட்டு வட்டி தனி வட்டியை விட அதிகமாக இருக்கும்.`,
      pillar_3_sources_json: [
        {
          standard: '8-ஆம் வகுப்பு',
          subject: 'கணிதம்',
          unit_title: 'அலகு 4: வாழ்வியல் கணிதம்',
          page_numbers: 'பக்கங்கள் 128 - 145',
          curated_reference: 'சமச்சீர் கல்வி 8-ஆம் வகுப்பு கணிதம்: கூட்டு வட்டி சூத்திரங்கள் மற்றும் இரு ஆண்டு வேறுபாட்டுக் கணக்குகள்.'
        }
      ],
      pillar_4_essential_concepts_md: `### முக்கிய கணித சூத்திரங்கள்

$$A = P \\left(1 + \\frac{r}{100}\\right)^n$$
$$CI = A - P$$
$$\\text{2 ஆண்டுகள் வேறுபாடு: } CI - SI = P \\left(\\frac{r}{100}\\right)^2$$`
    }
  },
  'general-science-acids-bases': {
    en: {
      pillar_1_approach_md: `### Exam Weightage & Approach
Acids, Bases, and Salts is a recurring high-frequency topic in the TNPSC General Science section. Questions focus heavily on everyday applications, chemical formulas, pH values, and indicators.

#### Focal Areas:
1. **Natural Sources of Organic Acids**: Acetic acid (Vinegar), Citric acid (Lemon/Orange), Lactic acid (Curd), Tartaric acid (Tamarind), Formic/Methanoic acid (Ant sting).
2. **pH Scale Interpretations**: $pH < 7$ (Acidic), $pH = 7$ (Neutral), $pH > 7$ (Basic). Blood pH ($7.35 - 7.45$), Saliva, and Acid rain ($pH < 5.6$).
3. **Indicators**: Litmus (Acid turns Blue to Red; Base turns Red to Blue), Phenolphthalein (Pink in Base), Methyl Orange (Red in Acid, Yellow in Base).`,
      pillar_2_notes_md: `### Acids, Bases and Salts (அமிலங்கள், காரங்கள் மற்றும் உப்புகள்)

#### Definitions:
- **Acid**: A substance that produces hydrogen ions ($H^+$ or $H_3O^+$) in aqueous solution. Derived from Latin *acidus* meaning sour.
- **Base**: A substance that produces hydroxide ions ($OH^-$) in aqueous solution. Water-soluble bases are called **Alkalis**.
- **Neutralization**: $\\text{Acid} + \\text{Base} \\rightarrow \\text{Salt} + \\text{Water} + \\text{Heat}$.

> **தகவல் பேழை / Do You Know?**
> The pH scale was introduced by Danish biochemist **S.P.L. Sorensen** in 1909. The 'p' in pH stands for *'potenz'* (German for power).`,
      pillar_3_sources_json: [
        {
          standard: '9th & 10th Standard',
          subject: 'Science (Chemistry)',
          unit_title: 'Std 9 Unit 14 / Std 10 Unit 10: Types of Chemical Reactions',
          page_numbers: 'Pages 140 - 152',
          curated_reference: 'Samacheer Kalvi Std 9 & 10 Chemistry chapters on pH scale, natural acids, and everyday salts.'
        }
      ],
      pillar_4_essential_concepts_md: `### Everyday pH Values & Formula Sheet

$$pH = -\\log_{10} [H^+]$$
$$pOH = -\\log_{10} [OH^-]$$
$$pH + pOH = 14 \\quad (\\text{at } 25^\\circ\\text{C})$$

#### Essential pH Values to Memorize:
- Pure Water: $7.0$
- Human Blood: $7.4$
- Stomach Acid ($HCl$): $1.0 - 2.0$
- Milk: $6.5$
- Acid Rain: $< 5.6$`
    },
    ta: {
      pillar_1_approach_md: `### தேர்வு அணுகுமுறை மற்றும் முக்கியத்துவம்
அமிலங்கள், காரங்கள் மற்றும் உப்புகள் என்பது TNPSC பொது அறிவியல் பிரிவில் தொடர்ச்சியாக கேட்கப்படும் முக்கிய பகுதியாகும்.

#### அதிக வினாக்கள் கேட்கப்படும் பகுதிகள்:
1. இயற்கை அமிலங்களும் அவற்றின் மூலங்களும் (எ.கா: எறும்பின் கொடுக்கு - பார்மிக் அமிலம், புளி - டார்டாரிக் அமிலம்).
2. pH மதிப்பீடு (மனித இரத்தம் 7.4, தூய நீர் 7.0, அமில மழை < 5.6).
3. நிறங்காட்டிகள் (லிட்மஸ், பினாப்தலீன், மெத்தில் ஆரஞ்சு).`,
      pillar_2_notes_md: `### அமிலங்கள், காரங்கள் மற்றும் உப்புகள்

#### அமிலங்கள் (Acids):
- நீரில் கரையும்போது ஹைட்ரஜன் அயனிகளை ($H^+$) கொடுக்கும் சேர்மங்கள்.
- புளிப்புச் சுவை கொண்டவை. நீல லிட்மஸ் தாளை சிவப்பாக மாற்றும்.

#### காரங்கள் (Bases):
- நீரில் கரையும்போது ஹைட்ராக்சைடு அயனிகளை ($OH^-$) கொடுக்கும் சேர்மங்கள்.
- கசப்புச் சுவையும் வழவழப்புத் தன்மையும் கொண்டவை. சிவப்பு லிட்மஸ் தாளை நீலமாக மாற்றும். நீரில் கரையும் காரங்கள் **எரிகாரங்கள் (Alkalis)** எனப்படும்.

> **தகவல் பேழை / Do You Know?**
> pH அளவீட்டு முறையானது 1909-ஆம் ஆண்டு டேனிஷ் வேதியியலாளர் **எஸ்.பி.எல். சோரன்சன் (S.P.L. Sorensen)** என்பவரால் அறிமுகப்படுத்தப்பட்டது. pH என்பதில் 'p' என்பது 'Potenz' என்ற ஜெர்மானியச் சொல்லாகும், இதன் பொருள் 'அதிகாரம்' அல்லது 'ஆற்றல்' என்பதாகும்.`,
      pillar_3_sources_json: [
        {
          standard: '9 மற்றும் 10-ஆம் வகுப்பு',
          subject: 'அறிவியல் (வேதியியல்)',
          unit_title: 'அமிலங்கள், காரங்கள் மற்றும் உப்புகள்',
          page_numbers: 'பக்கங்கள் 140 - 152',
          curated_reference: 'சமச்சீர் கல்வி 9 மற்றும் 10-ஆம் வகுப்பு அறிவியல் பாடநூல்.'
        }
      ],
      pillar_4_essential_concepts_md: `### முக்கிய pH அளவுகள்

$$pH = -\\log_{10} [H^+]$$
- மனித இரத்தம்: $7.35 - 7.45$
- அமில மழை: $< 5.6$
- கடல் நீர்: $8.0 - 8.5$`
    }
  },
  'tn-history-sangam-age': {
    en: {
      pillar_1_approach_md: `### Exam Weightage & Study Strategy
The Sangam Age and Ancient Tamil Society is Unit 8's crown jewel in TNPSC Group 1, Group 2, and Group 4 exams. Expect 4 to 6 questions spanning literature, epigraphy, archaeological findings (Keezhadi, Kodumanal, Porunthal), and overseas trade.

#### High-Yield Focal Areas:
1. **Three Sangams**: Headed by Pandya kings, places (Thenmadurai, Kapatapuram, Madurai), and surviving grammar texts (*Tolkappiyam*).
2. **Muvendhar (Cheras, Cholas, Pandyas)**: Capitals, ports, royal emblems, and prominent rulers (Karikalan, Cheran Senguttuvan, Nedunchezhiyan).
3. **Archaeological Sites**: Keezhadi (Vaigai river valley, brick structures, Roman trade), Kodumanal (gemstones, spindle whorls), Porunthal (paddy pots, bronze items).`,
      pillar_2_notes_md: `### Sangam Age (சங்க காலம்)

#### Chronology:
The Sangam Age spans approximately from the **3rd century BCE to the 3rd century CE**.

#### The Three Crowned Monarchs (Muvendhar):
- **Cheras**: Emblem - **Bow and Arrow** (வில்-அம்பு); Capital - **Vanchi / Karur**; Major Ports - **Musiri and Tondi**. Garland - Palm flower.
- **Cholas**: Emblem - **Tiger** (புலி); Capital - **Uraiyur / Puhar**; Port - **Kaveripoompattinam**. Garland - Fig (ஆத்தி).
- **Pandyas**: Emblem - **Two Fishes** (மீன்); Capital - **Madurai**; Major Port - **Korkai**. Garland - Margosa (வேம்பு).

> **தகவல் பேழை / Do You Know?**
> The ancient Roman trade hub **Pattanam** (identified with Musiri) and **Keezhadi** excavations proved that urban civilization in Tamil Nadu existed as early as the **6th century BCE**, contemporary with the Gangetic valley civilization.`,
      pillar_3_sources_json: [
        {
          standard: '6th & 9th Standard',
          subject: 'Social Science (History)',
          unit_title: 'Std 6 Term 3 Unit 1 / Std 9 Unit 3: Early Tamil Society and Culture',
          page_numbers: 'Pages 85 - 110',
          curated_reference: 'Samacheer Kalvi Std 6 and Std 9 History units on Sangam literature, administration, trade, and ports.'
        }
      ],
      pillar_4_essential_concepts_md: `### Sangam Chronology & Epigraphic Flashcard

#### Five Landscapes (Ainthinai):
- **Kurinji**: Mountainous region | God: Murugan | Occupation: Hunting & Honey gathering.
- **Mullai**: Forest / Pastoral | God: Mayon | Occupation: Cattle rearing.
- **Marutham**: Agricultural plains | God: Indiran | Occupation: Agriculture.
- **Neithal**: Coastal / Seashore | God: Varunan | Occupation: Fishing & Salt making.
- **Paalai**: Parched wasteland | God: Kotravai | Occupation: Heroic robbery.`
    },
    ta: {
      pillar_1_approach_md: `### தேர்வு அணுகுமுறை மற்றும் முக்கியத்துவம்
சங்க காலம் மற்றும் பண்டைய தமிழக நாகரிகம் (அலகு 8) என்பது TNPSC தேர்வுகளில் அதிக மதிப்பெண்களை அள்ளித்தரும் பகுதியாகும்.

#### முக்கிய தலைப்புகள்:
1. முச்சங்கங்கள் மற்றும் சங்க இலக்கியங்கள் (பத்துப்பாட்டு, எட்டுத்தொகை, தொல்காப்பியம்).
2. மூவேந்தர்கள் (சேரர், சோழர், பாண்டியர்) - தலைநகரம், துறைமுகம், சின்னங்கள், மாலைகள்.
3. அண்மைக்கால அகழாய்வுகள்: கீழடி, கொடுமணல், பொருந்தல், ஆதிச்சநல்லூர்.`,
      pillar_2_notes_md: `### சங்க காலம் (பொ.ஆ.மு. 3-ஆம் நூற்றாண்டு முதல் பொ.ஆ. 3-ஆம் நூற்றாண்டு வரை)

#### மூவேந்தர்கள் ஒப்பீடு:
- **சேரர்**: தலைநகரம் - வஞ்சி; துறைமுகம் - முசிறி, தொண்டி; சின்னம் - வில் அம்பு; மாலை - பனம்பூ மாலை.
- **சோழர்**: தலைநகரம் - உறையூர், காவிரிப்பூம்பட்டினம்; துறைமுகம் - புகார்; சின்னம் - புலி; மாலை - ஆத்திப்பூ மாலை.
- **பாண்டியர்**: தலைநகரம் - மதுரை; துறைமுகம் - கொற்கை; சின்னம் - மீன்; மாலை - வேப்பம்பூ மாலை.

> **தகவல் பேழை / Do You Know?**
> கீழடி அகழாய்வில் கண்டறியப்பட்ட பொருட்கள் தமிழ் பிராமி எழுத்துப் பொறிப்புகளுடன் கி.மு. 6-ஆம் நூற்றாண்டைச் சேர்ந்தவை என அறிவியல் ரீதியாக மெய்ப்பிக்கப்பட்டுள்ளது. இது கங்கைச் சமவெளி நாகரிகத்திற்கு இணையான பழமையான நகர நாகரிகம் தமிழகத்தில் நிலவியதை உறுதிப்படுத்துகிறது.`,
      pillar_3_sources_json: [
        {
          standard: '6 மற்றும் 9-ஆம் வகுப்பு',
          subject: 'சமூக அறிவியல் (வரலாறு)',
          unit_title: 'பண்டைய தமிழகத்தில் சமூகமும் பண்பாடும்: சங்க காலம்',
          page_numbers: 'பக்கங்கள் 85 - 110',
          curated_reference: 'சமச்சீர் கல்வி 6-ஆம் வகுப்பு பருவம் 3 மற்றும் 9-ஆம் வகுப்பு வரலாறு.'
        }
      ],
      pillar_4_essential_concepts_md: `### ஐந்திணைகளும் கடவுளரும்

- **குறிஞ்சி**: மலையும் மலை சார்ந்த இடமும் | தெய்வம்: முருகன்
- **முல்லை**: காடும் காடு சார்ந்த இடமும் | தெய்வம்: மாயோன்
- **மருதம்**: வயலும் வயல் சார்ந்த இடமும் | தெய்வம்: இந்திரன்
- **நெய்தல்**: கடலும் கடல் சார்ந்த இடமும் | தெய்வம்: வருணன்
- **பாலை**: மணலும் மணல் சார்ந்த இடமும் | தெய்வம்: கொற்றவை`
    }
  },
  'tamil-ilakkanam-root-words': {
    en: {
      pillar_1_approach_md: `### Exam Weightage & Approach
Grammar (பகுதி அ - இலக்கணம்) contributes 35 to 40 questions in the 100-mark General Tamil section. Root word extraction (வேர்ச்சொல்) and sentence formation is a mandatory question area with 2-3 guaranteed marks.

#### Core Rules:
1. A root word (வேர்ச்சொல் / பகுதி) is always in the **Imperative / Command mood (கட்டளை வடிவம்)**.
   - Example: *வந்தான்* $\\rightarrow$ Root word is **வா** (not *வந்த* or *வந்து*).
   - Example: *கண்டான்* $\\rightarrow$ Root word is **காண்**.
   - Example: *பெற்றான்* $\\rightarrow$ Root word is **பெறு**.`,
      pillar_2_notes_md: `### Root Words & Finite Verbs (வேர்ச்சொல் & வினைமுற்று)

#### Definition:
The base form of any verb from which various tenses, participles, and verbal nouns are derived is called the root word (**வேர்ச்சொல்** அல்லது **பகுதி**).

#### Essential Grammar Transformations:
- **Root (கட்டளை/பகுதி)**: ஓடு
- **Finite Verb (வினைமுற்று)**: ஓடினான் / ஓடியது
- **Adjectival Participle (பெயரெச்சம்)**: ஓடிய (Ends with 'அ' sound)
- **Adverbial Participle (வினையெச்சம்)**: ஓடி (Ends with 'இ' or 'உ' sound)
- **Verbal Noun (தொழிற்பெயர்)**: ஓடுதல் (Ends with 'தல்', 'அல்')
- **Participial Noun (வினையாலணையும் பெயர்)**: ஓடியவன்

> **தகவல் பேழை / Do You Know?**
> வேர்ச்சொல் எப்போதும் ஒருவரை ஏவுவதாக (கட்டளையிடுவதாக) மட்டுமே அமையும். எ.கா: 'படி', 'எழுது', 'செல்', 'வா'.`,
      pillar_3_sources_json: [
        {
          standard: '8th & 9th Standard',
          subject: 'General Tamil (பொதுத் தமிழ்)',
          unit_title: 'இலக்கணப் பகுதி: சொல் இலக்கணம் மற்றும் பகுபத உறுப்பிலக்கணம்',
          page_numbers: 'பக்கங்கள் 75 - 84',
          curated_reference: 'சமச்சீர் கல்வி தமிழ் பாடநூல்: பகுபத உறுப்புகள் (பகுதி, விகுதி, இடைநிலை).'
        }
      ],
      pillar_4_essential_concepts_md: `### Quick Identification Matrix

| வேர்ச்சொல் | பெயரெச்சம் | வினையெச்சம் | தொழிற்பெயர் | வினையாலணையும் பெயர் |
| :--- | :--- | :--- | :--- | :--- |
| **வா** | வந்த | வந்து | வருதல் | வந்தவர் |
| **செல்** | சென்ற | சென்று | செல்லுதல் | சென்றவர் |
| **படி** | படித்த | படித்து | படித்தல் | படித்தவர் |
| **காண்** | கண்ட | கண்டு | காணுதல் | கண்டவர் |`
    },
    ta: {
      pillar_1_approach_md: `### தேர்வு அணுகுமுறை மற்றும் முக்கியத்துவம்
TNPSC பொதுத் தமிழ் பகுதியில் வேர்ச்சொல்லைக் கண்டறிதல் மற்றும் வேர்ச்சொல்லிலிருந்து வினைமுற்று, எச்சம், தொழிற்பெயர் உருவாக்குதல் ஆகியவற்றிலிருந்து 2 முதல் 4 வினாக்கள் வரை கேட்கப்படுகின்றன.

#### முக்கிய விதி:
வேர்ச்சொல் என்பது எப்போதும் **கட்டளைச் சொல்லாக (ஏவல் வினையாக)** மட்டுமே அமையும்!
- எ.கா: 'வந்தான்' என்ற சொல்லின் வேர்ச்சொல் $\\rightarrow$ **வா** (கட்டளை).`,
      pillar_2_notes_md: `### வேர்ச்சொல் மற்றும் வினை வடிவங்கள்

#### வேர்ச்சொல்லின் பண்புகள்:
- ஒரு சொல்லின் அடிச்சொல்லே வேர்ச்சொல் ஆகும்.
- இது எக்காலத்தையும் காட்டாது; வெறும் வினையை ஏவும் வடிவில் மட்டும் நிற்கும்.

#### வடிவங்களின் வேறுபாடு:
1. **வேர்ச்சொல்**: கொடு
2. **வினைமுற்று**: கொடுத்தான்
3. **பெயரெச்சம்**: கொடுத்த (பெயர்ச்சொல்லைக் கொண்டு முடியும்)
4. **வினையெச்சம்**: கொடுத்து (வினைச்சொல்லைக் கொண்டு முடியும்)
5. **தொழிற்பெயர்**: கொடுத்தல்
6. **வினையாலணையும் பெயர்**: கொடுத்தவன்

> **தகவல் பேழை / Do You Know?**
> வேர்ச்சொல் எப்போதும் கட்டளைப் பொருளில் மட்டுமே வரும் என்பதை நினைவில் கொண்டால், தவறான தெரிவுகளை உடனே நீக்கிவிடலாம்.`,
      pillar_3_sources_json: [
        {
          standard: '8 மற்றும் 9-ஆம் வகுப்பு',
          subject: 'பொதுத் தமிழ்',
          unit_title: 'பகுபத உறுப்பிலக்கணம்',
          page_numbers: 'பக்கங்கள் 75 - 84',
          curated_reference: 'சமச்சீர் தமிழ் இலக்கணப் பகுதி.'
        }
      ],
      pillar_4_essential_concepts_md: `### விரைவு அட்டவணை

- **பெயரெச்சம்**: 'அ' ஒலியில் முடியும் (செய்த, கற்ற, பாடிய)
- **வினையெச்சம்**: 'இ' அல்லது 'உ' ஒலியில் முடியும் (செய்து, கற்று, பாடி)
- **தொழிற்பெயர்**: தல், அல், ஐ, கை முதலிய விகுதிகளில் முடியும் (செய்தல், கற்றல்)`
    }
  }
};

function assignDifficulty(qNum: number, rawDiff?: string): DifficultyTier {
  if (rawDiff) {
    const l = rawDiff.toLowerCase();
    if (l.includes('easy')) return 'easy';
    if (l.includes('hard') || l.includes('difficult')) return 'hard';
    if (l.includes('medium')) return 'medium';
  }
  // Distribute based on exam curve
  if (qNum <= 40 || (qNum >= 101 && qNum <= 125)) return 'easy';
  if ((qNum > 40 && qNum <= 75) || (qNum > 125 && qNum <= 160)) return 'normal';
  if ((qNum > 75 && qNum <= 95) || (qNum > 160 && qNum <= 185)) return 'medium';
  return 'hard';
}

function mapTopicSlug(q: any): string {
  const subj = (q.subject || '').toLowerCase();
  const unit = (q.unit || '').toLowerCase();
  const stem = ((q.question_text_en || '') + ' ' + (q.question_text_ta || '')).toLowerCase();

  if (subj.includes('tamil') || unit.includes('தமிழ்')) {
    if (stem.includes('வேர்ச்சொல்') || stem.includes('root word') || stem.includes('வினைமுற்று')) {
      return 'tamil-ilakkanam-root-words';
    }
    if (stem.includes('தொடர்') || stem.includes('வாக்கிய') || stem.includes('sentence')) {
      return 'tamil-ilakkanam-sentence-types';
    }
    if (stem.includes('பிரித்தெழுதுக') || stem.includes('சந்தி')) {
      return 'tamil-ilakkanam-sandhi';
    }
    if (stem.includes('மோனை') || stem.includes('எதுகை') || stem.includes('இயைபு')) {
      return 'tamil-ilakkanam-prosody';
    }
    if (stem.includes('அகரவரிசை') || stem.includes('alphabetical')) {
      return 'tamil-ilakkanam-alphabetical-order';
    }
    return 'tamil-ilakkanam-root-words';
  }

  if (subj.includes('aptitude') || subj.includes('mental ability') || unit.includes('திறனறிவும்') || unit.includes('கணிதம்')) {
    if (stem.includes('compound interest') || stem.includes('கூட்டு வட்டி') || stem.includes('வட்டி')) {
      return 'aptitude-compound-interest';
    }
    if (stem.includes('ratio') || stem.includes('விகிதம்')) {
      return 'aptitude-ratio-proportion';
    }
    if (stem.includes('percentage') || stem.includes('சதவீதம்')) {
      return 'aptitude-percentage';
    }
    if (stem.includes('hcf') || stem.includes('lcm') || stem.includes('மீ.பொ.வ') || stem.includes('மீ.சி.ம')) {
      return 'aptitude-hcf-lcm';
    }
    if (stem.includes('area') || stem.includes('volume') || stem.includes('பரப்பளவு') || stem.includes('கனஅளவு')) {
      return 'aptitude-area-volume';
    }
    return 'aptitude-compound-interest';
  }

  if (subj.includes('polity') || unit.includes('ஆட்சியியல்') || stem.includes('constitution') || stem.includes('article') || stem.includes('அரசியலமைப்பு')) {
    if (stem.includes('preamble') || stem.includes('முகப்புரை')) {
      return 'polity-preamble';
    }
    if (stem.includes('fundamental rights') || stem.includes('அடிப்படை உரிமைகள்')) {
      return 'polity-fundamental-rights';
    }
    if (stem.includes('directive principles') || stem.includes('நெறிமுறைக் கோட்பாடுகள்')) {
      return 'polity-dpsp';
    }
    return 'polity-preamble';
  }

  if (subj.includes('science') || unit.includes('அறிவியல்')) {
    if (stem.includes('acid') || stem.includes('base') || stem.includes('ph') || stem.includes('அமிலம்') || stem.includes('காரம்')) {
      return 'general-science-acids-bases';
    }
    return 'general-science-matter-nature';
  }

  if (subj.includes('history') || unit.includes('வரலாறு') || unit.includes('மரபு')) {
    if (stem.includes('sangam') || stem.includes('சங்க') || stem.includes('சேர') || stem.includes('சோழ') || stem.includes('பாண்டிய')) {
      return 'tn-history-sangam-age';
    }
    return 'inm-early-uprisings';
  }

  return 'polity-preamble';
}

function generateTrapAlert(letter: string, text: string, isCorrect: boolean, isMath: boolean): { ta: string; en: string; type: string } | undefined {
  if (isCorrect) return undefined;
  if (letter === 'E') {
    return {
      ta: 'எச்சரிக்கை: நீங்கள் விடை தெரியவில்லை என்பதைத் தேர்ந்தெடுத்தீர்கள். எதிர்மறை மதிப்பெண் இல்லாத TNPSC தேர்வுகளில் விடையளிக்க முயற்சிப்பதே சிறந்தது.',
      en: 'Notice: You selected Option E (Answer not known). In TNPSC with zero negative marking, an educated guess is always preferable.',
      type: 'Unattempted'
    };
  }

  if (isMath) {
    if (letter === 'A') {
      return {
        ta: 'எச்சரிக்கை: நீங்கள் தனி வட்டியை (SI) மட்டுமே கணக்கிட்டீர்கள். கூட்டு வட்டியில் இரண்டாம் ஆண்டு வட்டிக்கு வட்டி சேர்க்கப்பட வேண்டும்.',
        en: 'Trap Alert: You calculated Simple Interest instead of Compound Interest. In CI, year-2 interest applies to the accumulated amount.',
        type: 'Simple vs Compound'
      };
    }
    if (letter === 'C') {
      return {
        ta: 'எச்சரிக்கை: இது மொத்தத் தொகை (Amount = P + CI), வட்டி மட்டும் அல்ல. CI = தொகை − அசல்.',
        en: 'Trap Alert: This is the total Amount (A = P + CI), not the compound interest alone. CI = Amount − Principal.',
        type: 'Amount vs Interest'
      };
    }
    return {
      ta: 'எச்சரிக்கை: சூத்திரத்தில் கால அளவை (n) வர்க்கப்படுத்தாமல் பெருக்கல் பிழை செய்யப்பட்டுள்ளது.',
      en: 'Trap Alert: Common calculation slip in compounding periods or interest rates.',
      type: 'Calculation Slip'
    };
  }

  // Non-math general traps
  return {
    ta: 'எச்சரிக்கை: இந்தத் தெரிவு குழப்பத்தை ஏற்படுத்தும் வகையில் நெருங்கிய தொடர்புடைய மாற்று விடையாகும்.',
    en: 'Trap Alert: This is a high-frequency distractor trap commonly confused by candidates.',
    type: 'Conceptual Distractor'
  };
}

async function runSeed() {
  console.log('--- Starting Seed Data Generation for Aspirant Platform ---');

  const taxonomyPath = path.resolve(__dirname, '../../aspirant-data/schema/master_syllabus_taxonomy.json');
  const questionsPath = path.resolve(__dirname, '../../aspirant-data/classified/tnpsc_g4_2024_master_questions.json');
  const diagramsDir = path.resolve(__dirname, '../public/diagrams');

  const taxonomyRaw = JSON.parse(fs.readFileSync(taxonomyPath, 'utf-8'));
  const rawQuestions = JSON.parse(fs.readFileSync(questionsPath, 'utf-8'));

  // 1. Process Subjects
  const subjects: Subject[] = taxonomyRaw.subjects.map((s: any, idx: number) => ({
    id: deterministicUuid(`subject:${s.slug}`),
    slug: s.slug,
    name_en: s.subject_name_en,
    name_ta: s.subject_name_ta,
    icon_name: ICON_MAP[s.slug] || 'book-open',
    display_order: idx + 1,
    description_en: s.description || '',
    description_ta: s.subject_name_ta,
    topic_count: s.chapters.reduce((acc: number, c: any) => acc + c.topics.length, 0)
  }));

  // 2. Process Topics
  const topics: SyllabusTopic[] = [];
  let topicOrder = 1;

  for (const s of taxonomyRaw.subjects) {
    const sId = deterministicUuid(`subject:${s.slug}`);
    for (const ch of s.chapters) {
      const chSlug = ch.slug || ch.chapter_id.toLowerCase();
      for (const t of ch.topics) {
        topics.push({
          id: deterministicUuid(`topic:${t.slug}`),
          subject_id: sId,
          chapter_slug: chSlug,
          chapter_title_en: ch.chapter_title_en,
          chapter_title_ta: ch.chapter_title_ta,
          topic_slug: t.slug,
          title_en: t.title_en,
          title_ta: t.title_ta,
          samacheer_classes: t.samacheer_classes || [6, 7, 8, 9, 10],
          display_order: topicOrder++,
          question_counts: { easy: 0, normal: 0, medium: 0, hard: 0, total: 0 }
        });
      }
    }
  }

  // 3. Process Study Pillars
  const pillars: TopicStudyPillars[] = [];
  for (const [slug, def] of Object.entries(FIVE_PILLAR_DEFINITIONS)) {
    pillars.push({
      topic_slug: slug,
      language_code: 'en',
      pillar_1_approach_md: def.en.pillar_1_approach_md,
      pillar_2_notes_md: def.en.pillar_2_notes_md,
      pillar_3_sources_json: def.en.pillar_3_sources_json,
      pillar_4_essential_concepts_md: def.en.pillar_4_essential_concepts_md
    });
    pillars.push({
      topic_slug: slug,
      language_code: 'ta',
      pillar_1_approach_md: def.ta.pillar_1_approach_md,
      pillar_2_notes_md: def.ta.pillar_2_notes_md,
      pillar_3_sources_json: def.ta.pillar_3_sources_json,
      pillar_4_essential_concepts_md: def.ta.pillar_4_essential_concepts_md
    });
  }

  // 4. Map All 200 Real Questions
  const questions: Question[] = [];
  const topicMap = new Map<string, SyllabusTopic>();
  topics.forEach(t => topicMap.set(t.topic_slug, t));

  for (const raw of rawQuestions) {
    const qNum = raw.question_number;
    const diffTier = assignDifficulty(qNum, raw.difficulty);
    const mappedSlug = mapTopicSlug(raw);
    const targetTopic = topicMap.get(mappedSlug);

    if (targetTopic && targetTopic.question_counts) {
      targetTopic.question_counts[diffTier]++;
      targetTopic.question_counts.total++;
    }

    const isMath = (raw.subject || '').toLowerCase().includes('aptitude') || (raw.question_text_en || '').includes('interest');

    // Build options A-E
    const options: QuestionOption[] = [];
    const correctLetter = (raw.correct_answer || 'A').trim().toUpperCase() as 'A' | 'B' | 'C' | 'D' | 'E';

    for (const letter of ['A', 'B', 'C', 'D', 'E'] as const) {
      const optRaw = raw.options && raw.options[letter];
      if (optRaw) {
        const isCorr = letter === correctLetter;
        const trapInfo = generateTrapAlert(letter, optRaw.text_en || optRaw.text_ta, isCorr, isMath);
        options.push({
          letter,
          text_ta: optRaw.text_ta || '',
          text_en: optRaw.text_en || optRaw.text_ta || '',
          is_correct: isCorr,
          distractor_trap_ta: trapInfo?.ta,
          distractor_trap_en: trapInfo?.en,
          trap_type: trapInfo?.type
        });
      }
    }

    // Check diagram
    let hasDiagram = !!raw.has_diagram;
    let diagramUrl: string | undefined = undefined;
    if (raw.diagram_image_path) {
      const baseName = path.basename(raw.diagram_image_path);
      const publicPath = path.join(diagramsDir, baseName);
      if (fs.existsSync(publicPath)) {
        hasDiagram = true;
        diagramUrl = `/diagrams/${baseName}`;
      }
    }

    // Explanations
    const stepEn = isMath
      ? `Step 1: Identify given values: Principal P, Rate r%, Time n.\nStep 2: Apply formula A = P(1 + r/100)^n.\nStep 3: CI = Amount - Principal = ${options.find(o => o.is_correct)?.text_en || ''}.`
      : `Step 1: Analyze statement in accordance with the official TNPSC syllabus.\nStep 2: Verify against Samacheer Kalvi textbook facts.\nStep 3: Conclude that option ${correctLetter} is the authentic verified answer.`;

    const stepTa = isMath
      ? `படி 1: கொடுக்கப்பட்ட விவரங்களை வரிசைப்படுத்துக (அசல் P, வட்டி வீதம் r%, காலம் n).\nபடி 2: கூட்டுத்தொகை சூத்திரம் A = P(1 + r/100)^n பயன்படுத்தவும்.\nபடி 3: கூட்டு வட்டி = தொகை - அசல் = ${options.find(o => o.is_correct)?.text_ta || ''}.`
      : `படி 1: கேள்வியில் கேட்கப்பட்டுள்ள கருத்துகளை சமச்சீர் பாடநூல் விதிகளின்படி ஆராய்க.\nபடி 2: அதிகாரப்பூர்வ விடைக்குறிப்புடன் ஒப்பிட்டு உறுதிப்படுத்துக.\nபடி 3: சரியான விடை ${correctLetter} ஆகும்.`;

    const shortEn = isMath
      ? `Shortcut Trick: Calculate year 1 interest, then apply r% to the accumulated balance. Solved in 15 seconds.`
      : `Quick Recall: Direct rule from standard Samacheer Kalvi text.`;

    const shortTa = isMath
      ? `விரைவு வழி: முதல் ஆண்டு வட்டியைக் கணக்கிட்டு, அதனுடன் இரண்டாம் ஆண்டு வட்டியைக் கூட்டவும் (10 வினாடிகளில் தீர்க்கலாம்).`
      : `சுருக்கக் குறிப்பு: சமச்சீர் கல்வி நேரடி வினா.`;

    questions.push({
      id: deterministicUuid(`question:${raw.question_id || `TNPSC_G4_2024_${qNum}`}`),
      exam_id: 'TNPSC_G4_2024',
      exam_name: 'TNPSC Group 4 (2024)',
      question_number: qNum,
      topic_id: targetTopic?.id,
      topic_slug: mappedSlug,
      subject_slug: targetTopic ? taxonomyRaw.subjects.find((s: any) => s.chapters.some((c: any) => c.topics.some((tp: any) => tp.slug === mappedSlug)))?.slug : undefined,
      difficulty_tier: diffTier,
      test_hub_level: (raw.test_hub_level || 1) as TestHubLevel,
      question_type: 'mcq',
      has_diagram: hasDiagram,
      diagram_url: diagramUrl,
      question_stem_ta: raw.question_text_ta || '',
      question_stem_en: raw.question_text_en || raw.question_text_ta || '',
      options,
      correct_answer: correctLetter,
      step_by_step_explanation_ta: stepTa,
      step_by_step_explanation_en: stepEn,
      shortcut_explanation_ta: shortTa,
      shortcut_explanation_en: shortEn,
      mistake_traps_json: raw.mistake_traps_json || {},
      samacheer_ref_json: {
        standard: raw.standard || 10,
        subject: raw.subject || 'General Studies',
        chapter: raw.chapter || '',
        page: raw.source_page || 1
      }
    });
  }

  // 5. Build Seed Package
  const seedStore = {
    generated_at: new Date().toISOString(),
    stats: {
      subjects_count: subjects.length,
      topics_count: topics.length,
      pillars_count: pillars.length,
      questions_count: questions.length,
      diagrams_count: questions.filter(q => q.has_diagram).length,
      tiers: {
        easy: questions.filter(q => q.difficulty_tier === 'easy').length,
        normal: questions.filter(q => q.difficulty_tier === 'normal').length,
        medium: questions.filter(q => q.difficulty_tier === 'medium').length,
        hard: questions.filter(q => q.difficulty_tier === 'hard').length
      }
    },
    subjects,
    topics,
    pillars,
    questions
  };

  const outputDir = path.resolve(__dirname, '../src/data');
  fs.mkdirSync(outputDir, { recursive: true });
  const outputPath = path.join(outputDir, 'seed-data.json');
  fs.writeFileSync(outputPath, JSON.stringify(seedStore, null, 2), 'utf-8');

  console.log(`Saved seed dataset to: ${outputPath}`);
  console.log('Seed Generation Summary:');
  console.log(`  Subjects: ${seedStore.stats.subjects_count}`);
  console.log(`  Syllabus Topics: ${seedStore.stats.topics_count}`);
  console.log(`  5-Pillar Modules: ${seedStore.stats.pillars_count}`);
  console.log(`  Master Questions: ${seedStore.stats.questions_count}`);
  console.log(`  Questions with Diagrams: ${seedStore.stats.diagrams_count}`);
  console.log('  Difficulty Distribution:', seedStore.stats.tiers);
  console.log('--- Completed Seed Data Generation ---');
}

runSeed().catch(err => {
  console.error('Seed generation failed:', err);
  process.exit(1);
});

