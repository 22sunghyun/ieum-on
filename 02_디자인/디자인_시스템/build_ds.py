# -*- coding: utf-8 -*-
"""이음ON 디자인 시스템(11-2안 자막 통화) 파일을 만든다."""
import json, os, datetime

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "project")
NOW = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
AI_IMG = "/_blob/25bbec05a05d3e18190780c8bf02289e"
HELPER_IMG = "/_blob/374b55437775a5d2a9bce4f419c84f53"


def w(path, text):
    full = os.path.join(ROOT, path)
    os.makedirs(os.path.dirname(full), exist_ok=True)
    with open(full, "w", encoding="utf-8") as f:
        f.write(text.lstrip("\n"))


# ---------------------------------------------------------------- tokens
tokens = {
    "name": "이음ON",
    "version": 1,
    "color": {
        "themes": [{"id": "light", "name": "기본"}],
        "tokens": [
            {"name": "bg", "value": "#ffffff", "usage": "모든 화면의 바탕. 통화 화면은 늘 흰 바탕 하나다."},
            {"name": "ink", "value": "#0f1f45", "usage": "자막과 본문 글자(bg·brand-soft 위, 15:1 이상). 전화 끊기 버튼의 바탕."},
            {"name": "ink-muted", "value": "#56627d", "usage": "덧붙이는 말, '나' 이름표, 선택 줄 오른쪽 정보, 고지 문구(bg 위 6.1:1, brand-soft 위 5.3:1)."},
            {"name": "on-ink", "value": "#ffffff", "usage": "ink 바탕(전화 끊기, 차단 배지) 위의 글자와 아이콘."},
            {"name": "brand", "value": "#1f5eff", "usage": "키 컬러. 으뜸 버튼 바탕, 이음ON 이름표, 자막 속 약속 내용(언제·어디서·무엇을), 듣고 있어요 표시, 끝난 단계. bg 위 글자 5.1:1. brand-soft 위에서는 4.45:1이라 24px 이상이거나 굵은 19px 이상일 때만 쓴다."},
            {"name": "on-brand", "value": "#ffffff", "usage": "brand 바탕 위의 글자와 아이콘(5.1:1)."},
            {"name": "brand-soft", "value": "#e9efff", "usage": "선택 줄, 안내 카드, 버금 버튼(아니요·멈추기)의 바탕. 글자는 ink 또는 ink-muted."},
            {"name": "brand-tint", "value": "#bfd3ff", "usage": "작은 얼굴 그림(34px)의 바탕 원. 글자를 올리지 않는다."},
            {"name": "line", "value": "#dbe5fa", "usage": "이음ON의 말과 내 말 사이 가로줄(2px). 뜻을 전하지 않는 꾸밈 줄이다."},
            {"name": "track", "value": "#c9d6ef", "usage": "아직 오지 않은 단계의 막대. brand 막대와 3.5:1로 구별되고, 늘 글자 이름표와 함께 쓴다."},
            {"name": "danger", "value": "#c8321f", "usage": "멈추기 글자(brand-soft 위 4.6:1, bg 위 5.3:1)와 긴급 전화 버튼 바탕. 꾸밈으로 쓰지 않는다."},
            {"name": "on-danger", "value": "#ffffff", "usage": "danger 바탕 위의 글자(5.3:1). 더한 값."},
            {"name": "danger-soft", "value": "#fdeeeb", "usage": "운영자 화면에서 긴급 건을 두르는 옅은 바탕. 글자는 ink 또는 danger(4.7:1). 더한 값."},
        ],
    },
    "type": {
        "fonts": [{"family": "Pretendard", "file": "fonts/PretendardVariable.woff2", "weight": "45 930"}],
        "families": {"sans": "Pretendard, \"Apple SD Gothic Neo\", sans-serif"},
        "groups": [
            {"name": "자막", "family": "sans", "styles": [
                {"name": "text-subtitle", "fontSize": "35px", "lineHeight": 1.42, "fontWeight": 800, "letterSpacing": "-0.035em", "sample": "네, 이음ON입니다. 언제가 좋으세요?", "usage": "통화 중 주고받는 말. 화면에서 가장 큰 글자이고 한 화면에 두 덩어리까지만 쓴다."},
                {"name": "text-title", "fontSize": "33px", "lineHeight": 1.32, "fontWeight": 800, "letterSpacing": "-0.035em", "sample": "이음ON", "usage": "전화 걸기 전 화면의 이름."},
                {"name": "text-option", "fontSize": "25px", "lineHeight": 1.3, "fontWeight": 800, "letterSpacing": "-0.03em", "sample": "상도1동 주민센터", "usage": "선택 줄과 안내 카드의 제목."},
            ]},
            {"name": "버튼과 이름표", "family": "sans", "styles": [
                {"name": "text-button", "fontSize": "22px", "lineHeight": 1.2, "fontWeight": 700, "letterSpacing": "-0.16px", "sample": "전화 걸기", "usage": "버튼 글자."},
                {"name": "text-call", "fontSize": "21px", "lineHeight": 1.2, "fontWeight": 700, "letterSpacing": "-0.16px", "sample": "전화 끊기", "usage": "전화 끊기 버튼 글자."},
                {"name": "text-verified", "fontSize": "21px", "lineHeight": 1.2, "fontWeight": 800, "letterSpacing": "-0.16px", "sample": "신분 확인됨", "usage": "확인 표시."},
                {"name": "text-label", "fontSize": "20px", "lineHeight": 1.2, "fontWeight": 700, "letterSpacing": "-0.16px", "sample": "이음ON", "usage": "말하는 이 이름표(이음ON·나)."},
                {"name": "text-meta", "fontSize": "20px", "lineHeight": 1.2, "fontWeight": 600, "letterSpacing": "-0.16px", "sample": "350m", "usage": "선택 줄 오른쪽의 짧은 정보."},
                {"name": "text-status", "fontSize": "19px", "lineHeight": 1.2, "fontWeight": 700, "letterSpacing": "-0.16px", "sample": "듣고 있어요", "usage": "듣고 있어요·정리하고 있어요 표시."},
            ]},
            {"name": "본문", "family": "sans", "styles": [
                {"name": "text-body", "fontSize": "21px", "lineHeight": 1.45, "fontWeight": 400, "letterSpacing": "-0.16px", "sample": "말소리가 큰 글자로도 보여요", "usage": "자막 아래 덧붙이는 한두 줄."},
                {"name": "text-body-sm", "fontSize": "18px", "lineHeight": 1.5, "fontWeight": 400, "letterSpacing": "-0.16px", "sample": "도움 범위는 병원 안의 접수·이동·수납까지입니다.", "usage": "도움자·운영자 화면의 본문. 요청자 화면에는 쓰지 않는다. 더한 값."},
                {"name": "text-note", "fontSize": "16px", "lineHeight": 1.4, "fontWeight": 400, "letterSpacing": "-0.16px", "sample": "AI가 받는 전화예요", "usage": "AI 고지, 단계 이름, 자료 기준일. 가장 작은 글자다."},
            ]},
        ],
    },
    "spacing": {"tokens": [
        {"name": "gap-wave", "value": "5px", "usage": "듣고 있어요 표시의 막대 사이."},
        {"name": "gap-step", "value": "6px", "usage": "단계 막대 사이."},
        {"name": "gap-xs", "value": "8px", "usage": "아이콘과 글자 사이(확인 표시), 단계 막대와 이름 사이."},
        {"name": "gap-sm", "value": "10px", "usage": "버튼 안 아이콘과 글자 사이, 나란한 버튼 사이, 이름표 안 얼굴과 이름 사이."},
        {"name": "gap-md", "value": "12px", "usage": "선택 줄 사이."},
        {"name": "gap-lg", "value": "14px", "usage": "화면 안 덩어리 사이의 기본 간격."},
        {"name": "pad-x", "value": "20px", "usage": "화면 좌우 여백."},
        {"name": "pad-bottom", "value": "22px", "usage": "화면 아래 여백."},
        {"name": "pad-card", "value": "22px", "usage": "선택 줄과 안내 카드의 안쪽 좌우 여백."},
        {"name": "gap-turn", "value": "26px", "usage": "이음ON의 말과 내 말 사이. 가로줄 위아래로 같은 값을 둔다."},
        {"name": "pad-top", "value": "28px", "usage": "화면 위 여백."},
    ]},
    "radius": {"tokens": [
        {"name": "radius-wave", "value": "3px", "usage": "듣고 있어요 표시의 막대."},
        {"name": "radius-bar", "value": "4px", "usage": "단계 막대."},
        {"name": "radius-card", "value": "24px", "usage": "선택 줄, 안내 카드, 글 입력 칸."},
        {"name": "radius-call", "value": "33px", "usage": "전화 끊기 버튼(높이 66px의 절반)."},
        {"name": "radius-pill", "value": "35px", "usage": "버튼(높이 70px의 절반)과 배지. 버튼은 늘 알약 모양이다."},
    ]},
    "size": {"note": "누르는 것의 높이와 그림 크기.", "tokens": [
        {"name": "size-line", "value": "2px", "usage": "말 사이 가로줄, 글 입력 칸 테두리."},
        {"name": "size-bar", "value": "8px", "usage": "단계 막대 높이."},
        {"name": "size-avatar-sm", "value": "34px", "usage": "이름표 옆 얼굴 그림."},
        {"name": "size-call", "value": "66px", "usage": "전화 끊기 버튼 높이."},
        {"name": "size-button", "value": "70px", "usage": "버튼 높이."},
        {"name": "size-row", "value": "84px", "usage": "선택 줄의 가장 낮은 높이."},
        {"name": "size-nav", "value": "48px", "usage": "위쪽 글자 버튼(설정, 처음으로)의 높이. 누르는 것의 가장 낮은 높이다."},
        {"name": "size-tabbar", "value": "76px", "usage": "도움자 화면 아래 탭의 높이."},
        {"name": "size-avatar-lg", "value": "170px", "usage": "전화 걸기 전 화면의 얼굴 그림."},
    ]},
}
w("tokens.json", json.dumps(tokens, ensure_ascii=False, indent=1) + "\n")

