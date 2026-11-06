"""
Master Downloader for Samacheer Kalvi Textbooks (Classes 6 to 10)
Downloads official digital PDFs from SCERT CloudFront and State Board Google Drive archives.
Preserves original sources, verifies integrity with PyMuPDF, and updates textbooks_tracker.csv.
"""

import os
import sys
import re
import csv
import hashlib
import requests
import fitz

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
TRACKER_CSV = os.path.join(BASE_DIR, "aspirant-data", "tracker", "textbooks_tracker.csv")

# 1. Official CloudFront PDFs (Full Academic Year editions for Std 8, 9, 10)
CLOUDFRONT_BOOKS = [
    # Standard 8
    {
        "source_id": "SRC_TB_STD08_SCI_TA",
        "standard": 8, "subject": "Science", "medium": "Tamil", "term": "Annual",
        "title": "8th Science Tamil Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/8th_Science_Tamil%20Medium_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_08/science/tamil/std08_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD08_SCI_EN",
        "standard": 8, "subject": "Science", "medium": "English", "term": "Annual",
        "title": "8th Science English Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/8th_Science_English%20Medium_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_08/science/english/std08_sci_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD08_MAT_TA",
        "standard": 8, "subject": "Mathematics", "medium": "Tamil", "term": "Annual",
        "title": "8th Mathematics Tamil Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/8th_Maths_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_08/mathematics/tamil/std08_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD08_MAT_EN",
        "standard": 8, "subject": "Mathematics", "medium": "English", "term": "Annual",
        "title": "8th Mathematics English Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/8th_Maths_EM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_08/mathematics/english/std08_mat_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD08_SOC_TA",
        "standard": 8, "subject": "Social Science", "medium": "Tamil", "term": "Annual",
        "title": "8th Social Science Tamil Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/8th_Social%20Science_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_08/social_science/tamil/std08_soc_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD08_SOC_EN",
        "standard": 8, "subject": "Social Science", "medium": "English", "term": "Annual",
        "title": "8th Social Science English Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/8th_Social%20Science%20_EM%20_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_08/social_science/english/std08_soc_en.pdf"
    },
    # Standard 9
    {
        "source_id": "SRC_TB_STD09_SCI_TA",
        "standard": 9, "subject": "Science", "medium": "Tamil", "term": "Annual",
        "title": "9th Science Tamil Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/9th_Science_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_09/science/tamil/std09_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD09_SCI_EN",
        "standard": 9, "subject": "Science", "medium": "English", "term": "Annual",
        "title": "9th Science English Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/9th_Science_EM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_09/science/english/std09_sci_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD09_MAT_TA",
        "standard": 9, "subject": "Mathematics", "medium": "Tamil", "term": "Annual",
        "title": "9th Mathematics Tamil Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/9th_Maths_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_09/mathematics/tamil/std09_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD09_MAT_EN",
        "standard": 9, "subject": "Mathematics", "medium": "English", "term": "Annual",
        "title": "9th Mathematics English Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/9th_Maths_EM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_09/mathematics/english/std09_mat_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD09_SOC_TA",
        "standard": 9, "subject": "Social Science", "medium": "Tamil", "term": "Annual",
        "title": "9th Social Science Tamil Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/9th_Social%20Science_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_09/social_science/tamil/std09_soc_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD09_SOC_EN",
        "standard": 9, "subject": "Social Science", "medium": "English", "term": "Annual",
        "title": "9th Social Science English Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/9th_Social%20Science_EM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_09/social_science/english/std09_soc_en.pdf"
    },
    # Standard 10
    {
        "source_id": "SRC_TB_STD10_SCI_TA",
        "standard": 10, "subject": "Science", "medium": "Tamil", "term": "Annual",
        "title": "10th Science Tamil Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/10th_Science_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_10/science/tamil/std10_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD10_SCI_EN",
        "standard": 10, "subject": "Science", "medium": "English", "term": "Annual",
        "title": "10th Science English Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/10th_Science_EM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_10/science/english/std10_sci_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD10_SOC_TA",
        "standard": 10, "subject": "Social Science", "medium": "Tamil", "term": "Annual",
        "title": "10th Social Science Tamil Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/10th_Social%20Science_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_10/social_science/tamil/std10_soc_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD10_SOC_EN",
        "standard": 10, "subject": "Social Science", "medium": "English", "term": "Annual",
        "title": "10th Social Science English Medium (Full Year)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/10th_Social%20Science_EM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_10/social_science/english/std10_soc_en.pdf"
    },
]

