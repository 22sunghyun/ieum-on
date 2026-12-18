"""OpenRouter API 연결 확인: .venv/bin/python test_api.py

키는 .env 파일의 OPENROUTER_API_KEY=... 줄이나 환경 변수에서 읽습니다.
"""
import os
from pathlib import Path

from openai import OpenAI

env = Path(__file__).with_name(".env")
if env.exists():
    for line in env.read_text().splitlines():
        if "=" in line and not line.lstrip().startswith("#"):
            k, v = line.split("=", 1)
            os.environ.setdefault(k.strip(), v.strip().strip('"').strip("'"))

key = os.environ.get("OPENROUTER_API_KEY")
if not key:
    raise SystemExit(".env에 OPENROUTER_API_KEY=받은키 를 적어 주세요.")

client = OpenAI(base_url="https://openrouter.ai/api/v1", api_key=key)
response = client.responses.create(model="openai/gpt-4o-mini", input="안녕하세요")
print(response.output_text)