# ---------------------------------------------------------------- icons
IC_PHONE = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path fill="currentColor" stroke-width="1" d="M1 13.8C1 3 23 3 23 13.8v2.7c0 1-.6 1.6-1.6 1.6h-4.3c-1 0-1.6-.6-1.6-1.6v-2.9c-2.2-.9-4.8-.9-7 0v2.9c0 1-.6 1.6-1.6 1.6H2.6c-1 0-1.6-.6-1.6-1.6z"></path></svg>'
IC_CHECK = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12.5l4.7 4.7L19.5 7"></path></svg>'
IC_CLOSE = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18"></path></svg>'
IC_SPEAKER = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 9.5v5h3.5L12 18.5v-13L7.5 9.5zM15.5 9a4.2 4.2 0 0 1 0 6M18 6.5a8 8 0 0 1 0 11"></path></svg>'
IC_GEAR = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="6.2"></circle><circle cx="12" cy="12" r="2.2"></circle><path stroke-width="3" d="M18.2 12.0L21.2 12.0M16.4 16.4L18.5 18.5M12.0 18.2L12.0 21.2M7.6 16.4L5.5 18.5M5.8 12.0L2.8 12.0M7.6 7.6L5.5 5.5M12.0 5.8L12.0 2.8M16.4 7.6L18.5 5.5"></path></svg>'
IC_BACK = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M14.5 5.5L8 12l6.5 6.5"></path></svg>'
IC_BUBBLE = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 5.5h16v10.5h-8.5L7 20v-4H4z"></path></svg>'
IC_CAL = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 6.5h16V20H4zM4 11h16M8.5 3.5v5M15.5 3.5v5"></path></svg>'
IC_LIST = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 6.5h14M5 12h14M5 17.5h14"></path></svg>'
IC_PEOPLE = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="9" cy="8.5" r="3.2"></circle><path d="M3 19.5c0-3.4 2.7-5.6 6-5.6s6 2.2 6 5.6M16 5.6a3.2 3.2 0 0 1 0 5.8M17.5 14.3c2.1.7 3.5 2.6 3.5 5.2"></path></svg>'
IC_BOOK = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 3.5h12V20.5H6zM9.5 8h5M9.5 12h5"></path></svg>'
WAVE = '<i style="height:12px"></i><i style="height:24px"></i><i style="height:34px"></i><i style="height:20px"></i><i style="height:10px"></i>'

