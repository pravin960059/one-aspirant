import subprocess
import json
import os
import sys
import base64
import time

PROJECT_ID = "5911242069496253114"
API_KEY = os.environ.get("STITCH_API_KEY", "")  # set STITCH_API_KEY env var; never commit keys
URL = "https://stitch.googleapis.com/mcp"

SCREENS = [
    {
        "index": 1,
        "id": "7822baf59e5444359262b1b21ccad463",
        "title": "Study & PYQ Practice Workspace",
        "slug": "01_study_and_pyq_practice_workspace",
        "device": "DESKTOP"
    },
    {
        "index": 2,
        "id": "d0d936579bb241e28dd6f3c79ef109d6",
        "title": "Mobile English-First Login & OTP Onboarding",
        "slug": "02_mobile_english_first_login_and_otp_onboarding",
        "device": "MOBILE"
    },
    {
        "index": 3,
        "id": "0cd50f34c09a4d06ba960df14ce60325",
        "title": "English-First Login & OTP Onboarding",
        "slug": "03_english_first_login_and_otp_onboarding",
        "device": "DESKTOP"
    },
    {
        "index": 4,
        "id": "990bc7acbdeb4650b1aa0c4131b778a9",
        "title": "AI Mistake Telemetry & Spaced Repetition",
        "slug": "04_ai_mistake_telemetry_and_spaced_repetition",
        "device": "DESKTOP"
    },
    {
        "index": 5,
        "id": "bc99b6d5021e4d6280c21f3693715b7b",
        "title": "Admin Matrix Studio",
        "slug": "05_admin_matrix_studio",
        "device": "DESKTOP"
    },
    {
        "index": 6,
        "id": "97b04b0fd2e14576b553d95922385a5a",
        "title": "Timed Full-Length OMR Mock Exam Simulator",
        "slug": "06_timed_full_length_omr_mock_exam_simulator",
        "device": "DESKTOP"
    },
    {
        "index": 7,
        "id": "1c400f38abbb43ec994d0448f474092a",
        "title": "Mobile Study & PYQ Practice Workspace",
        "slug": "07_mobile_study_and_pyq_practice_workspace",
        "device": "MOBILE"
    },
    {
        "index": 8,
        "id": "9f8b1fe5a10f4c5482b3ff5481f4942b",
        "title": "Mobile Timed OMR Mock Exam Simulator",
        "slug": "08_mobile_timed_omr_mock_exam_simulator",
        "device": "MOBILE"
    },
    {
        "index": 9,
        "id": "e21881e8e0874d0482246ae72206535c",
        "title": "Mobile AI Mistake Telemetry & Spaced Repetition",
        "slug": "09_mobile_ai_mistake_telemetry_and_spaced_repetition",
        "device": "MOBILE"
    },
    {
        "index": 10,
        "id": "7f17b0c494424fb6b1b944e14c691513",
        "title": "Mobile Rough Work & Writing Board",
        "slug": "10_mobile_rough_work_and_writing_board",
        "device": "MOBILE"
    }
]

# Output directories
STITCH_DIR = os.path.abspath(".stitch")
DESIGNS_DIR = os.path.join(STITCH_DIR, "designs")
ARTIFACT_DIR = r"C:\Users\pravi\.gemini\antigravity\brain\47530dfa-4166-4c33-b6d1-a87d34f7bcf0\stitch_previews"

os.makedirs(DESIGNS_DIR, exist_ok=True)
os.makedirs(ARTIFACT_DIR, exist_ok=True)

cmd = f'npx.cmd -y mcp-remote {URL} --header "X-Goog-Api-Key: {API_KEY}"'
print(f"Connecting to Stitch MCP server: {URL}...", flush=True)

proc = subprocess.Popen(
    cmd,
    stdin=subprocess.PIPE,
    stdout=subprocess.PIPE,
    stderr=subprocess.PIPE,
    text=True,
    shell=True,
    bufsize=1
)

def send_msg(msg):
    data = json.dumps(msg)
    proc.stdin.write(data + "\n")
    proc.stdin.flush()

def read_msg():
    line = proc.stdout.readline()
    if not line:
        return None
    return json.loads(line)

# 1. Initialize MCP connection
send_msg({
    "jsonrpc": "2.0",
    "id": 1,
    "method": "initialize",
    "params": {
        "protocolVersion": "2024-11-05",
        "capabilities": {},
        "clientInfo": {"name": "stitch-downloader", "version": "1.0"}
    }
})