# 2. Google Drive Source IDs (Standards 6, 7 Terms 1-3, and 10 Maths)
GDRIVE_BOOKS = [
    # Standard 6 - Term 1
    {
        "source_id": "SRC_TB_STD06_T1_SCI_TA",
        "standard": 6, "subject": "Science", "medium": "Tamil", "term": "Term 1",
        "title": "6th Science Term 1 (Tamil)",
        "gdrive_id": "1HeN_3ffnP9A3LsQ8aq8UKtOg-Yf5mumb",
        "dest": "aspirant-data/sources/textbooks/standard_06/science/tamil/std06_t1_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T1_SCI_EN",
        "standard": 6, "subject": "Science", "medium": "English", "term": "Term 1",
        "title": "6th Science Term 1 (English)",
        "gdrive_id": "1MNffWH1uuujW9LsRneDOCY8g6H0-RsEz",
        "dest": "aspirant-data/sources/textbooks/standard_06/science/english/std06_t1_sci_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T1_SOC_TA",
        "standard": 6, "subject": "Social Science", "medium": "Tamil", "term": "Term 1",
        "title": "6th Social Science Term 1 (Tamil)",
        "gdrive_id": "1xz06ozIbOQT4LyUlKj5-ik12VFYIRFKC",
        "dest": "aspirant-data/sources/textbooks/standard_06/social_science/tamil/std06_t1_soc_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T1_SOC_EN",
        "standard": 6, "subject": "Social Science", "medium": "English", "term": "Term 1",
        "title": "6th Social Science Term 1 (English)",
        "gdrive_id": "1WJn-q7WYeqQ2sSCluUCji3XoMZevh0kv",
        "dest": "aspirant-data/sources/textbooks/standard_06/social_science/english/std06_t1_soc_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T1_MAT_TA",
        "standard": 6, "subject": "Mathematics", "medium": "Tamil", "term": "Term 1",
        "title": "6th Mathematics Term 1 (Tamil)",
        "gdrive_id": "1a2cjzkMTSC1yXxPH-X3nvm0yXxhKYEaS",
        "dest": "aspirant-data/sources/textbooks/standard_06/mathematics/tamil/std06_t1_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T1_MAT_EN",
        "standard": 6, "subject": "Mathematics", "medium": "English", "term": "Term 1",
        "title": "6th Mathematics Term 1 (English)",
        "gdrive_id": "1kob9vr4Q8r4ZOrDmr-nC11DWlm76FDKB",
        "dest": "aspirant-data/sources/textbooks/standard_06/mathematics/english/std06_t1_mat_en.pdf"
    },

    # Standard 6 - Term 2
    {
        "source_id": "SRC_TB_STD06_T2_SCI_TA",
        "standard": 6, "subject": "Science", "medium": "Tamil", "term": "Term 2",
        "title": "6th Science Term 2 (Tamil)",
        "gdrive_id": "1z8NtNrp0uqYsNSVLCVwCnLrW5uJB7pvc",
        "dest": "aspirant-data/sources/textbooks/standard_06/science/tamil/std06_t2_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T2_SCI_EN",
        "standard": 6, "subject": "Science", "medium": "English", "term": "Term 2",
        "title": "6th Science Term 2 (English)",
        "gdrive_id": "1qgd4KO23frMWGpKFNYW5yKM-8nwAAt_b",
        "dest": "aspirant-data/sources/textbooks/standard_06/science/english/std06_t2_sci_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T2_SOC_TA",
        "standard": 6, "subject": "Social Science", "medium": "Tamil", "term": "Term 2",
        "title": "6th Social Science Term 2 (Tamil)",
        "gdrive_id": "1Q87SpVWx0D64OAnuM7goGASkPCRIIpBG",
        "dest": "aspirant-data/sources/textbooks/standard_06/social_science/tamil/std06_t2_soc_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T2_SOC_EN",
        "standard": 6, "subject": "Social Science", "medium": "English", "term": "Term 2",
        "title": "6th Social Science Term 2 (English)",
        "gdrive_id": "152VLmu2VZcCh7_EnkbPOjEOHHizLvnNU",
        "dest": "aspirant-data/sources/textbooks/standard_06/social_science/english/std06_t2_soc_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T2_MAT_TA",
        "standard": 6, "subject": "Mathematics", "medium": "Tamil", "term": "Term 2",
        "title": "6th Mathematics Term 2 (Tamil)",
        "gdrive_id": "1tgN9ejhtBWPcFzZR8_bJ8waqeJIC4PuX",
        "dest": "aspirant-data/sources/textbooks/standard_06/mathematics/tamil/std06_t2_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T2_MAT_EN",
        "standard": 6, "subject": "Mathematics", "medium": "English", "term": "Term 2",
        "title": "6th Mathematics Term 2 (English)",
        "gdrive_id": "11CojQwk9eoK6sMAFizBbhkHbNB3EUTGj",
        "dest": "aspirant-data/sources/textbooks/standard_06/mathematics/english/std06_t2_mat_en.pdf"
    },

    # Standard 6 - Term 3
    {
        "source_id": "SRC_TB_STD06_T3_SCI_TA",
        "standard": 6, "subject": "Science", "medium": "Tamil", "term": "Term 3",
        "title": "6th Science Term 3 (Tamil)",
        "gdrive_id": "1V6nnO3ARfkAcSS6Emrt3g8eyAyY4QJqW",
        "dest": "aspirant-data/sources/textbooks/standard_06/science/tamil/std06_t3_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T3_SCI_EN",
        "standard": 6, "subject": "Science", "medium": "English", "term": "Term 3",
        "title": "6th Science Term 3 (English)",
        "gdrive_id": "1vqOdWwPcqzhAp2JJRJo3zwhXujBJ8Zes",
        "dest": "aspirant-data/sources/textbooks/standard_06/science/english/std06_t3_sci_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T3_SOC_TA",
        "standard": 6, "subject": "Social Science", "medium": "Tamil", "term": "Term 3",
        "title": "6th Social Science Term 3 (Tamil)",
        "gdrive_id": "1rSWywqBgNDqQRFabnYECq6o73YleuOoa",
        "dest": "aspirant-data/sources/textbooks/standard_06/social_science/tamil/std06_t3_soc_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T3_SOC_EN",
        "standard": 6, "subject": "Social Science", "medium": "English", "term": "Term 3",
        "title": "6th Social Science Term 3 (English)",
        "gdrive_id": "1naTkL2uwerLgSmDrn1R6CjdPZveHcx8H",
        "dest": "aspirant-data/sources/textbooks/standard_06/social_science/english/std06_t3_soc_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T3_MAT_TA",
        "standard": 6, "subject": "Mathematics", "medium": "Tamil", "term": "Term 3",
        "title": "6th Mathematics Term 3 (Tamil)",
        "gdrive_id": "14pP6nnWIpEons5XFlg1P5KJvGOSDa76j",
        "dest": "aspirant-data/sources/textbooks/standard_06/mathematics/tamil/std06_t3_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD06_T3_MAT_EN",
        "standard": 6, "subject": "Mathematics", "medium": "English", "term": "Term 3",
        "title": "6th Mathematics Term 3 (English)",
        "gdrive_id": "1YIDLBVpyMZwdO8TXdPnLgvRlddPCNxxe",
        "dest": "aspirant-data/sources/textbooks/standard_06/mathematics/english/std06_t3_mat_en.pdf"
    },

    # Standard 7 - Term 1
    {
        "source_id": "SRC_TB_STD07_T1_SCI_TA",
        "standard": 7, "subject": "Science", "medium": "Tamil", "term": "Term 1",
        "title": "7th Science Term 1 (Tamil)",
        "gdrive_id": "1HJ34uBhBcXcYYVLBP3MP0y7UPZDEHDA5",
        "dest": "aspirant-data/sources/textbooks/standard_07/science/tamil/std07_t1_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T1_SCI_EN",
        "standard": 7, "subject": "Science", "medium": "English", "term": "Term 1",
        "title": "7th Science Term 1 (English)",
        "gdrive_id": "1Y4NbNZqZOJtCZXW87hDRLJQ3C7x1Zl7o",
        "dest": "aspirant-data/sources/textbooks/standard_07/science/english/std07_t1_sci_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T1_SOC_TA",
        "standard": 7, "subject": "Social Science", "medium": "Tamil", "term": "Term 1",
        "title": "7th Social Science Term 1 (Tamil)",
        "gdrive_id": "18c2c4DhrponI63IPPbniA-fqdvZB_whC",
        "dest": "aspirant-data/sources/textbooks/standard_07/social_science/tamil/std07_t1_soc_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T1_SOC_EN",
        "standard": 7, "subject": "Social Science", "medium": "English", "term": "Term 1",
        "title": "7th Social Science Term 1 (English)",
        "gdrive_id": "1fMrlLG9nhcCpEi7tozJ7RQb1LeFuvTTY",
        "dest": "aspirant-data/sources/textbooks/standard_07/social_science/english/std07_t1_soc_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T1_MAT_TA",
        "standard": 7, "subject": "Mathematics", "medium": "Tamil", "term": "Term 1",
        "title": "7th Mathematics Term 1 (Tamil)",
        "gdrive_id": "1GUfYf_snY2kd5LVN81V15E1Vxtnj6sse",
        "dest": "aspirant-data/sources/textbooks/standard_07/mathematics/tamil/std07_t1_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T1_MAT_EN",
        "standard": 7, "subject": "Mathematics", "medium": "English", "term": "Term 1",
        "title": "7th Mathematics Term 1 (English)",
        "gdrive_id": "1bpenRUx9usbrPjipYqK8kYUOfv3Tiymg",
        "dest": "aspirant-data/sources/textbooks/standard_07/mathematics/english/std07_t1_mat_en.pdf"
    },

    # Standard 7 - Term 2
    {
        "source_id": "SRC_TB_STD07_T2_SCI_TA",
        "standard": 7, "subject": "Science", "medium": "Tamil", "term": "Term 2",
        "title": "7th Science Term 2 (Tamil)",
        "gdrive_id": "1irDvwgqKUcEs2FvKRD_lOzxJRk0IXNmw",
        "dest": "aspirant-data/sources/textbooks/standard_07/science/tamil/std07_t2_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T2_SCI_EN",
        "standard": 7, "subject": "Science", "medium": "English", "term": "Term 2",
        "title": "7th Science Term 2 (English)",
        "gdrive_id": "106M_WS1ythsrrCPwuIwq0uQpMHxnFqi2",
        "dest": "aspirant-data/sources/textbooks/standard_07/science/english/std07_t2_sci_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T2_SOC_TA",
        "standard": 7, "subject": "Social Science", "medium": "Tamil", "term": "Term 2",
        "title": "7th Social Science Term 2 (Tamil)",
        "gdrive_id": "1LGe8DxtAJ4d2J5PDbhyig1g_y0ibjAWn",
        "dest": "aspirant-data/sources/textbooks/standard_07/social_science/tamil/std07_t2_soc_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T2_SOC_EN",
        "standard": 7, "subject": "Social Science", "medium": "English", "term": "Term 2",
        "title": "7th Social Science Term 2 (English)",
        "gdrive_id": "1Qstuyhs87a12jmgEEmBSUFrofJ_LAuxQ",
        "dest": "aspirant-data/sources/textbooks/standard_07/social_science/english/std07_t2_soc_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T2_MAT_TA",
        "standard": 7, "subject": "Mathematics", "medium": "Tamil", "term": "Term 2",
        "title": "7th Mathematics Term 2 (Tamil)",
        "gdrive_id": "1GZbFWcjO24kvO-1jocR6LmS6f3PZ0wSe",
        "dest": "aspirant-data/sources/textbooks/standard_07/mathematics/tamil/std07_t2_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T2_MAT_EN",
        "standard": 7, "subject": "Mathematics", "medium": "English", "term": "Term 2",
        "title": "7th Mathematics Term 2 (English)",
        "gdrive_id": "1Y9eQz3IRI6TM2ivgbMWZK-vfD2ZsVhjE",
        "dest": "aspirant-data/sources/textbooks/standard_07/mathematics/english/std07_t2_mat_en.pdf"
    },

    # Standard 7 - Term 3
    {
        "source_id": "SRC_TB_STD07_T3_SCI_TA",
        "standard": 7, "subject": "Science", "medium": "Tamil", "term": "Term 3",
        "title": "7th Science Term 3 (Tamil)",
        "gdrive_id": "1s0z8bTMTNFckoc1JhDzXj3jWPyhDoZIc",
        "dest": "aspirant-data/sources/textbooks/standard_07/science/tamil/std07_t3_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T3_SCI_EN",
        "standard": 7, "subject": "Science", "medium": "English", "term": "Term 3",
        "title": "7th Science Term 3 (English)",
        "gdrive_id": "1iXXylFUBEowbyeMxbImtSZ2FROCONNs2",
        "dest": "aspirant-data/sources/textbooks/standard_07/science/english/std07_t3_sci_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T3_SOC_TA",
        "standard": 7, "subject": "Social Science", "medium": "Tamil", "term": "Term 3",
        "title": "7th Social Science Term 3 (Tamil)",
        "gdrive_id": "1x9o_BQ94A-bkMkV5rgd9h8pgnhd0x5Lj",
        "dest": "aspirant-data/sources/textbooks/standard_07/social_science/tamil/std07_t3_soc_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T3_SOC_EN",
        "standard": 7, "subject": "Social Science", "medium": "English", "term": "Term 3",
        "title": "7th Social Science Term 3 (English)",
        "gdrive_id": "1M6D4vbBReagaN81oUKd0HJ_tMELUz7tr",
        "dest": "aspirant-data/sources/textbooks/standard_07/social_science/english/std07_t3_soc_en.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T3_MAT_TA",
        "standard": 7, "subject": "Mathematics", "medium": "Tamil", "term": "Term 3",
        "title": "7th Mathematics Term 3 (Tamil)",
        "gdrive_id": "1FnM_uDZWGovT-c_QpiyUjEcuIZr4VsUG",
        "dest": "aspirant-data/sources/textbooks/standard_07/mathematics/tamil/std07_t3_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD07_T3_MAT_EN",
        "standard": 7, "subject": "Mathematics", "medium": "English", "term": "Term 3",
        "title": "7th Mathematics Term 3 (English)",
        "gdrive_id": "1rCRy-TadMRQJDcvhuGTkhleqTEhMmZSH",
        "dest": "aspirant-data/sources/textbooks/standard_07/mathematics/english/std07_t3_mat_en.pdf"
    },

    # Standard 10 - Mathematics
    {
        "source_id": "SRC_TB_STD10_MAT_TA",
        "standard": 10, "subject": "Mathematics", "medium": "Tamil", "term": "Annual",
        "title": "10th Mathematics Tamil Medium (Full Year)",
        "gdrive_id": "1BLAJHjMzbBuYesS2qL6NDEl7Tf3xmNBC",
        "dest": "aspirant-data/sources/textbooks/standard_10/mathematics/tamil/std10_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD10_MAT_EN",
        "standard": 10, "subject": "Mathematics", "medium": "English", "term": "Annual",
        "title": "10th Mathematics English Medium (Full Year)",
        "gdrive_id": "13XJXdPhuGqU3BG3BPrsmzZwUUFOuH6Of",
        "dest": "aspirant-data/sources/textbooks/standard_10/mathematics/english/std10_mat_en.pdf"
    }
]