# ---------------------------------------------------------------- bundle.css
w("components/bundle.css", r'''
/* 이음ON 자막 통화 — 컴포넌트 스타일.
   색·간격·모서리·크기는 tokens.css의 변수를 쓴다. 글자 크기는 타이포그래피 스타일(text-*)과 같은 값이다. */
body { margin: 0; font-family: var(--font-sans); background: var(--bg); color: var(--ink); letter-spacing: -0.16px; word-break: keep-all; }

/* 미리보기 배치용 */
.eo-demo { display: flex; flex-wrap: wrap; gap: var(--gap-lg); align-items: center; padding: var(--pad-x); }
.eo-demo-col { box-sizing: border-box; display: grid; gap: var(--gap-lg); padding: var(--pad-x); width: 375px; }

/* 화면 */
.eo-screen { box-sizing: border-box; width: 375px; height: 780px; display: flex; flex-direction: column; gap: var(--gap-lg); padding: var(--pad-top) var(--pad-x) var(--pad-bottom); background: var(--bg); color: var(--ink); overflow: hidden; }
.eo-screen--center { text-align: center; }
.eo-push { margin-top: auto; }

/* 말하는 이 이름표 */
.eo-speaker { margin: 0; display: flex; align-items: center; gap: var(--gap-sm); font-size: 20px; line-height: 1.2; font-weight: 700; color: var(--brand); }
.eo-speaker--me { justify-content: flex-end; color: var(--ink-muted); }
.eo-turn { margin-top: var(--gap-turn); padding-top: var(--gap-turn); border-top: var(--size-line) solid var(--line); }

/* 자막 */
.eo-subtitle { margin: 0; font-size: 35px; line-height: 1.42; font-weight: 800; letter-spacing: -0.035em; color: var(--ink); }
.eo-subtitle b { color: var(--brand); font-weight: inherit; }
.eo-subtitle--me { text-align: right; }
.eo-title { margin: 0; font-size: 33px; line-height: 1.32; font-weight: 800; letter-spacing: -0.035em; }
.eo-body { margin: 0; font-size: 21px; line-height: 1.45; color: var(--ink-muted); }
.eo-note { margin: 0; display: block; font-size: 16px; line-height: 1.4; color: var(--ink-muted); text-align: center; }

/* 버튼 */
.eo-btn { box-sizing: border-box; flex: 1 0 0; display: flex; align-items: center; justify-content: center; gap: var(--gap-sm); height: var(--size-button); padding: 0 var(--pad-card); border: 0; border-radius: var(--radius-pill); background: var(--brand); color: var(--on-brand); font: inherit; font-size: 22px; font-weight: 700; letter-spacing: inherit; text-decoration: none; white-space: nowrap; cursor: pointer; }
.eo-btn svg { width: 30px; height: 30px; flex: 0 0 auto; }
.eo-btn--soft { background: var(--brand-soft); color: var(--ink); }
.eo-btn--stop { background: var(--brand-soft); color: var(--danger); }
.eo-btn--danger { background: var(--danger); color: var(--on-danger); }
.eo-btn--hangup { flex: 0 0 auto; height: var(--size-call); border-radius: var(--radius-call); background: var(--ink); color: var(--on-ink); font-size: 21px; }
.eo-btn-row { display: flex; gap: var(--gap-sm); }
.eo-btn:focus-visible, .eo-row:focus-visible, .eo-field:focus-visible { outline: 3px solid var(--ink); outline-offset: 3px; }

/* 선택 줄 */
.eo-rows { display: grid; gap: var(--gap-md); }
.eo-row { box-sizing: border-box; width: 100%; display: flex; align-items: center; justify-content: space-between; gap: var(--gap-md); min-height: var(--size-row); padding: 0 var(--pad-card); border: 0; border-radius: var(--radius-card); background: var(--brand-soft); color: var(--ink); font: inherit; font-size: 25px; line-height: 1.3; font-weight: 800; letter-spacing: -0.03em; text-align: left; text-decoration: none; cursor: pointer; }
.eo-row span { flex: 0 0 auto; font-size: 20px; font-weight: 600; letter-spacing: -0.16px; color: var(--ink-muted); }

/* 듣고 있어요 */
.eo-listening { display: flex; align-items: center; justify-content: center; gap: var(--gap-wave); font-size: 19px; line-height: 1.2; font-weight: 700; color: var(--brand); }
.eo-listening i { width: 5px; border-radius: var(--radius-wave); background: currentColor; animation: eo-wave 1.1s ease-in-out infinite; }
.eo-listening i:nth-child(2) { animation-delay: .12s; }
.eo-listening i:nth-child(3) { animation-delay: .24s; }
.eo-listening i:nth-child(4) { animation-delay: .36s; }
.eo-listening i:nth-child(5) { animation-delay: .48s; margin-right: var(--gap-xs); }
.eo-listening--wait { color: var(--ink-muted); }
@keyframes eo-wave { 0%, 100% { transform: scaleY(1); } 50% { transform: scaleY(.5); } }
@media (prefers-reduced-motion: reduce) { .eo-listening i { animation: none; } }

/* 얼굴 그림 */
.eo-avatar { display: block; position: relative; flex: 0 0 auto; width: var(--size-avatar-sm); height: var(--size-avatar-sm); border-radius: 50%; overflow: hidden; background: var(--brand-tint); }
.eo-avatar img { display: block; position: absolute; max-width: none; width: 155%; left: -17.6%; top: 4.7%; }
.eo-avatar--lg { width: var(--size-avatar-lg); height: var(--size-avatar-lg); background: var(--brand); }
.eo-avatar--lg img { width: 127.3%; left: -5.5%; top: 3.9%; }

/* 단계 */
.eo-steps { margin: 0; padding: 0; list-style: none; display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: var(--gap-step); font-size: 16px; line-height: 1.4; color: var(--ink-muted); text-align: center; }
.eo-steps li::before { content: ""; display: block; height: var(--size-bar); margin-bottom: var(--gap-xs); border-radius: var(--radius-bar); background: var(--track); }
.eo-steps li.is-done::before, .eo-steps li.is-now::before { background: var(--brand); }
.eo-steps li.is-now { color: var(--brand); font-weight: 800; }

/* 확인 표시 */
.eo-verified { margin: 0; display: flex; align-items: center; gap: var(--gap-xs); font-size: 21px; line-height: 1.2; font-weight: 800; color: var(--brand); }
.eo-verified svg { width: 24px; height: 24px; flex: 0 0 auto; }

/* 더한 것: 안내 카드, 배지, 글 입력 칸 */
.eo-card { box-sizing: border-box; display: grid; gap: var(--gap-xs); padding: var(--pad-card); border-radius: var(--radius-card); background: var(--brand-soft); color: var(--ink); }
.eo-card h4 { margin: 0; font-size: 25px; line-height: 1.3; font-weight: 800; letter-spacing: -0.03em; }
.eo-card p { margin: 0; font-size: 20px; line-height: 1.45; }
.eo-card small { font-size: 16px; line-height: 1.4; color: var(--ink-muted); }
.eo-badge { display: inline-flex; align-items: center; height: 32px; padding: 0 var(--gap-md); border-radius: var(--radius-pill); background: var(--brand-soft); color: var(--ink); font-size: 16px; font-weight: 700; white-space: nowrap; }
.eo-badge--urgent { background: var(--danger); color: var(--on-danger); }
.eo-badge--block { background: var(--ink); color: var(--on-ink); }
.eo-badge--high { background: var(--brand); color: var(--on-brand); }
.eo-badge--low { background: var(--bg); color: var(--ink-muted); box-shadow: inset 0 0 0 var(--size-line) var(--ink-muted); }
.eo-label { display: block; margin: 0 0 var(--gap-xs); font-size: 20px; line-height: 1.2; font-weight: 700; color: var(--ink); }
.eo-field { box-sizing: border-box; display: block; width: 100%; min-height: var(--size-row); padding: var(--pad-card); border: var(--size-line) solid var(--ink-muted); border-radius: var(--radius-card); background: var(--bg); color: var(--ink); font: inherit; font-size: 25px; line-height: 1.3; font-weight: 600; letter-spacing: -0.03em; resize: none; }
.eo-field::placeholder { color: var(--ink-muted); }

/* 더한 것: 이동 — 위쪽 글자 버튼, 도움자 아래 탭, 운영자 옆 메뉴 */
.eo-topbtn { box-sizing: border-box; flex: 0 0 auto; align-self: flex-start; display: inline-flex; align-items: center; gap: var(--gap-step); height: var(--size-nav, 48px); padding: 0 18px 0 var(--gap-md); border: 0; border-radius: var(--radius-card); background: var(--brand-soft); color: var(--ink); font: inherit; font-size: 20px; font-weight: 700; letter-spacing: inherit; text-decoration: none; white-space: nowrap; cursor: pointer; }
.eo-topbtn--end { align-self: flex-end; }
.eo-topbtn svg { width: 26px; height: 26px; flex: 0 0 auto; }
.eo-tabbar { box-sizing: border-box; flex: 0 0 auto; display: flex; height: var(--size-tabbar, 76px); margin: 0 calc(-1 * var(--pad-x)) calc(-1 * var(--pad-bottom)); padding: 0 var(--gap-md); border-top: var(--size-line) solid var(--line); background: var(--bg); }
.eo-tabbar a { flex: 1 0 0; display: grid; justify-items: center; align-content: center; gap: 4px; color: var(--ink-muted); font-size: 16px; font-weight: 600; text-decoration: none; }
.eo-tabbar a.is-now { color: var(--brand); font-weight: 800; }
.eo-tabbar svg { width: 28px; height: 28px; }
.eo-sidenav { box-sizing: border-box; flex: 0 0 auto; width: 196px; display: flex; flex-direction: column; gap: var(--gap-step); padding: 36px var(--gap-lg); border-right: var(--size-line) solid var(--line); background: var(--bg); }
.eo-sidenav b { padding: 0 var(--gap-lg) var(--pad-x); font-size: 21px; font-weight: 800; letter-spacing: -0.03em; color: var(--brand); }
.eo-sidenav a { display: flex; align-items: center; gap: var(--gap-sm); height: 52px; padding: 0 var(--gap-lg); border-radius: 16px; color: var(--ink-muted); font-size: 18px; font-weight: 600; text-decoration: none; }
.eo-sidenav a.is-now { background: var(--brand-soft); color: var(--ink); font-weight: 800; }
.eo-sidenav a span { margin-left: auto; font-size: 16px; font-weight: 800; color: var(--brand); }
.eo-sidenav svg { width: 24px; height: 24px; flex: 0 0 auto; }
.eo-topbtn:focus-visible, .eo-tabbar a:focus-visible, .eo-sidenav a:focus-visible { outline: 3px solid var(--ink); outline-offset: 3px; }

/* 아이콘 보기판 */
.eo-icons { display: flex; flex-wrap: wrap; gap: var(--pad-top); padding: var(--pad-x); font-size: 16px; color: var(--ink-muted); text-align: center; }
.eo-icons figure { margin: 0; display: grid; justify-items: center; gap: var(--gap-xs); }
.eo-icons svg { width: 40px; height: 40px; color: var(--ink); }
''')


def preview(name, group, height, body, width=None):
    extra = f' width={width}' if width else ''
    w(f"components/{name}/preview.html", f'''<!-- @dsCard group="{group}" height={height}{extra} -->
<!doctype html>
<html lang="ko">
<head><meta charset="utf-8"><title>{name} 미리보기</title></head>
<body>
{body.strip()}
</body>
</html>
''')


def readme(name, text):
    w(f"components/{name}/README.md", f"# {name}\n\n{text.strip()}\n")


def avatar(kind="ai", lg=False):
    src, alt = (AI_IMG, "이음ON AI 도우미") if kind == "ai" else (HELPER_IMG, "도움자")
    cls = "eo-avatar eo-avatar--lg" if lg else "eo-avatar"
    return f'<span class="{cls}"><img src="{src}" alt="{alt}"></span>'


SPEAKER_AI = f'<p class="eo-speaker">{avatar()}이음ON</p>'
SPEAKER_ME = '<p class="eo-speaker eo-speaker--me">나</p>'
HANGUP = f'<button type="button" class="eo-btn eo-btn--hangup">{IC_PHONE}전화 끊기</button>'

