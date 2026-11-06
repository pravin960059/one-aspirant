from typing import List, Dict, Any

class SocialScienceParser:
    """
    Structured syllabus definition for Standard 10 Social Science
    (History, Geography, Civics/Polity, Economics).
    Directly aligns with TNPSC Group 1, Group 2, Group 2A, and Group 4 syllabus.
    """

    UNITS = [
        # --- HISTORY ---
        {"unit": 101, "subject": "History", "title": "Social and Religious Reform Movements in 19th Century", "title_ta": "19ஆம் நூற்றாண்டில் சமூக சமய சீர்திருத்த இயக்கங்கள்", "topics": [
            "Brahmo Samaj & Raja Rammohan Roy", "Prarthana Samaj & Arya Samaj", "Ramakrishna Mission & Swami Vivekananda", "Theosophical Society", "Jyotiba Phule & Narayana Guru", "Ramalinga Adigal (Vallalar) & Vaikunda Swamigal", "Iyothee Thass Pandithar"
        ]},
        {"unit": 102, "subject": "History", "title": "Early Uprisings against British Rule in Tamil Nadu", "title_ta": "ஆங்கிலேய ஆட்சிக்கு எதிராக தமிழகத்தில் நிகழ்ந்த தொடக்ககால கிளர்ச்சிகள்", "topics": [
            "Palayakkarar System & Resistance", "Puli Thevar Rebellion", "Velu Nachiyar - Sivagangai", "Veerapandiya Kattabomman", "Dheeran Chinnamalai", "Vellore Revolt of 1806"
        ]},
        {"unit": 103, "subject": "History", "title": "Freedom Struggle in Tamil Nadu", "title_ta": "தமிழ்நாட்டில் விடுதலைப் போராட்டம்", "topics": [
            "Madras Native Association & Madras Mahajana Sabha", "Swadeshi Movement in Tamil Nadu (V.O. Chidambaram, Subramania Bharati)", "Non-Cooperation Movement in Tamil Nadu (Rajaji, Periyar)", "Salt Satyagraha in Vedaranyam", "Quit India Movement in Tamil Nadu"
        ]},
        {"unit": 104, "subject": "History", "title": "Social Transformation in Tamil Nadu", "title_ta": "தமிழ்நாட்டில் சமூக மாற்றங்கள்", "topics": [
            "Justice Party & Non-Brahmin Manifesto", "Self-Respect Movement & E.V.R. Periyar", "Language Agitation of 1937", "Women's Liberation and Rights (Dr. Muthulakshmi Reddy, Moovalur Ramamirtham)"
        ]},

        # --- GEOGRAPHY ---
        {"unit": 201, "subject": "Geography", "title": "India - Location, Relief and Drainage", "title_ta": "இந்தியா - அமைவிடம், நிலத்தோற்றம் மற்றும் வடிகாலமைப்பு", "topics": [
            "Location and Extent of India", "Northern Mountains (Himalayas)", "Northern Great Plains", "Peninsular Plateau", "Coastal Plains and Islands", "Himalayan and Peninsular River Systems"
        ]},
        {"unit": 202, "subject": "Geography", "title": "Climate and Natural Vegetation of India", "title_ta": "இந்தியக் காலநிலை மற்றும் இயற்கை தாவரங்கள்", "topics": [
            "Factors Affecting Indian Climate", "Monsoon System (Southwest & Northeast Monsoons)", "Rainfall Distribution", "Natural Vegetation & Forest Types", "Wildlife and Biosphere Reserves"
        ]},
        {"unit": 203, "subject": "Geography", "title": "Physical & Human Geography of Tamil Nadu", "title_ta": "தமிழ்நாடு - இயற்கை மற்றும் மானுடப் புவியியல்", "topics": [
            "Western & Eastern Ghats of Tamil Nadu", "Plateaus, Plains and Coastal Regions of Tamil Nadu", "River Systems (Cauvery, Vaigai, Thamirabarani)", "Agriculture, Irrigation and Major Crops", "Minerals and Industries in Tamil Nadu"
        ]},

        # --- CIVICS / POLITY ---
        {"unit": 301, "subject": "Indian Polity", "title": "Indian Constitution", "title_ta": "இந்திய அரசியலமைப்பு", "topics": [
            "Making and Salient Features of Constitution", "Preamble of the Constitution", "Citizenship (Part II, Articles 5-11)", "Fundamental Rights (Part III, Articles 12-35)", "Directive Principles of State Policy (Part IV, Articles 36-51)", "Fundamental Duties (Part IV-A, Article 51A)", "Constitutional Amendments (Article 368)"
        ]},
        {"unit": 302, "subject": "Indian Polity", "title": "Central Government", "title_ta": "மத்திய அரசு", "topics": [
            "President of India (Powers, Election, Term)", "Vice President of India", "Prime Minister and Council of Ministers", "Parliament of India (Lok Sabha & Rajya Sabha)", "Supreme Court of India (Jurisdiction and Powers)"
        ]},
        {"unit": 303, "subject": "Indian Polity", "title": "State Government", "title_ta": "மாநில அரசு", "topics": [
            "Governor (Appointment, Powers, Functions)", "Chief Minister and Council of Ministers", "State Legislature (Legislative Assembly & Council)", "High Courts in India"
        ]},

        # --- ECONOMICS ---
        {"unit": 401, "subject": "Economics", "title": "Gross Domestic Product and its Growth", "title_ta": "மொத்த உள்நாட்டு உற்பத்தி மற்றும் அதன் வளர்ச்சி", "topics": [
            "Concept of GDP, GNP, NNP and Per Capita Income", "Primary, Secondary and Tertiary Sectors", "Contribution of Sectors to Indian GDP", "Economic Growth vs Economic Development"
        ]},
        {"unit": 402, "subject": "Economics", "title": "Government and Taxes", "title_ta": "அரசாங்கமும் வரிகளும்", "topics": [
            "Role of Government in Economy", "Direct Taxes (Income Tax, Corporate Tax)", "Indirect Taxes & Goods and Services Tax (GST)", "Black Money and Tax Evasion"
        ]}
    ]

    def build_syllabus(self) -> Dict[str, Any]:
        """
        Builds complete validated syllabus data for Social Science.
        """
        chapters = []
        for u in self.UNITS:
            u_num = u["unit"]
            ch_data = {
                "chapter_number": u_num,
                "unit_number": u_num,
                "unit_title": u["title"],
                "unit_title_ta": u["title_ta"],
                "subject": u["subject"],
                "title": u["title"],
                "title_ta": u["title_ta"],
                "topics": [
                    {
                        "topic_code": f"10_SOC_{u_num}_{t_idx+1:02d}",
                        "name": top,
                        "concepts": [
                            {
                                "title": top,
                                "content": f"Educational notes, historical facts, and governance concepts for {top} in {u['title']}."
                            }
                        ]
                    }
                    for t_idx, top in enumerate(u["topics"])
                ]
            }
            chapters.append(ch_data)

        return {
            "standard": 10,
            "subject": "Social Science",
            "medium": "Bilingual (English & Tamil)",
            "chapters": chapters
        }