def download_gdrive(file_id, full_dest, title):
    url = "https://docs.google.com/uc?export=download"
    session = requests.Session()
    try:
        r = session.get(url, params={"id": file_id}, stream=True, timeout=20)
        token = None
        for k, v in r.cookies.items():
            if k.startswith("download_warning"):
                token = v
                break
        if not token:
            m = re.search(r"confirm=([0-9A-Za-z_]+)", r.text)
            if m:
                token = m.group(1)
        if token:
            r = session.get(url, params={"id": file_id, "confirm": token}, stream=True, timeout=30)

        if r.status_code == 200:
            total = 0
            with open(full_dest, "wb") as f:
                for chunk in r.iter_content(chunk_size=131072):
                    if chunk:
                        f.write(chunk)
                        total += len(chunk)
            print(f"  ✓ Downloaded {total:,} bytes")
            return True
        else:
            print(f"  ✕ GDrive returned HTTP {r.status_code}")
            return False
    except Exception as e:
        print(f"  ✕ Download error: {e}")
        return False

def download_direct(url, full_dest, title):
    try:
        r = requests.get(url, stream=True, timeout=45)
        if r.status_code == 200:
            total = 0
            with open(full_dest, "wb") as f:
                for chunk in r.iter_content(chunk_size=131072):
                    if chunk:
                        f.write(chunk)
                        total += len(chunk)
            print(f"  ✓ Downloaded {total:,} bytes")
            return True
        else:
            print(f"  ✕ HTTP {r.status_code} for {url}")
            return False
    except Exception as e:
        print(f"  ✕ Download error: {e}")
        return False