# ------------------------------------------------------------ 통화
preview("Speaker", "통화", 150, f'''
<div class="eo-demo-col">
{SPEAKER_AI}
<p class="eo-speaker eo-speaker--me eo-turn" style="margin-top:0">나</p>
</div>''')
readme("Speaker", '''
지금 누가 말하는지 알려 주는 이름표다. 자막 바로 위에 하나씩 둔다.

- **이음ON**: 왼쪽 정렬, `brand` 글자, 앞에 작은 얼굴 그림(`Avatar`). 클래스 `eo-speaker`.
- **나**: 오른쪽 정렬, `ink-muted` 글자, 그림 없음. 클래스 `eo-speaker eo-speaker--me`.
- 이음ON의 말 아래에 내 말을 이을 때는 내 이름표에 `eo-turn`을 더한다. 위로 `gap-turn`만큼 띄우고 `line` 가로줄을 긋는다.

넣는 것: 이름 글자(이음ON 또는 나). 사람 도움자와 통화하는 화면이 생기면 이름표를 "김OO 도움자"로 바꾸고 `helper.png`를 쓴다.

하지 말 것: 한 화면에 이름표를 세 개 이상 두지 않는다. 지나간 말은 지운다.
''')

preview("Subtitle", "통화", 520, f'''
<div class="eo-demo-col">
{SPEAKER_AI}
<h3 class="eo-subtitle">네, 이음ON입니다.<br>언제가 좋으세요?</h3>
<p class="eo-speaker eo-speaker--me eo-turn">나</p>
<h3 class="eo-subtitle eo-subtitle--me">월요일 아침이<br>좋아요</h3>
</div>''')
readme("Subtitle", '''
통화 중 주고받는 말을 큰 글자로 남기는 자막이다. 이 서비스의 화면은 자막이 주인공이다.

- 글자는 `text-subtitle`(35px, 굵기 800), 색은 `ink`. 클래스 `eo-subtitle`.
- 이음ON의 말은 왼쪽, 내 말은 오른쪽(`eo-subtitle--me`)에 둔다.
- 약속 내용(언제·어디서·무엇을·누구와)은 `<b>`로 감싼다. `brand` 색으로 바뀌고 굵기는 그대로다. 한 자막에 세 군데까지.
- 줄은 뜻이 끊기는 곳에서 `<br>`로 직접 나눈다. 한 줄에 열 글자 안팎, 한 덩어리에 네 줄까지.

넣는 것: 말 한 번. 이음ON의 자막은 질문 하나로 끝낸다("언제가 좋으세요?", "맞으세요?").

하지 말 것: 자막 두 덩어리(이음ON 한 번, 나 한 번)를 넘기지 않는다. 글자를 줄여서 더 넣지 않는다. 말이 길면 화면을 나눈다.
''')

preview("Listening", "통화", 150, f'''
<div class="eo-demo-col">
<div class="eo-listening">{WAVE}듣고 있어요</div>
<div class="eo-listening eo-listening--wait">{WAVE}정리하고 있어요</div>
</div>''')
readme("Listening", '''
이음ON이 지금 듣고 있는지 알려 주는 표시다. 막대 다섯 개와 글자를 늘 함께 쓴다.

- **듣고 있어요**: `brand` 색. 내가 말할 차례인 화면마다 버튼 바로 위에 둔다.
- **정리하고 있어요**: `ink-muted` 색(`eo-listening--wait`). 말을 마친 뒤 2초 안에 띄운다.
- 막대 높이는 12·24·34·20·10px, 너비 5px, 사이 `gap-wave`. 막대는 천천히 움직이고, 움직임 줄이기를 켠 기기에서는 멈춘다.

넣는 것: 상태 글자 하나. 색과 움직임만으로 알리지 않고 글자를 꼭 붙인다.

하지 말 것: 마이크 그림으로 바꾸지 않는다. 이 서비스는 "눌러서 말하기"가 아니라 통화다.
''')

preview("Avatar", "통화", 220, f'''
<div class="eo-demo">
{avatar("ai", True)}
{avatar("ai")}
{avatar("helper")}
</div>''')
readme("Avatar", '''
말하는 상대의 얼굴 그림이다. 원 안에 `assets/Characters`의 그림을 얼굴이 가운데 오도록 잘라 넣는다.

- **큰 그림**(`eo-avatar eo-avatar--lg`, 170px): 전화 걸기 전 화면에만 쓴다. 바탕 `brand`.
- **작은 그림**(`eo-avatar`, 34px): 이음ON 이름표 앞. 바탕 `brand-tint`.
- `ai-helper.png`는 AI 도우미, `helper.png`는 직접 만나는 도움자다. 둘을 바꿔 쓰지 않는다.

넣는 것: 그림 주소와 대신 읽을 글(`alt`: "이음ON AI 도우미" 또는 "도움자").

하지 말 것: 진짜 사람 사진을 넣지 않는다. 그림을 네모로 쓰지 않는다.
''')

# ------------------------------------------------------------ 누르는 것
preview("Button", "누르는 것", 400, f'''
<div class="eo-demo-col">
<button type="button" class="eo-btn">{IC_PHONE}전화 걸기</button>
<div class="eo-btn-row"><button type="button" class="eo-btn eo-btn--soft">아니요</button><button type="button" class="eo-btn">네</button></div>
<div class="eo-btn-row"><button type="button" class="eo-btn eo-btn--stop">멈추기</button><button type="button" class="eo-btn">{IC_PHONE}전화하기</button></div>
<button type="button" class="eo-btn eo-btn--danger">{IC_PHONE}119 전화하기</button>
{HANGUP}
</div>''')
readme("Button", '''
한 번 눌러서 답하는 알약 모양 버튼이다. 높이 `size-button`(70px), 모서리 `radius-pill`, 글자 `text-button`.

| 종류 | 클래스 | 바탕과 글자 | 쓰는 곳 |
|---|---|---|---|
| 으뜸 | `eo-btn` | `brand` / `on-brand` | 화면의 결정 하나: 전화 걸기, 네, 전화하기 |
| 버금 | `eo-btn eo-btn--soft` | `brand-soft` / `ink` | 아니요, 다시 말하기, 다른 곳 보기 |
| 멈추기 | `eo-btn eo-btn--stop` | `brand-soft` / `danger` | 진행 중인 도움을 멈출 때만 |
| 긴급 | `eo-btn eo-btn--danger` | `danger` / `on-danger` | 119·112·109 전화. 긴급 화면에만. 더한 것 |
| 전화 끊기 | `eo-btn eo-btn--hangup` | `ink` / `on-ink`, 높이 `size-call` | 통화 중인 모든 화면의 맨 아래 |

- 둘을 나란히 둘 때는 `eo-btn-row`로 감싼다. 긍정은 오른쪽, 부정은 왼쪽.
- 전화와 관계된 버튼에만 수화기 아이콘을 글자 앞에 붙인다.

넣는 것: 글자(두 글자에서 여섯 글자), 필요하면 수화기 아이콘. 실제 화면에서는 `<button>`이나 `<a>`로 만든다.

하지 말 것: 으뜸 버튼을 한 화면에 둘 두지 않는다. 버튼을 셋 이상 나란히 두지 않는다. 길게 누르기·밀기 같은 다른 동작을 붙이지 않는다.
''')

preview("OptionRow", "누르는 것", 330, '''
<div class="eo-demo-col">
<div class="eo-rows">
<button type="button" class="eo-row">디지털배움터<span>무료</span></button>
<button type="button" class="eo-row">상도1동 주민센터<span>350m</span></button>
<button type="button" class="eo-row">도움자<span>함께 가요</span></button>
</div>
</div>''')
readme("OptionRow", '''
여럿 가운데 하나를 고르는 큰 줄이다. 말로 답해도 되고 줄을 눌러도 된다.

- 높이 `size-row`(84px) 이상, 모서리 `radius-card`, 바탕 `brand-soft`, 제목은 `text-option`.
- 오른쪽에는 고르는 데 도움이 되는 짧은 정보 하나만 둔다(거리, 무료, 함께 가요). `text-meta`, `ink-muted`.
- 줄 묶음은 `eo-rows`로 감싼다. 사이 `gap-md`.

넣는 것: 제목(열 글자 안쪽)과 오른쪽 정보(다섯 글자 안쪽).

하지 말 것: 한 화면에 세 줄을 넘기지 않는다. 더 있으면 "다른 곳 보기"로 넘긴다. 줄 안에 버튼을 또 넣지 않는다. 순서는 공식 서비스, 가까운 기관, 도움자 순으로 둔다.
''')