resp = read_msg()
server_info = resp.get("result", {}).get("serverInfo", {})
print(f"Connected successfully to {server_info.get('name', 'Stitch MCP')}!", flush=True)

send_msg({
    "jsonrpc": "2.0",
    "method": "notifications/initialized",
    "params": {}
})

req_id = 10

def call_tool(tool_name, arguments):
    global req_id
    req_id += 1
    send_msg({
        "jsonrpc": "2.0",
        "id": req_id,
        "method": "tools/call",
        "params": {
            "name": tool_name,
            "arguments": arguments
        }
    })
    res = read_msg()
    if not res or "error" in res:
        err = res.get("error") if res else "No response"
        raise RuntimeError(f"Tool {tool_name} error: {err}")
    content = res.get("result", {}).get("content", [])
    if content and len(content) > 0:
        raw_text = content[0].get("text", "")
        return json.loads(raw_text)
    return {}

download_manifest = []

for sc in SCREENS:
    screen_id = sc["id"]
    title = sc["title"]
    slug = sc["slug"]
    print(f"\n[{sc['index']}/10] Processing Screen: {title} ({screen_id})...", flush=True)

    # 1. Download HTML Code
    html_entry_name = f"projects/{PROJECT_ID}/screens/{screen_id}/fileEntries/html"
    print(f"  -> Downloading HTML code...", flush=True)
    html_result = call_tool("download_file", {"name": html_entry_name})
    html_content = html_result.get("html", "")

    html_file_slug = os.path.join(DESIGNS_DIR, f"{slug}.html")
    html_file_id = os.path.join(DESIGNS_DIR, f"{screen_id}.html")

    with open(html_file_slug, "w", encoding="utf-8") as f:
        f.write(html_content)
    with open(html_file_id, "w", encoding="utf-8") as f:
        f.write(html_content)

    print(f"     Saved HTML ({len(html_content):,} chars) to {os.path.basename(html_file_slug)}", flush=True)

    # 2. Download Screenshot Image
    img_entry_name = f"projects/{PROJECT_ID}/screens/{screen_id}/fileEntries/screenshot"
    print(f"  -> Downloading Screenshot image...", flush=True)
    img_result = call_tool("download_file", {"name": img_entry_name})
    img_base64 = img_result.get("image", "")
    img_metadata = img_result.get("image_metadata", {})

    png_file_slug = os.path.join(DESIGNS_DIR, f"{slug}.png")
    png_file_id = os.path.join(DESIGNS_DIR, f"{screen_id}.png")
    png_artifact_file = os.path.join(ARTIFACT_DIR, f"{slug}.png")

    if img_base64:
        img_bytes = base64.b64decode(img_base64)
        with open(png_file_slug, "wb") as f:
            f.write(img_bytes)
        with open(png_file_id, "wb") as f:
            f.write(img_bytes)
        with open(png_artifact_file, "wb") as f:
            f.write(img_bytes)
        print(f"     Saved Screenshot ({len(img_bytes):,} bytes, {img_metadata.get('width')}x{img_metadata.get('height')}) to {os.path.basename(png_file_slug)}", flush=True)
    else:
        print(f"     Warning: No image bytes returned for {title}!", flush=True)

    download_manifest.append({
        "index": sc["index"],
        "id": screen_id,
        "title": title,
        "slug": slug,
        "device": sc["device"],
        "html_path": html_file_slug,
        "png_path": png_file_slug,
        "artifact_png_path": png_artifact_file,
        "html_size_chars": len(html_content),
        "png_size_bytes": len(img_bytes) if img_base64 else 0,
        "dimensions": f"{img_metadata.get('width', '')}x{img_metadata.get('height', '')}"
    })

# Save manifest to .stitch/metadata.json
metadata = {
    "projectId": PROJECT_ID,
    "title": "One Percent Aspirants UI System",
    "updatedAt": time.strftime("%Y-%m-%d %H:%M:%S"),
    "screensCount": len(download_manifest),
    "screens": download_manifest
}

with open(os.path.join(STITCH_DIR, "metadata.json"), "w", encoding="utf-8") as f:
    json.dump(metadata, f, indent=2)

print("\n" + "="*70, flush=True)
print("SUCCESS: All 10 Stitch Screens (HTML + PNG) successfully retrieved!", flush=True)
print(f"Saved into: {DESIGNS_DIR}", flush=True)
print("="*70, flush=True)

proc.terminate()