def compute_sha256(filepath):
    hasher = hashlib.sha256()
    with open(filepath, "rb") as f:
        while chunk := f.read(65536):
            hasher.update(chunk)
    return hasher.hexdigest()

def update_tracker(records):
    header = [
        "source_id", "standard", "subject", "medium", "term",
        "edition_year", "title", "file_name", "file_path",
        "file_size_bytes", "pages", "sha256_checksum",
        "source_url", "collection_status", "extraction_status"
    ]
    with open(TRACKER_CSV, "w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=header)
        writer.writeheader()
        for rec in records:
            writer.writerow(rec)
    print(f"\n📊 Updated textbooks_tracker.csv with {len(records)} entries.")

def main():
    print("=" * 85)
    print("🚀 ASPIRANT PHASE 1: COMPREHENSIVE TEXTBOOK COLLECTION (CLASSES 6 - 10)")
    print("=" * 85)

    all_books = []
    # Merge both collections
    for b in CLOUDFRONT_BOOKS:
        b["type"] = "direct"
        all_books.append(b)
    for b in GDRIVE_BOOKS:
        b["type"] = "gdrive"
        b["url"] = f"https://drive.google.com/file/d/{b['gdrive_id']}/view"
        all_books.append(b)

    tracker_records = []
    success_count = 0

    for idx, item in enumerate(all_books, 1):
        full_dest = os.path.join(BASE_DIR, item["dest"])
        os.makedirs(os.path.dirname(full_dest), exist_ok=True)
        filename = os.path.basename(full_dest)

        print(f"\n[{idx}/{len(all_books)}] Std {item['standard']} | {item['subject']} ({item['medium']}) - {item['term']}")
        print(f"  Title: {item['title']}")
        print(f"  Target: {item['dest']}")

        # Check existing validity (> 500 KB and valid PDF)
        valid = False
        if os.path.exists(full_dest) and os.path.getsize(full_dest) > 500000:
            try:
                doc = fitz.open(full_dest)
                pages = len(doc)
                doc.close()
                if pages > 0:
                    valid = True
                    print(f"  ✓ Already downloaded & verified ({os.path.getsize(full_dest):,} bytes, {pages} pages)")
            except Exception:
                valid = False

        if not valid:
            if item["type"] == "direct":
                ok = download_direct(item["url"], full_dest, item["title"])
            else:
                ok = download_gdrive(item["gdrive_id"], full_dest, item["title"])

            if ok and os.path.exists(full_dest):
                try:
                    doc = fitz.open(full_dest)
                    pages = len(doc)
                    doc.close()
                    valid = (pages > 0)
                    print(f"  ✓ Verified PDF: {pages} pages")
                except Exception as e:
                    print(f"  ✕ File corrupted: {e}")
                    valid = False

        status = "Collected" if valid else "Failed"
        ext_status = "Pending"
        size = os.path.getsize(full_dest) if os.path.exists(full_dest) else 0
        pages = 0
        checksum = ""
        if valid:
            success_count += 1
            try:
                doc = fitz.open(full_dest)
                pages = len(doc)
                doc.close()
            except:
                pass
            checksum = compute_sha256(full_dest)

        tracker_records.append({
            "source_id": item["source_id"],
            "standard": item["standard"],
            "subject": item["subject"],
            "medium": item["medium"],
            "term": item["term"],
            "edition_year": "2024-2025",
            "title": item["title"],
            "file_name": filename,
            "file_path": item["dest"],
            "file_size_bytes": size,
            "pages": pages,
            "sha256_checksum": checksum,
            "source_url": item["url"],
            "collection_status": status,
            "extraction_status": ext_status
        })

    update_tracker(tracker_records)
    print("\n" + "=" * 85)
    print(f"🏁 COMPLETED: {success_count}/{len(all_books)} textbooks verified on local disk.")
    print("=" * 85)

if __name__ == "__main__":
    main()