preview("TextField", "누르는 것", 260, '''
<div class="eo-demo-col">
<div><label class="eo-label" for="f1">여기에 적어 주세요</label><textarea id="f1" class="eo-field" rows="2" placeholder="예) 휴대폰 인증을 못 하겠어요"></textarea></div>
<button type="button" class="eo-btn">다 적었어요</button>
</div>''')
readme("TextField", '''
말하기 어려울 때 글로 부탁을 적는 칸이다. 11-2안 원본에는 없고 PRD의 "글로 요청하기"(RQ-3) 때문에 더했다.

- 테두리 `size-line` 굵기의 `ink-muted`, 모서리 `radius-card`, 글자 25px.
- 이름표(`eo-label`)를 칸 위에 늘 보이게 둔다. 칸 안의 예시 글은 이름표를 대신하지 않는다.

넣는 것: 이름표, 예시 글, 다 적은 뒤 누를 으뜸 버튼 하나.

하지 말 것: 한 화면에 칸을 둘 이상 두지 않는다. 요청자에게 전화번호나 주민번호를 적게 하지 않는다.
''')

# ------------------------------------------------------------ 알림과 상태
preview("Steps", "알림과 상태", 110, '''
<div class="eo-demo-col">
<ol class="eo-steps"><li class="is-done">찾기</li><li class="is-now" aria-current="step">만나기</li><li>도움받기</li><li>마침</li></ol>
</div>''')
readme("Steps", '''
부탁이 어디까지 왔는지 네 단계로 보여 주는 막대다. 찾기, 만나기, 도움받기, 마침.

- 끝난 단계와 지금 단계의 막대는 `brand`, 남은 단계는 `track`.
- 지금 단계의 이름만 `brand` 색, 굵기 800으로 쓴다(`is-now`). 끝난 단계는 `is-done`.
- 색만으로 구별하지 않도록 이름을 늘 함께 쓴다.

넣는 것: 지금이 몇 번째 단계인지.

하지 말 것: 이 막대만으로 상태를 알리지 않는다. 위에 자막 한 문장("월요일 오전 10시, 주민센터에서 만나요")이 먼저 있어야 한다. 단계 수를 늘리지 않는다.
''')

preview("Verified", "알림과 상태", 80, f'''
<div class="eo-demo">
<p class="eo-verified">{IC_CHECK}신분 확인됨</p>
</div>''')
readme("Verified", '''
만날 도움자의 신분을 확인했다는 표시다. 체크 아이콘과 글자를 함께 쓴다.

- 글자 `text-verified`, 색 `brand`. 도움자 이름이 든 자막 바로 아래에 둔다.

넣는 것: 없음. 문구는 "신분 확인됨"으로 고정한다.

하지 말 것: 확인되지 않은 사람에게 붙이지 않는다. 별점이나 후기 수를 옆에 두지 않는다.
''')

preview("Notice", "알림과 상태", 70, '''
<div class="eo-demo-col">
<small class="eo-note">AI가 받는 전화예요</small>
</div>''')
readme("Notice", '''
AI임을 밝히거나 자료의 출처·기준일을 알리는 가장 작은 글이다.

- 글자 `text-note`(16px), 색 `ink-muted`, 가운데 정렬. 버튼 바로 아래나 위에 둔다.
- 전화 걸기 전 화면에는 "AI가 받는 전화예요", 부탁을 확인하는 화면에는 "AI가 정리한 내용이에요. 아직 신청 전이에요"를 꼭 넣는다.

넣는 것: 한 줄 문장.

하지 말 것: 꼭 읽어야 하는 내용을 여기에 넣지 않는다. 그런 말은 자막으로 올린다. 16px보다 작게 쓰지 않는다.
''')

preview("InfoCard", "알림과 상태", 260, '''
<div class="eo-demo-col">
<div class="eo-card">
<h4>상도1동 주민센터</h4>
<p>걸어서 5분 · 평일 9시~6시</p>
<small>공공데이터 기준 2026년 12월</small>
</div>
</div>''')
readme("InfoCard", '''
기관 한 곳이나 약속 하나를 여러 줄로 알려 주는 카드다. 선택 줄(`OptionRow`)과 같은 바탕·모서리를 쓰고 내용만 여러 줄이다. 11-2안 원본에는 없고 PRD의 기관 안내(RT-1·RT-2)와 도움자·운영자 화면 때문에 더했다.

- 바탕 `brand-soft`, 모서리 `radius-card`, 안쪽 여백 `pad-card`.
- 제목 `<h4>`는 `text-option`, 내용 `<p>`는 20px `ink`, 출처·기준일 `<small>`은 `text-note`.

넣는 것: 제목, 내용 한두 줄, 필요하면 기준일.

하지 말 것: 요청자 화면에서 카드를 둘 이상 쌓지 않는다. 추천 한 곳만 보여 주고 나머지는 "다른 곳 보기"로 넘긴다. 카드에 그림자나 왼쪽 색 띠를 넣지 않는다.
''')

preview("Badge", "알림과 상태", 90, '''
<div class="eo-demo">
<span class="eo-badge eo-badge--urgent">긴급</span>
<span class="eo-badge eo-badge--block">차단</span>
<span class="eo-badge eo-badge--high">높음</span>
<span class="eo-badge">중간</span>
<span class="eo-badge eo-badge--low">낮음</span>
</div>''')
readme("Badge", '''
위험도나 상태를 한두 글자로 알리는 꼬리표다. 도움자·운영자 화면에만 쓴다. 11-2안 원본에는 없고 PRD의 위험도 다섯 등급 때문에 더했다.

| 등급 | 클래스 | 바탕과 글자 |
|---|---|---|
| 긴급 | `eo-badge eo-badge--urgent` | `danger` / `on-danger` |
| 차단 | `eo-badge eo-badge--block` | `ink` / `on-ink` |
| 높음 | `eo-badge eo-badge--high` | `brand` / `on-brand` |
| 중간 | `eo-badge` | `brand-soft` / `ink` |
| 낮음 | `eo-badge eo-badge--low` | `bg`에 `ink-muted` 테두리 |

넣는 것: 등급이나 상태 이름. 색을 새로 더하지 않고 진하기와 글자로 구별한다.

하지 말 것: 요청자 화면에 위험도를 보여 주지 않는다. 요청자에게는 "이 일은 은행에서 안전하게 도와드려요"처럼 갈 곳을 말한다.
''')

# ------------------------------------------------------------ 이동
preview("TopButton", "이동", 110, f'''
<div class="eo-demo">
<a class="eo-topbtn" href="#">{IC_GEAR}설정</a>
<a class="eo-topbtn" href="#">{IC_BACK}처음으로</a>
</div>''')
readme("TopButton", '''
요청자 화면 맨 위에 두는 작은 글자 버튼이다. 탭 메뉴 대신 쓴다. 11-2안 원본에는 없고, 설정으로 오가는 길이 필요해서 더했다.

- **설정**: 첫 화면(전화 걸기) 오른쪽 위에만 둔다. 클래스 `eo-topbtn eo-topbtn--end`, 톱니 아이콘 + "설정".
- **처음으로**: 설정처럼 통화 밖에 있는 화면의 왼쪽 위에 둔다. 클래스 `eo-topbtn`, 뒤로 아이콘 + "처음으로".
- 높이 `size-nav`(48px), 바탕 `brand-soft`, 글자 `text-label`(20px·700) `ink`.

넣는 것: 아이콘 하나와 두세 글자.

하지 말 것: 통화 중 화면과 약속·진행 화면에는 두지 않는다. 통화 중에는 전화 끊기가, 약속 뒤에는 멈추기가 나가는 길이다. 한 화면에 둘 이상 두지 않는다. `brand` 바탕으로 칠하지 않는다(으뜸 버튼과 다투지 않게).
''')

preview("TabBar", "이동", 210, f'''
<div class="eo-screen" style="height:190px">
<div class="eo-btn-row eo-push"><button type="button" class="eo-btn eo-btn--soft">어려워요</button><button type="button" class="eo-btn">수락하기</button></div>
<nav class="eo-tabbar" aria-label="도움자 메뉴">
<a href="#" class="is-now" aria-current="page">{IC_BUBBLE}부탁</a>
<a href="#">{IC_CAL}내 약속</a>
<a href="#">{IC_GEAR}설정</a>
</nav>
</div>''', width=375)
readme("TabBar", '''
도움자 화면 맨 아래의 탭이다. 도움자는 여러 부탁을 오가며 보기 때문에 탭을 쓴다. 요청자 화면에는 쓰지 않는다.

- 탭은 세 개: 부탁, 내 약속, 설정. 아이콘과 글자를 늘 함께 둔다.
- 높이 `size-tabbar`(76px), 위에 `line` 가로줄. `Screen`의 맨 마지막 요소로 넣으면 좌우와 아래 여백을 넘어 화면 끝까지 붙는다.
- 지금 탭은 `is-now`: `brand` 글자, 굵기 800. 나머지는 `ink-muted`.

넣는 것: 탭 이름 두세 글자.

하지 말 것: 탭을 네 개 넘게 두지 않는다. 지금 탭을 색만으로 나타내지 않는다(굵기도 달리한다). 요청자 화면에 넣지 않는다.
''')

preview("SideNav", "이동", 420, f'''
<div style="display:flex;height:400px">
<nav class="eo-sidenav" aria-label="운영자 메뉴">
<b>이음ON 운영</b>
<a href="#" class="is-now" aria-current="page">{IC_LIST}할 일<span>4</span></a>
<a href="#">{IC_PEOPLE}도움자</a>
<a href="#">{IC_BOOK}기록</a>
<a href="#" class="eo-push">{IC_GEAR}설정</a>
</nav>
</div>''')
readme("SideNav", '''
운영자 화면(넓은 화면) 왼쪽의 옆 메뉴다.

- 너비 196px, 오른쪽에 `line` 세로줄. 맨 위에 이름 "이음ON 운영"(`brand`).
- 항목은 할 일, 도움자, 기록. 설정은 `eo-push`로 맨 아래에 둔다.
- 지금 항목은 `is-now`: `brand-soft` 바탕, `ink` 글자, 굵기 800.
- 확인할 건수는 항목 오른쪽 끝에 `<span>`으로 적는다(`brand` 글자).

넣는 것: 아이콘 하나와 항목 이름.

하지 말 것: 요청자·도움자 화면에 쓰지 않는다. 항목을 접거나 두 단계로 만들지 않는다.
''')

# ------------------------------------------------------------ 기초
preview("Icon", "기초", 240, f'''
<div class="eo-icons">
<figure>{IC_PHONE}<figcaption>수화기</figcaption></figure>
<figure>{IC_CHECK}<figcaption>확인</figcaption></figure>
<figure>{IC_CLOSE}<figcaption>아님</figcaption></figure>
<figure>{IC_SPEAKER}<figcaption>다시 듣기</figcaption></figure>
<figure>{IC_GEAR}<figcaption>설정</figcaption></figure>
<figure>{IC_BACK}<figcaption>뒤로</figcaption></figure>
<figure>{IC_BUBBLE}<figcaption>부탁</figcaption></figure>
<figure>{IC_CAL}<figcaption>약속</figcaption></figure>
<figure>{IC_LIST}<figcaption>할 일</figcaption></figure>
<figure>{IC_PEOPLE}<figcaption>도움자</figcaption></figure>
<figure>{IC_BOOK}<figcaption>기록</figcaption></figure>
</div>''')
readme("Icon", '''
아이콘은 열한 개이고 모두 글자와 함께 쓴다. 요청자 화면에 쓰는 것은 앞의 여섯 개(수화기, 확인, 아님, 다시 듣기, 설정, 뒤로)다. 24×24 틀의 선 그림을 화면에 바로 적는다(inline SVG). 색은 둘러싼 글자색을 따른다.

| 이름 | 쓰는 곳 | 선 굵기 | 그림 값(`path d`) |
|---|---|---|---|
| 수화기 | 전화 걸기·끊기·하기 버튼 | 채움 | `M1 13.8C1 3 23 3 23 13.8v2.7c0 1-.6 1.6-1.6 1.6h-4.3c-1 0-1.6-.6-1.6-1.6v-2.9c-2.2-.9-4.8-.9-7 0v2.9c0 1-.6 1.6-1.6 1.6H2.6c-1 0-1.6-.6-1.6-1.6z` |
| 확인 | 신분 확인됨, 해도 되는 일 | 2.8 | `M5 12.5l4.7 4.7L19.5 7` |
| 아님 | 안 되는 일 | 2.4 | `M6 6l12 12M18 6L6 18` |
| 다시 듣기 | 자막을 소리로 다시 듣기 | 2 | `M4 9.5v5h3.5L12 18.5v-13L7.5 9.5zM15.5 9a4.2 4.2 0 0 1 0 6M18 6.5a8 8 0 0 1 0 11` |
| 설정 | 위쪽 글자 버튼, 탭, 옆 메뉴 | 2 (톱니는 3) | 원 둘(반지름 6.2, 2.2)과 톱니 여덟 개. 값은 `TopButton` 미리보기의 SVG를 그대로 쓴다 |
| 뒤로 | 처음으로 | 2 | `M14.5 5.5L8 12l6.5 6.5` |
| 부탁 | 도움자 탭 | 2 | `M4 5.5h16v10.5h-8.5L7 20v-4H4z` |
| 약속 | 도움자 탭 | 2 | `M4 6.5h16V20H4zM4 11h16M8.5 3.5v5M15.5 3.5v5` |
| 할 일 | 운영자 옆 메뉴 | 2 | `M5 6.5h14M5 12h14M5 17.5h14` |
| 도움자 | 운영자 옆 메뉴 | 2 | `SideNav` 미리보기의 SVG를 그대로 쓴다 |
| 기록 | 운영자 옆 메뉴 | 2 | `M6 3.5h12V20.5H6zM9.5 8h5M9.5 12h5` |

- 선 끝과 이음은 둥글게(`stroke-linecap="round"`, `stroke-linejoin="round"`). 수화기는 `fill="currentColor"`, `stroke-width="1"`.
- 버튼 안에서는 30px, 확인 표시와 옆 메뉴에서는 24px, 위쪽 글자 버튼 26px, 탭 28px.

하지 말 것: 글자 없이 아이콘만 두지 않는다. 마이크 그림을 쓰지 않는다. 세 줄(≡) 그림은 운영자 '할 일'에만 쓰고 펼치는 메뉴 단추로 쓰지 않는다. 이모지를 쓰지 않는다. 새 아이콘이 필요하면 먼저 글자만으로 되는지 본다.
''')

preview("Screen", "기초", 800, f'''
<div class="eo-screen">
{SPEAKER_AI}
<h3 class="eo-subtitle"><b>월요일 오전 10시</b>,<br><b>상도1동 주민센터</b>에서<br><b>본인인증</b>,<br>맞으세요?</h3>
<div class="eo-btn-row eo-push"><button type="button" class="eo-btn eo-btn--soft">아니요</button><button type="button" class="eo-btn">네</button></div>
{HANGUP}
</div>''', width=375)
readme("Screen", '''
통화 화면 한 장의 짜임이다. 요청자 화면은 모두 이 틀로 만든다. 기준 크기는 375×780.

위에서 아래로 이 순서를 지킨다.

1. **이름표**(`Speaker`): 누가 말하는지.
2. **자막**(`Subtitle`): 지금 하는 말. 이음ON 한 번, 필요하면 내 말 한 번.
3. **고를 것**: 선택 줄(`OptionRow`) 세 개까지, 또는 안내 카드(`InfoCard`) 하나.
4. **아래 묶음**(첫 요소에 `eo-push`를 붙여 바닥으로 민다): 듣고 있어요(`Listening`) 또는 답 버튼 둘, 그 아래 전화 끊기.

- 여백은 위 `pad-top`, 좌우 `pad-x`, 아래 `pad-bottom`, 덩어리 사이 `gap-lg`.
- 통화 중에는 맨 아래에 전화 끊기가 늘 같은 자리에 있다. 통화가 끝난 화면(약속 잡힘, 안내)에서는 그 자리에 답 버튼이 온다.
- 스크롤 없이 한 화면에 다 보여야 한다. 넘치면 글자를 줄이지 말고 화면을 둘로 나눈다.

넣는 것: 위 네 가지. 상단 바와 탭 메뉴는 없다. 통화 중에 되돌아가는 길은 "아니요"와 전화 끊기이고, 약속 뒤에는 멈추기다. 첫 화면 오른쪽 위의 설정과 설정 화면 왼쪽 위의 처음으로만 `TopButton`으로 둔다.

하지 말 것: 지나간 대화를 위로 쌓지 않는다. 화면 가운데에 떠 있는 창(모달)을 띄우지 않는다.
''')

# ------------------------------------------------------------ 표지
w("components/Cover/preview.html", r'''<!-- @dsCard height=288 -->
<!doctype html>
<html lang="ko">
<head>
<meta charset="utf-8">
<title>이음ON</title>
<style>
  html, body { margin: 0; height: 100%; }
  body { background: var(--bg); color: var(--ink); font-family: var(--font-sans); overflow: hidden; }
  .cover { position: relative; height: 288px; overflow: hidden; }
  .art { position: absolute; top: 0; left: 480px; width: 480px; height: 288px; overflow: hidden; }
  .art svg { display: block; width: 480px; height: 288px; }
  .brand { fill: var(--brand); }
  .soft { fill: var(--brand-soft); }
  .deep { fill: var(--ink); }
  .cut { fill: var(--bg); }
  .row { rx: var(--radius-card); }
  .pill { rx: var(--radius-pill); }
  .call { rx: var(--radius-call); }
  .bar { rx: var(--radius-wave); }
  .words { position: absolute; left: var(--pad-top); bottom: var(--pad-bottom); max-width: 440px; }
  .name { margin: 0; font-size: 112px; line-height: .95; font-weight: 800; letter-spacing: -0.035em; color: var(--ink); }
  .tag { margin: var(--gap-md) 0 0 4px; font-size: 14px; line-height: 20px; color: var(--ink-muted); letter-spacing: -0.16px; }
</style>
</head>
<body>
<div class="cover">
<div class="art" aria-hidden="true">
<svg viewBox="0 0 480 288" width="480" height="288">
<!--
  blocks      brand 원 지름 size-avatar-lg(170) · brand-soft 줄 둘 size-row(84) 높이, 오른쪽 끝으로 흘러나감 · brand 알약 size-button(70) 높이 · ink 알약 size-call(66) 높이 — 960×288의 약 28%
  arrangement 전화 화면을 옆으로 뉜 모양: 왼쪽에 얼굴 자리 원, 오른쪽에 선택 줄 둘과 버튼이 gap-md·gap-lg 간격으로 쌓임
  pattern     글자 그대로의 무늬(파형): README의 "듣고 있어요" 표시. 너비 5px, 사이 gap-wave 막대 다섯 개 묶음을 줄과 알약 위에 놓음
  scales      높이 size-row·size-button·size-call, 간격 gap-md·gap-lg·gap-wave, 모서리 radius-card·radius-pill·radius-call·radius-wave
-->
<circle class="brand" cx="101" cy="101" r="85"/>
<rect class="deep call" x="16" y="206" width="170" height="66" rx="33"/>
<rect class="soft row" x="208" y="8" width="320" height="84" rx="24"/>
<rect class="soft row" x="208" y="104" width="320" height="84" rx="24"/>
<rect class="brand pill" x="208" y="202" width="320" height="70" rx="35"/>
<g class="brand">
<rect class="bar" x="232" y="44" width="5" height="12" rx="3"/><rect class="bar" x="242" y="38" width="5" height="24" rx="3"/><rect class="bar" x="252" y="33" width="5" height="34" rx="3"/><rect class="bar" x="262" y="40" width="5" height="20" rx="3"/><rect class="bar" x="272" y="45" width="5" height="10" rx="3"/>
<rect class="bar" x="290" y="44" width="5" height="12" rx="3"/><rect class="bar" x="300" y="38" width="5" height="24" rx="3"/><rect class="bar" x="310" y="33" width="5" height="34" rx="3"/><rect class="bar" x="320" y="40" width="5" height="20" rx="3"/><rect class="bar" x="330" y="45" width="5" height="10" rx="3"/>
<rect class="bar" x="232" y="140" width="5" height="12" rx="3"/><rect class="bar" x="242" y="134" width="5" height="24" rx="3"/><rect class="bar" x="252" y="129" width="5" height="34" rx="3"/><rect class="bar" x="262" y="136" width="5" height="20" rx="3"/><rect class="bar" x="272" y="141" width="5" height="10" rx="3"/>
</g>
<g class="cut">
<rect class="bar" x="77" y="233" width="5" height="12" rx="3"/><rect class="bar" x="87" y="227" width="5" height="24" rx="3"/><rect class="bar" x="97" y="222" width="5" height="34" rx="3"/><rect class="bar" x="107" y="229" width="5" height="20" rx="3"/><rect class="bar" x="117" y="234" width="5" height="10" rx="3"/>
<rect class="bar" x="232" y="231" width="5" height="12" rx="3"/><rect class="bar" x="242" y="225" width="5" height="24" rx="3"/><rect class="bar" x="252" y="220" width="5" height="34" rx="3"/><rect class="bar" x="262" y="227" width="5" height="20" rx="3"/><rect class="bar" x="272" y="232" width="5" height="10" rx="3"/>
</g>
</svg>
</div>
<div class="words">
<h1 class="name">이음ON</h1>
<p class="tag">말소리가 큰 글자로도 보여요.</p>
</div>
</div>
</body>
</html>
''')

# ------------------------------------------------------------ 자산 설명
w("assets/Characters/README.md", '''
# Characters

통화 상대의 얼굴 그림이다. 배경이 투명한 PNG(713×887)이고 `Avatar`가 원으로 잘라 쓴다.

- `ai-helper.png` — 이음ON AI 도우미. 전화 걸기 전 화면의 큰 그림과 이음ON 이름표 앞 작은 그림에 쓴다.
- `helper.png` — 직접 만나는 도움자. 도움자와 연결된 뒤의 화면에만 쓴다.

표정은 웃는 얼굴 하나뿐이다. 사과하거나 긴급한 화면에서는 큰 그림을 쓰지 않고 작은 이름표 그림만 둔다.
''')

# ------------------------------------------------------------ README
w("README.md", '''
**자막 통화.** 이음ON은 전화를 걸듯 부탁하는 서비스다. 화면 한 장이 통화 한 순간이고, 주고받은 말이 큰 글자로 남는다. 요청자는 78세 독거노인을 기준으로 삼는다. 아래는 화면을 만들 때 따르는 규칙이다.

## 원칙

1. **전화처럼 시작하고 전화처럼 끝낸다.** 첫 화면의 결정은 `전화 걸기` 하나다. 통화 중에는 맨 아래 같은 자리에 늘 `전화 끊기`가 있다.
2. **지금 하는 말만 크게.** 한 화면에는 이음ON의 말 한 번과 내 말 한 번까지만 둔다. 지나간 말은 쌓지 않는다.
3. **한 화면에 결정 하나.** 답은 둘(`네`·`아니요`)이거나 선택 줄 세 개까지다.
4. **말이 안 통해도 끝까지 갈 수 있다.** 고를 것이 정해진 질문에는 누를 수 있는 줄을 함께 둔다. 말을 두 번 못 알아들으면 눌러서 고르기로, 그래도 안 되면 글로 적기로 넘어간다. 누르기만 쓰고 밀기·길게 누르기는 쓰지 않는다.
5. **AI임을 숨기지 않는다.** 전화처럼 보이면 사람인 줄 안다. 걸기 전에 "AI가 받는 전화예요", 정리한 내용에는 "AI가 정리한 내용이에요"를 적는다.
6. **색은 파랑 하나.** `brand`는 누를 것과 약속 내용에만 쓴다. 빨강(`danger`)은 멈추기와 긴급 전화에만 쓴다.

## 말투

- 해요체로 짧게 쓴다. 한 문장에 뜻 하나. 느낌표와 이모지는 쓰지 않는다.
- 이음ON이 먼저 말을 건다: "네, 이음ON입니다. 무엇을 도와드릴까요?"
- 질문은 빠진 것 하나만 묻는다: "언제가 좋으세요?"
- 못 알아들은 것은 서비스 탓으로 말한다: "제가 잘 못 들었어요. 한 번만 더 말씀해 주세요."
- 끝났는지, 남았는지 분명히 말한다: "아직 신청 전이에요. 고칠 수 있어요" / "부탁을 받았어요."
- 날짜와 시간은 풀어 쓴다: "월요일 오전 10시". 숫자 날짜(12/21 10:00)로 쓰지 않는다.
- 기다릴 때는 할 일이 없다고 말해 준다: "기다리시면 돼요."
- 막을 때는 "안 됩니다" 대신 갈 곳을 말한다: "이 일은 은행에서 안전하게 도와드려요."

내부에서 쓰는 말은 화면에 그대로 내지 않는다.

| 내부 용어 | 화면 문구 |
|---|---|
| 과제카드 확인 | (자막으로) …맞으세요? |
| 안전경로 | 어디로 연결할까요? |
| 매칭 중 | 도와줄 분을 찾고 있어요 |
| 미매칭 | 아직 도와줄 분을 못 찾았어요 |
| 인증 도움자 | 도움자 + 신분 확인됨 |
| 체크인 | 만났어요 |
| 차단 | 이 일은 ○○에서 안전하게 도와드려요 |

## 색

- 바탕은 늘 `bg`(흰색) 하나다. 화면 전체를 색으로 칠하지 않는다.
- 글자는 `ink`, 덧붙이는 말은 `ink-muted`.
- `brand`는 으뜸 버튼, 이음ON 이름표, 자막 속 약속 내용, 듣고 있어요, 끝난 단계에 쓴다. `brand` 위 글자는 `on-brand`.
- 누를 수 있는 넓은 면(선택 줄, 버금 버튼, 안내 카드)은 `brand-soft`. 그 위 글자는 `ink`나 `ink-muted`를 쓴다. `brand` 글자는 24px 이상이거나 굵은 19px 이상일 때만 올린다(대비 4.45:1).
- 전화 끊기만 `ink` 바탕에 `on-ink` 글자다. 다른 버튼에 `ink` 바탕을 쓰지 않는다.
- `danger`는 멈추기 글자와 긴급 전화 버튼에만 쓴다. 성공을 초록으로 나타내지 않고 `brand`와 확인 아이콘으로 나타낸다.
- 상태는 색만으로 알리지 않는다. 늘 글자를 함께 쓴다.

## 글자

- 글꼴은 Pretendard 하나(`fonts/PretendardVariable.woff2`). 명조와 기울임은 쓰지 않는다.
- 자막 `text-subtitle`(35px·800)이 화면의 주인공이다. 그다음이 선택 줄 `text-option`(25px), 버튼 `text-button`(22px), 본문 `text-body`(21px), 이름표 `text-label`(20px).
- 요청자 화면의 가장 작은 글자는 `text-note`(16px)이고 고지와 단계 이름에만 쓴다. 본문은 20px 아래로 내리지 않는다.
- `text-body-sm`(18px)은 도움자·운영자 화면에만 쓴다.
- 자간은 기본 -0.16px, 큰 글자는 -0.035em. 줄은 낱말 가운데서 끊지 않는다(`word-break: keep-all`). 자막은 뜻이 끊기는 곳에서 직접 줄을 나눈다.

## 간격과 모양

- 화면 여백은 위 `pad-top`, 좌우 `pad-x`, 아래 `pad-bottom`. 덩어리 사이는 `gap-lg`.
- 이음ON의 말과 내 말 사이는 `gap-turn`을 위아래로 두고 그 가운데 `line` 가로줄(`size-line`)을 긋는다. 화면에서 선은 이것과 글 입력 칸 테두리, 탭과 옆 메뉴의 경계뿐이다.
- 버튼은 높이 `size-button`의 알약(`radius-pill`), 전화 끊기는 `size-call`·`radius-call`, 선택 줄은 `size-row` 이상·`radius-card`.
- 그림자, 흐림 효과, 색 번짐(그러데이션)은 쓰지 않는다. 면은 `bg`와 `brand-soft` 두 가지뿐이다.
- 누르는 것 사이는 `gap-sm` 이상 띄운다.
- 키보드로 옮겨 갈 때의 테두리는 `ink` 3px 실선, 바깥으로 3px 띄운다.

## 화면 짜임

요청자 화면은 `Screen` 컴포넌트의 순서를 따른다: 이름표, 자막, 고를 것, 아래 묶음(듣고 있어요나 답 버튼, 그 아래 전화 끊기). 상단 바, 탭 메뉴, 떠 있는 창은 없다. 설정으로 가는 길은 첫 화면 오른쪽 위의 `TopButton` 하나이고, 통화 중과 약속·진행 화면에는 이동 버튼을 두지 않는다(전화 끊기와 멈추기가 나가는 길이다). 스크롤 없이 한 화면에 다 보여야 하고, 넘치면 화면을 나눈다. 기준 크기는 375×780이다.

도움자 화면도 같은 틀을 쓰되 자막 대신 안내 카드(`InfoCard`)가 가운데 오고, 맨 아래에 탭(`TabBar`)이 붙는다. 운영자 화면은 넓은 화면의 표이고 왼쪽에 옆 메뉴(`SideNav`), `Badge`로 위험도를 나타낸다.

## 그림과 아이콘

- 얼굴 그림은 `assets/Characters`의 두 장이다. `ai-helper.png`는 AI 도우미, `helper.png`는 직접 만나는 도움자. 원으로 잘라 `Avatar`로 쓴다.
- 로고 그림은 아직 없다. 이름은 글자 "이음ON"으로 쓴다(`text-title` 또는 `text-label`).
- 아이콘은 `Icon`에 있는 열한 개뿐이고 늘 글자와 함께 쓴다. 요청자 화면에는 수화기, 확인, 아님, 다시 듣기, 설정, 뒤로만 쓴다. 선 그림을 화면에 바로 적는다. 이모지는 쓰지 않는다.

## 움직임

움직이는 것은 듣고 있어요의 막대뿐이다. 화면이 바뀔 때 밀려 들어오거나 튀는 효과는 넣지 않는다. 기기에서 움직임 줄이기를 켜면 막대도 멈추고 글자만 남는다.

## 11-2안에 더한 것

11-2안 시안 다섯 화면에는 없지만 PRD의 화면을 만드는 데 필요해서 더했다.

| 더한 것 | 까닭 |
|---|---|
| `TextField` | 마이크를 못 쓸 때 글로 부탁하기(RQ-3) |
| `InfoCard` | 기관의 이름·거리·시간·기준일 안내(RT-1·RT-2), 도움자 화면의 부탁 요약 |
| `Badge` | 운영자·도움자 화면의 위험도 다섯 등급 |
| 긴급 버튼(`eo-btn--danger`), `on-danger`, `danger-soft` | 긴급 안내의 119·112·109 전화(SF-1) |
| `text-body-sm` | 도움자·운영자 화면의 본문 |
| `TopButton`, `TabBar`, `SideNav`, `size-nav`, `size-tabbar`, 아이콘 일곱 개 | 설정 등 다른 화면으로 오가는 길. 요청자는 첫 화면의 글자 버튼, 도움자는 아래 탭, 운영자는 옆 메뉴 |
| 듣고 있어요의 "정리하고 있어요" 상태와 막대 움직임 | 기다리는 동안 멈춘 줄 알지 않게(RQ-1) |

## 알아 둘 값

- 버튼 높이는 시안대로 70px, 전화 끊기 66px, 선택 줄 84px이다. 프로젝트 리서치 문서는 주요 버튼 88px 이상을 권한다. 사용성 시험에서 잘못 누르는 일이 잦으면 `size-button`을 올린다.
- `track` 막대는 `bg` 위에서 대비가 낮다(1.5:1). 단계 이름 글자와 늘 함께 쓰는 조건으로 시안 값을 그대로 두었다.
- 색 테마는 기본 하나다. 어두운 화면은 정하지 않았다.
''')

# ------------------------------------------------------------ index
index = {
    "v": 3, "layout": "files",
    "createdOnFiles": {"v": 1, "at": NOW},
    "title": "이음ON 디자인 시스템",
    "namespace": "IeumOn",
    "libraries": [],
    "sections": {},
    "groups": ["Characters"],
    "assetGroups": {"Characters": {"name": "Characters", "tile": "l", "order": ["ai-helper.png", "helper.png"], "files": {
        "ai-helper.png": {"name": "ai-helper.png", "blob": "25bbec05a05d3e18190780c8bf02289e", "size": 533916, "type": "image/png"},
        "helper.png": {"name": "helper.png", "blob": "374b55437775a5d2a9bce4f419c84f53", "size": 503806, "type": "image/png"},
    }}},
    "blobs": {},
    "docs": {"sections": []},
    "lastChange": {"by": "이성현", "at": NOW, "via": "Claude Code", "note": "이동 구성 요소(TopButton, TabBar, SideNav)와 아이콘 일곱 개를 더함"},
}
w("design-system.json", json.dumps(index, ensure_ascii=False, indent=1) + "\n")

for d, _, fs in sorted(os.walk(ROOT)):
    for f in sorted(fs):
        p = os.path.join(d, f)
        print(os.path.relpath(p, ROOT), os.path.getsize(p))
