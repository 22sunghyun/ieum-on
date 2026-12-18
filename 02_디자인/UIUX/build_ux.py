# -*- coding: utf-8 -*-
"""이음ON UI·UX 캔버스(11-2안 자막 통화 디자인 시스템 기준)의 화면 파일을 만든다."""
import json, os, datetime, re

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "project")
os.makedirs(ROOT, exist_ok=True)
NOW = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")

FONT = "/_blob/075a3e13940134ca9616fb1e104563d8"
AI = "/_blob/ec26007488491947863c9a1d7bdb1cc1"
HP = "/_blob/974ed36aa92fa3dff7bb12194b3cc46b"

INK, BRAND, MUTED, SOFT, TINT = "#0F1F45", "#1F5EFF", "#56627D", "#E9EFFF", "#BFD3FF"
LINE, TRACK, DANGER, DSOFT, WHITE = "#DBE5FA", "#C9D6EF", "#C8321F", "#FDEEEB", "#FFFFFF"

SVG = '<svg width="{s}" height="{s}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="{w}" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" style="box-sizing: border-box; flex: 0 0 auto; display: block;">{p}</svg>'
P_PHONE = '<path fill="currentColor" stroke-width="1" d="M1 13.8C1 3 23 3 23 13.8v2.7c0 1-.6 1.6-1.6 1.6h-4.3c-1 0-1.6-.6-1.6-1.6v-2.9c-2.2-.9-4.8-.9-7 0v2.9c0 1-.6 1.6-1.6 1.6H2.6c-1 0-1.6-.6-1.6-1.6z"></path>'
P_CHECK = '<path d="M5 12.5l4.7 4.7L19.5 7"></path>'
P_CLOSE = '<path d="M6 6l12 12M18 6L6 18"></path>'
P_SPEAKER = '<path d="M4 9.5v5h3.5L12 18.5v-13L7.5 9.5zM15.5 9a4.2 4.2 0 0 1 0 6M18 6.5a8 8 0 0 1 0 11"></path>'


def icon(kind, size=30):
    p, w = {"phone": (P_PHONE, 2), "check": (P_CHECK, 2.8), "close": (P_CLOSE, 2.4), "speaker": (P_SPEAKER, 2)}[kind]
    return SVG.format(s=size, w=w, p=p)


def avatar(size=34, kind="ai", bg=None):
    src, alt = (AI, "이음ON AI 도우미") if kind == "ai" else (HP, "도움자")
    if size >= 100:   # 큰 그림: 170px 기준 216.4×269.5, -9.4, 6.7
        k = size / 170
        iw, ih, l, t = 216.4 * k, 269.5 * k, -9.4 * k, 6.7 * k
        bg = bg or BRAND
    else:             # 작은 그림: 34px 기준 52.7×65.6, -6, 1.6
        k = size / 34
        iw, ih, l, t = 52.7 * k, 65.6 * k, -6.0 * k, 1.6 * k
        bg = bg or TINT
    return (f'<span style="display: block; box-sizing: border-box; position: relative; width: {size}px; height: {size}px; border-radius: 50%; overflow: hidden; background: {bg}; flex: 0 0 auto;">'
            f'<img src="{src}" alt="{alt}" style="display: block; width: {iw:.1f}px; height: {ih:.1f}px; max-width: none; position: absolute; left: {l:.1f}px; top: {t:.1f}px"></span>')


def speaker(label="이음ON", kind="ai"):
    return f'<p style="margin: 0px; display: flex; align-items: center; gap: 10px; font-size: 20px; font-weight: 700; color: {BRAND};">{avatar(34, kind)}{label}</p>'


def me_label():
    return f'<p style="box-sizing: border-box; margin: 26px 0px 0px; padding: 26px 0px 0px; display: flex; align-items: center; gap: 10px; font-size: 20px; font-weight: 700; color: {MUTED}; justify-content: flex-end; border-top: 2px solid {LINE};">나</p>'


def sub(html, me=False):
    html = html.replace("<b>", f'<b style="color: {BRAND}; font-weight: inherit;">')
    al = " text-align: right;" if me else ""
    return f'<h3 data-sub style="margin: 0px; font-weight: 800; letter-spacing: -0.035em; font-size: 35px; line-height: 1.42;{al}">{html}</h3>'


def body(text, center=False):
    al = " text-align: center;" if center else ""
    return f'<p style="font-size: 21px; color: {MUTED}; line-height: 1.45; margin: 0px;{al}">{text}</p>'


def note(text, push=False):
    m = "auto 0px 0px" if push else "0px"
    return f'<small style="display: block; margin: {m}; text-align: center; font-size: 16px; line-height: 1.4; color: {MUTED};">{text}</small>'


def listening(text="듣고 있어요", wait=False, push=True, href=None):
    color = MUTED if wait else BRAND
    bars = "".join(f'<i style="box-sizing: border-box; font-style: normal; width: 5px; border-radius: 3px; background: currentcolor; height: {h}px;{" margin: 0px 8px 0px 0px;" if n == 4 else ""}"></i>' for n, h in enumerate([12, 24, 34, 20, 10]))
    m = "auto 0px 0px" if push else "0px"
    st = f'box-sizing: border-box; margin: {m}; display: flex; align-items: center; justify-content: center; gap: 5px; font-size: 19px; font-weight: 700; color: {color}; flex: 0 0 auto; height: 34px; text-decoration: none;'
    if href:
        return f'<a href="{href}" style="{st}">{bars}{text}</a>'
    return f'<div style="{st}">{bars}{text}</div>'


BTN = {"primary": (BRAND, WHITE), "soft": (SOFT, INK), "stop": (SOFT, DANGER), "danger": (DANGER, WHITE)}


def btn(text, kind="primary", href=None, ic=None, grow=True, push=False, size=22):
    bg, fg = BTN[kind]
    flex = "1 0 0%" if grow else "0 0 auto"
    m = " margin: auto 0px 0px;" if push else ""
    st = (f'box-sizing: border-box;{m} display: flex; align-items: center; justify-content: center; gap: 10px; font-weight: 700; font-size: {size}px; '
          f'font-family: inherit; letter-spacing: inherit; background: {bg}; color: {fg}; flex: {flex}; height: 70px; border-radius: 35px; border: 0px; padding: 0px; text-decoration: none; white-space: nowrap; cursor: pointer;')
    inner = (icon(ic) if ic else "") + text
    if href:
        return f'<a data-btn href="{href}" style="{st}">{inner}</a>'
    return f'<button data-btn type="button" style="{st}">{inner}</button>'


def btn_row(*btns, push=False):
    m = "auto 0px 0px" if push else "0px"
    return f'<div style="box-sizing: border-box; display: flex; gap: 10px; margin: {m}; flex: 0 0 auto;">{"".join(btns)}</div>'


def hangup(href="Main.dc.html", push=False):
    m = " margin: auto 0px 0px;" if push else ""
    return (f'<a data-btn href="{href}" style="box-sizing: border-box;{m} height: 66px; border-radius: 33px; background: {INK}; color: {WHITE}; display: flex; align-items: center; justify-content: center; gap: 10px; '
            f'font-size: 21px; font-weight: 700; flex: 0 0 auto; text-decoration: none; white-space: nowrap;">{icon("phone")}전화 끊기</a>')


def row(title, meta=None, href=None, label=None, meta_brand=False):
    st = (f'box-sizing: border-box; width: 100%; display: flex; align-items: center; justify-content: space-between; gap: 12px; border-radius: 24px; background: {SOFT}; color: {INK}; '
          f'padding: {"12px" if label else "0px"} 22px; font-size: 25px; line-height: 1.3; letter-spacing: -0.03em; font-family: inherit; min-height: 84px; border: 0px; text-align: left; text-decoration: none; cursor: pointer;')
    left = f'<b style="font-weight: 800; white-space: nowrap;">{title}</b>'
    if label:
        left = f'<span style="display: grid; gap: 2px;"><span style="font-size: 20px; font-weight: 600; letter-spacing: -0.16px; color: {MUTED};">{label}</span>{left}</span>'
    right = ""
    if meta:
        c, wgt = (BRAND, 700) if meta_brand else (MUTED, 600)
        right = f'<span style="font-size: 20px; letter-spacing: -0.16px; color: {c}; font-weight: {wgt}; flex: 0 0 auto; white-space: nowrap;">{meta}</span>'
    if href:
        return f'<a data-row href="{href}" style="{st}">{left}{right}</a>'
    return f'<button data-row type="button" style="{st}">{left}{right}</button>'


def rows(*rs, mt=8):
    return f'<div style="margin: {mt}px 0px 0px; display: grid; gap: 12px;">{"".join(rs)}</div>'


def card(title=None, lines=(), small=None, head=None, href=None, bg=SOFT):
    parts = []
    if head:
        parts.append(head)
    if title:
        parts.append(f'<h4 style="margin: 0px; font-size: 25px; line-height: 1.3; font-weight: 800; letter-spacing: -0.03em;">{title}</h4>')
    for ln in lines:
        parts.append(f'<p style="margin: 0px; font-size: 20px; line-height: 1.45;">{ln}</p>')
    if small:
        parts.append(f'<small style="font-size: 16px; line-height: 1.4; color: {MUTED};">{small}</small>')
    st = f'box-sizing: border-box; display: grid; gap: 8px; padding: 22px; border-radius: 24px; background: {bg}; color: {INK}; text-decoration: none; flex: 0 0 auto;'
    if href:
        return f'<a href="{href}" style="{st}">{"".join(parts)}</a>'
    return f'<div style="{st}">{"".join(parts)}</div>'


def steps(now, push=False):
    names = ["찾기", "만나기", "도움받기", "마침"]
    m = "auto 0px 8px" if push else "0px 0px 8px"
    lis = []
    for n, name in enumerate(names):
        bar = BRAND if n <= now else TRACK
        cur = n == now
        st = f' style="color: {BRAND}; font-weight: 800;"' if cur else ""
        aria = ' aria-current="step"' if cur else ""
        lis.append(f'<li{st}{aria}><span aria-hidden="true" style="display: block; height: 8px; border-radius: 4px; margin-bottom: 8px; background: {bar};"></span>{name}</li>')
    return f'<ol style="box-sizing: border-box; padding: 0px; list-style: none; display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 6px; font-size: 16px; line-height: 1.4; color: {MUTED}; text-align: center; margin: {m}; flex: 0 0 auto;">{"".join(lis)}</ol>'


def verified(text="신분 확인됨"):
    return f'<p style="margin: 0px; display: flex; align-items: center; gap: 8px; color: {BRAND}; font-size: 21px; font-weight: 800;">{icon("check", 24)}{text}</p>'


def badge(text, kind="mid"):
    bg, fg, extra = {"urgent": (DANGER, WHITE, ""), "block": (INK, WHITE, ""), "high": (BRAND, WHITE, ""), "mid": (SOFT, INK, ""),
                     "white": (WHITE, INK, ""), "low": (WHITE, MUTED, f" box-shadow: inset 0 0 0 2px {MUTED};")}[kind]
    return f'<span style="display: inline-flex; align-items: center; height: 32px; padding: 0px 12px; border-radius: 35px; background: {bg}; color: {fg}; font-size: 16px; font-weight: 700; white-space: nowrap;{extra}">{text}</span>'


def screen(*children, center=False):
    al = " align-items: stretch; text-align: center;" if center else ""
    return (f'<div data-screen style="box-sizing: border-box; width: 375px; height: 780px; overflow: hidden; color: {INK}; background: {WHITE}; font-family: Pretendard, &quot;Apple SD Gothic Neo&quot;, sans-serif; word-break: keep-all; letter-spacing: -0.16px; font-size: 16px;">'
            f'<div data-inner style="box-sizing: border-box; height: 100%; display: flex; flex-direction: column; padding: 28px 20px 22px; gap: 14px; position: relative;{al}">{"".join(children)}</div></div>')


PAGES = {}   # path -> (title, root html, w, h, extra css)


def page(path, title, root, w=375, h=780, css=""):
    PAGES[path] = (title, root, w, h, css)
    doc = f'''<!doctype html>
<html lang="ko">
<head>
<meta charset="utf-8">
<title>{title}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<style>
@font-face{{font-family:"Pretendard";src:url("{FONT}") format("woff2");font-weight:45 930}}
body{{margin:0}}
a{{color:{BRAND}}}a:hover{{color:{INK}}}
{css}</style>
</helmet>
{root}
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{{"$preview":{{"width":{w},"height":{h}}}}}'>
class Component extends DCLogic {{
renderVals() {{ return {{}}; }}
}}
</script>
</body>
</html>
'''
    with open(os.path.join(ROOT, path), "w", encoding="utf-8") as f:
        f.write(doc)


AIS = speaker()
F = lambda name: name + ".dc.html"

import math
def svg(p, s=26, w=2):
    return SVG.format(s=s, w=w, p=p)
_teeth = "".join(f"M{12+6.2*math.cos(a):.1f} {12+6.2*math.sin(a):.1f}L{12+9.2*math.cos(a):.1f} {12+9.2*math.sin(a):.1f}" for a in [i*math.pi/4 for i in range(8)])
GEAR = f'<circle cx="12" cy="12" r="6.2"></circle><circle cx="12" cy="12" r="2.2"></circle><path stroke-width="3" d="{_teeth}"></path>'
BACK = '<path d="M14.5 5.5L8 12l6.5 6.5"></path>'
BUBBLE = '<path d="M4 5.5h16v10.5h-8.5L7 20v-4H4z"></path>'
CAL = '<path d="M4 6.5h16V20H4zM4 11h16M8.5 3.5v5M15.5 3.5v5"></path>'
LIST = '<path d="M5 6.5h14M5 12h14M5 17.5h14"></path>'
PEOPLE = '<circle cx="9" cy="8.5" r="3.2"></circle><path d="M3 19.5c0-3.4 2.7-5.6 6-5.6s6 2.2 6 5.6M16 5.6a3.2 3.2 0 0 1 0 5.8M17.5 14.3c2.1.7 3.5 2.6 3.5 5.2"></path>'
BOOK = '<path d="M6 3.5h12V20.5H6zM9.5 8h5M9.5 12h5"></path>'


def topbtn(text, p, href, right=False):
    m = "0px 0px 0px auto" if right else "0px auto 0px 0px"
    return (f'<a data-btn href="{href}" style="box-sizing: border-box; margin: {m}; height: 48px; padding: 0px 18px 0px 12px; border-radius: 24px; background: {SOFT}; color: {INK}; display: flex; align-items: center; gap: 6px; '
            f'font-size: 20px; font-weight: 700; text-decoration: none; white-space: nowrap; flex: 0 0 auto; align-self: {"flex-end" if right else "flex-start"};">{svg(p)}{text}</a>')


def tabbar(now):
    def tab(text, p, href):
        on = text == now
        c, wgt = (BRAND, 800) if on else (MUTED, 600)
        st = f'box-sizing: border-box; flex: 1 0 0%; display: grid; justify-items: center; align-content: center; gap: 4px; color: {c}; font-family: inherit; letter-spacing: inherit; font-size: 16px; font-weight: {wgt}; text-decoration: none; border: 0px; padding: 0px; background: none; cursor: pointer;'
        inner = svg(p, 28, 2.4 if on else 2) + text
        if href:
            return f'<a href="{href}"{" aria-current=\"page\"" if on else ""} style="{st}">{inner}</a>'
        return f'<button type="button" style="{st}">{inner}</button>'
    return (f'<nav aria-label="도움자 메뉴" style="box-sizing: border-box; display: flex; height: 76px; margin: 0px -20px -22px; padding: 0px 12px; border-top: 2px solid {LINE}; background: {WHITE}; flex: 0 0 auto;">'
            + tab("부탁", BUBBLE, F("h1-1")) + tab("내 약속", CAL, F("h2-1")) + tab("설정", GEAR, None) + '</nav>')


def sidenav():
    def item(text, p, on=False, count=None):
        bg, c, wgt = (SOFT, INK, 800) if on else ("transparent", MUTED, 600)
        cnt = f'<span style="margin-left: auto; font-size: 16px; font-weight: 800; color: {BRAND};">{count}</span>' if count else ""
        return f'<button type="button"{" aria-current=\"page\"" if on else ""} style="box-sizing: border-box; width: 100%; display: flex; align-items: center; gap: 10px; height: 52px; padding: 0px 14px; border: 0px; border-radius: 16px; background: {bg}; color: {c}; font-family: inherit; letter-spacing: inherit; font-size: 18px; font-weight: {wgt}; text-align: left; cursor: pointer;">{svg(p, 24)}{text}{cnt}</button>'
    return (f'<nav aria-label="운영자 메뉴" style="box-sizing: border-box; flex: 0 0 196px; height: 800px; padding: 36px 14px; border-right: 2px solid {LINE}; display: flex; flex-direction: column; gap: 6px;">'
            f'<b style="display: block; padding: 0px 14px 20px; font-size: 21px; font-weight: 800; letter-spacing: -0.03em; color: {BRAND};">이음ON 운영</b>'
            + item("할 일", LIST, True, 4) + item("도움자", PEOPLE) + item("기록", BOOK)
            + f'<span style="margin-top: auto; display: grid;">{item("설정", GEAR)}</span></nav>')

# =============================================================== 1. 전화 걸기
page("Main.dc.html", "U1 전화 걸기", screen(
    topbtn("설정", GEAR, F("u1-3"), right=True),
    f'<div style="display: grid; place-items: center; margin: auto 0px 20px;">{avatar(170)}</div>',
    '<h3 style="margin: 0px; font-weight: 800; letter-spacing: -0.035em; font-size: 33px; line-height: 1.32;">이음ON</h3>',
    body("말소리가 큰 글자로도 보여요"),
    btn("전화 걸기", href=F("u2-1"), ic="phone", grow=False, push=True),
    note("AI가 받는 전화예요"),
    center=True))

page(F("u1-2"), "U1 하던 부탁이 있을 때", screen(
    topbtn("설정", GEAR, F("u1-3"), right=True),
    f'<a href="{F("u6-1")}" style="box-sizing: border-box; display: grid; gap: 6px; padding: 20px 22px; border-radius: 24px; background: {SOFT}; color: {INK}; text-decoration: none; text-align: left; flex: 0 0 auto;">'
    f'<span style="font-size: 20px; font-weight: 600; color: {MUTED};">하시던 부탁이 있어요</span>'
    '<b style="font-size: 25px; line-height: 1.3; font-weight: 800; letter-spacing: -0.03em;">월요일 오전 10시<br>상도1동 주민센터</b>'
    f'<span style="font-size: 20px; font-weight: 700; color: {BRAND};">눌러서 이어 보기</span></a>',
    f'<div style="display: grid; place-items: center; margin: auto 0px 6px;">{avatar(170)}</div>',
    '<h3 style="margin: 0px; font-weight: 800; letter-spacing: -0.035em; font-size: 33px; line-height: 1.32;">이음ON</h3>',
    body("새 부탁은 전화로 말씀하세요"),
    btn("전화 걸기", href=F("u2-1"), ic="phone", grow=False, push=True),
    note("AI가 받는 전화예요"),
    center=True))

page(F("u1-3"), "U1 설정", screen(
    topbtn("처음으로", BACK, "Main.dc.html"),
    '<h3 style="margin: 4px 0px 0px; font-weight: 800; letter-spacing: -0.035em; font-size: 33px; line-height: 1.32;">설정</h3>',
    rows(row("글자 크기", "크게"), row("말소리 빠르기", "천천히"), row("보호자 연락처", "딸 김OO"), row("담당자에게 전화", "평일 낮"), mt=4),
    note("바꾸면 바로 적용돼요", push=True)))

# =============================================================== 2. 이야기하기
page(F("u2-1"), "U2 첫마디", screen(
    speaker("이음ON AI 도우미"),
    sub("네, 이음ON입니다.<br>무엇을<br>도와드릴까요?"),
    f'<p style="margin: 4px 0px 0px; font-size: 20px; font-weight: 600; color: {MUTED};">이렇게 말씀하시면 돼요</p>',
    rows(row("말동무가 필요해요", href=F("u2-2")), row("휴대폰이 어려워요", href=F("u2-2")), row("병원에 같이 가요", href=F("u2-2")), mt=0),
    listening(href=F("u2-2")),
    hangup()))

page(F("u2-2"), "U2 듣는 중", screen(
    AIS,
    sub("무엇을<br>도와드릴까요?"),
    me_label(),
    sub("복지 신청하는데<br>휴대폰 인증을<br>못 하겠어요", me=True),
    listening("천천히 말씀하세요"),
    btn_row(btn("다시 말하기", "soft", href=F("u2-1")), btn("다 말했어요", href=F("u2-3"))),
    hangup()))

page(F("u2-3"), "U2 되묻기", screen(
    AIS,
    sub("네, 알겠어요.<br>언제가 좋으세요?"),
    me_label(),
    sub("월요일 아침이<br>좋아요", me=True),
    listening(href=F("u2-7")),
    hangup()))

page(F("u2-4"), "U2 못 알아들었을 때", screen(
    AIS,
    sub("제가 잘<br>못 들었어요.<br>한 번만 더<br>말씀해 주세요."),
    body("전화기를 가까이 대고 천천히 말씀하시면 잘 들려요."),
    listening(href=F("u2-5")),
    hangup()))

page(F("u2-5"), "U2 눌러서 고르기", screen(
    AIS,
    sub("눌러서<br>골라 주세요."),
    rows(row("말동무", href=F("u2-3")), row("휴대폰", href=F("u2-3")), row("병원", href=F("u2-3"))),
    btn("글로 적을게요", "soft", href=F("u2-6"), grow=False, push=True),
    hangup()))

page(F("u2-6"), "U2 글로 적기", screen(
    AIS,
    sub("여기에<br>적어 주세요."),
    f'<textarea aria-label="부탁할 내용" rows="3" placeholder="예) 휴대폰 인증을 못 하겠어요" style="box-sizing: border-box; display: block; width: 100%; height: 170px; margin: 8px 0px 0px; padding: 22px; border: 2px solid {MUTED}; border-radius: 24px; background: {WHITE}; color: {INK}; font-family: inherit; font-size: 25px; line-height: 1.3; font-weight: 600; letter-spacing: -0.03em; resize: none; flex: 0 0 auto;"></textarea>',
    btn("다 적었어요", href=F("u2-7"), grow=False, push=True),
    hangup()))

page(F("u2-7"), "U2 정리하는 중", screen(
    AIS,
    sub("잘 들었어요.<br>정리하고 있어요."),
    body("잠시만 기다리시면 돼요."),
    listening("정리하고 있어요", wait=True, href=F("u3-1")),
    hangup()))

# =============================================================== 3. 부탁 확인
page(F("u3-1"), "U3 부탁 확인", screen(
    AIS,
    sub("<b>월요일 오전 10시</b>,<br><b>상도1동 주민센터</b>에서<br><b>본인인증</b>,<br>맞으세요?"),
    f'<button type="button" style="box-sizing: border-box; margin: auto 0px 0px; display: flex; align-items: center; justify-content: center; gap: 8px; height: 48px; border: 0px; padding: 0px; background: none; color: {BRAND}; font-family: inherit; letter-spacing: inherit; font-size: 20px; font-weight: 700; flex: 0 0 auto; cursor: pointer;">{icon("speaker", 28)}다시 듣기</button>',
    note("AI가 정리한 내용이에요. 아직 신청 전이에요."),
    btn_row(btn("아니요", "soft", href=F("u3-2")), btn("네", href=F("u4-1"))),
    hangup()))

page(F("u3-2"), "U3 고칠 곳 고르기", screen(
    AIS,
    sub("어디를<br>고칠까요?"),
    rows(row("월요일 오전 10시", "고치기", href=F("u2-3"), label="언제", meta_brand=True),
         row("상도1동 주민센터", "고치기", href=F("u3-1"), label="어디서", meta_brand=True),
         row("휴대폰 본인인증", "고치기", href=F("u3-1"), label="무엇을", meta_brand=True)),
    listening("말씀하셔도 돼요"),
    hangup()))

# =============================================================== 4. 갈 곳 안내
page(F("u4-1"), "U4 어디로 연결할까요", screen(
    AIS,
    sub("어디로<br>연결할까요?"),
    rows(row("디지털배움터", "무료"), row("상도1동 주민센터", "350m", href=F("u4-2")), row("도움자", "함께 가요", href=F("u4-3"))),
    note("시연용 데이터 · 공공데이터 2026년 12월 기준"),
    listening(),
    hangup()))

MAP = (f'<div role="img" aria-label="상도1동 주민센터 둘레 지도" style="box-sizing: border-box; position: relative; height: 132px; border-radius: 24px; background: {SOFT}; overflow: hidden; flex: 0 0 auto;">'
       f'<span style="position: absolute; left: 0px; right: 0px; top: 84px; height: 14px; background: {WHITE};"></span>'
       f'<span style="position: absolute; left: 92px; top: 0px; bottom: 0px; width: 14px; background: {WHITE};"></span>'
       f'<span style="position: absolute; left: 106px; right: 0px; top: 30px; height: 10px; background: {WHITE};"></span>'
       f'<span style="position: absolute; left: 236px; top: 40px; bottom: 34px; width: 10px; background: {WHITE};"></span>'
       f'<span style="position: absolute; left: 150px; top: 46px; width: 30px; height: 30px; border-radius: 50%; background: {BRAND}; box-shadow: 0 0 0 6px {WHITE};"></span>'
       f'<span style="position: absolute; left: 194px; top: 46px; height: 30px; padding: 0px 12px; border-radius: 35px; background: {WHITE}; color: {INK}; font-size: 16px; font-weight: 700; display: flex; align-items: center;">주민센터</span>'
       '</div>')

page(F("u4-2"), "U4 가까운 기관 안내", screen(
    AIS,
    sub("<b>상도1동 주민센터</b>가<br>가까워요."),
    MAP,
    card("걸어서 5분", ["평일 오전 9시부터 오후 6시"], "시연용 데이터 · 공공데이터 2026년 12월 기준"),
    btn_row(btn("전화하기", "soft", ic="phone"), btn("여기로 갈게요", href=F("u6-7")), push=True),
    hangup()))

page(F("u4-3"), "U4 도움자 찾는 중", screen(
    AIS,
    sub("도와줄 분을<br>찾고 있어요.<br>기다리시면 돼요."),
    body("찾으면 바로 알려 드릴게요. 전화를 끊으셔도 돼요."),
    steps(0, push=True),
    listening("찾고 있어요", wait=True, push=False, href=F("u6-1")),
    hangup()))

page(F("u4-4"), "U4 도움자를 못 찾았을 때", screen(
    AIS,
    sub("아직 도와줄 분을<br>못 찾았어요.<br>담당자가<br>전화드릴게요."),
    card("상도1동 주민센터", ["먼저 가 보셔도 돼요. 걸어서 5분이에요."]),
    btn("주민센터에 전화하기", ic="phone", grow=False, push=True),
    hangup()))

# =============================================================== 5. 안전하게 막기
page(F("u5-1"), "U5 다른 곳에서 도와드려요", screen(
    AIS,
    sub("이 일은 <b>은행</b>에서<br>안전하게<br>도와드려요."),
    body("돈을 보내는 일은 도움자가 대신할 수 없어요."),
    card("가까운 은행 창구", ["신분증을 가지고 가시면 직원이 도와드려요."], "시연용 데이터"),
    btn("은행에 전화하기", ic="phone", grow=False, push=True),
    hangup()))

page(F("u5-2"), "U5 긴급 안내", screen(
    AIS,
    sub("혼자 두지<br>않을게요.<br>지금 전화로<br>이야기해요."),
    btn("109 전화하기", "danger", ic="phone", grow=False),
    note("자살예방 상담전화 · 밤낮 없이 받아요"),
    btn_row(btn("119 구급", "soft", ic="phone"), btn("112 경찰", "soft", ic="phone")),
    note("담당자에게도 알렸어요", push=True),
    hangup()))

# =============================================================== 6. 만나고 마치기
page(F("u6-1"), "U6 약속이 잡혔어요", screen(
    AIS,
    sub("<b>김OO 도움자</b>와<br><b>월요일 오전 10시</b>,<br><b>상도1동 주민센터</b>에서<br>만나요."),
    verified(),
    body("그때까지 기다리시면 돼요."),
    steps(1, push=True),
    btn_row(btn("멈추기", "stop", href=F("u6-6")), btn("전화하기", ic="phone"))))

page(F("u6-2"), "U6 담당자가 확인하는 중", screen(
    AIS,
    sub("담당자가<br>확인하고 있어요.<br>기다리시면 돼요."),
    body("휠체어로 가시는 길이라 더 꼼꼼히 준비하고 있어요."),
    steps(0, push=True),
    btn_row(btn("부탁 그만두기", "soft", href="Main.dc.html"), btn("알겠어요", href="Main.dc.html"))))

page(F("u6-3"), "U6 만났어요", screen(
    AIS,
    sub("<b>김OO 도움자</b>를<br>만나셨어요?"),
    f'<p style="margin: 0px; display: flex; align-items: center; gap: 10px; color: {BRAND}; font-size: 21px; font-weight: 800;">{avatar(34, "helper")}김OO · 신분 확인됨</p>',
    body("상도1동 주민센터 1층에서 기다리고 있어요."),
    steps(1, push=True),
    btn_row(btn("아직이에요", "soft", href=F("u6-1")), btn("만났어요", href=F("u6-4")))))

page(F("u6-4"), "U6 도움받는 중", screen(
    AIS,
    sub("<b>본인인증</b>을<br>함께 하고 있어요."),
    body("인증번호는 직접 누르세요. 도움자는 옆에서 알려 드리기만 해요."),
    steps(2, push=True),
    btn_row(btn("멈추기", "stop", href=F("u6-6")), btn("다 끝났어요", href=F("u6-5")))))

page(F("u6-5"), "U6 마친 뒤 묻기", screen(
    AIS,
    sub("잘 마치셨어요.<br>다음에도 도움을<br>받고 싶으세요?"),
    steps(3, push=True),
    btn("다시 도움받고 싶어요", href=F("u6-7"), grow=False),
    btn("불편했어요", "soft", href=F("u6-7"), grow=False)))

page(F("u6-6"), "U6 멈췄을 때", screen(
    AIS,
    sub("도움을 멈췄어요.<br>담당자에게<br>알렸어요."),
    body("곧 연락드릴게요. 받기만 하셔도 돼요."),
    btn("처음으로", "soft", href="Main.dc.html", grow=False, push=True)))

page(F("u6-7"), "U6 또 부탁하기", screen(
    AIS,
    sub("고맙습니다.<br>또 필요하시면<br>전화 주세요."),
    btn("또 부탁하기", href=F("u2-1"), ic="phone", grow=False, push=True),
    note("AI가 받는 전화예요")))

# =============================================================== 도움자
HPS = speaker("김OO 도움자", "helper")


def li(kind, text):
    color = BRAND if kind == "check" else DANGER
    return f'<li style="display: flex; align-items: flex-start; gap: 8px; font-size: 18px; line-height: 1.5;"><span style="color: {color}; padding-top: 2px;">{icon(kind, 22)}</span>{text}</li>'


def listcard(title, kind, items):
    return (f'<div style="box-sizing: border-box; display: grid; gap: 8px; padding: 20px 22px; border-radius: 24px; background: {SOFT}; flex: 0 0 auto;">'
            f'<h4 style="margin: 0px; font-size: 20px; line-height: 1.2; font-weight: 700;">{title}</h4>'
            f'<ul style="margin: 0px; padding: 0px; list-style: none; display: grid; gap: 6px;">{"".join(li(kind, t) for t in items)}</ul></div>')


page(F("h1-1"), "H1 도움자 홈", screen(
    HPS,
    sub("새 부탁이<br>왔어요."),
    card("휴대폰 본인인증 도움", ["월요일 오전 10시 · 한 시간쯤", "상도1동 주민센터"],
         "추천한 까닭: 디지털 도움 인증, 만날 곳까지 600m",
         head=f'<div style="display: flex; gap: 8px;">{badge("디지털 도움", "white")}{badge("위험도 중간", "white")}</div>'),
    note("수락하기 전에는 요청자 이름과 주소가 보이지 않아요"),
    btn_row(btn("어려워요", "soft"), btn("수락하기", href=F("h2-1")), push=True),
    tabbar("부탁")))

page(F("h2-1"), "H2 도움 진행", screen(
    HPS,
    sub("<b>월요일 오전 10시</b><br>상도1동 주민센터"),
    listcard("해도 되는 일", "check", ["앱 설치와 인증 방법 알려 주기", "옆에서 화면 같이 보기"]),
    listcard("안 되는 일", "close", ["인증번호 대신 받거나 누르기", "은행 로그인이나 돈 보내기", "집까지 함께 가기"]),
    btn_row(btn("문제가 있어요", "soft"), btn("만났어요", href=F("h2-2")), push=True),
    tabbar("내 약속")))

page(F("h2-2"), "H2 마침 확인", screen(
    HPS,
    sub("도움을<br>마치셨나요?"),
    body("요청자도 확인해야 끝나요. 서로 다르면 담당자가 살펴봐요."),
    card("휴대폰 본인인증 도움", ["오전 10시 2분에 시작했어요."]),
    steps(2, push=True),
    btn_row(btn("아직이에요", "soft", href=F("h2-1")), btn("마쳤어요", href=F("h1-1"))),
    tabbar("내 약속")))

# =============================================================== 운영자
TH = f'padding: 0px 12px 12px; text-align: left; font-size: 16px; font-weight: 700; color: {MUTED};'


def td(html, sel=False, first=False, last=False):
    bg = f" background: {SOFT};" if sel else ""
    rad = (" border-radius: 16px 0px 0px 16px;" if first else "") + (" border-radius: 0px 16px 16px 0px;" if last else "") if sel else ""
    return f'<td style="padding: 18px 12px; font-size: 18px; line-height: 1.5; vertical-align: middle;{bg}{rad}">{html}</td>'


def tr(level, kind, when, typ, what, state, sel=False):
    return ("<tr>" + td(badge(level, kind), sel, first=True) + td(f'<span style="white-space: nowrap;">{when}</span>', sel) + td(f'<span style="white-space: nowrap;">{typ}</span>', sel) + td(what, sel)
            + td(f'<b style="font-weight: 700; white-space: nowrap;">{state}</b>', sel, last=True) + "</tr>")


def kv(k, v):
    return f'<p style="margin: 0px; font-size: 18px; line-height: 1.5;"><b style="font-weight: 700;">{k}</b> {v}</p>'


admin = (
    f'<div style="box-sizing: border-box; width: 1280px; height: 800px; overflow: hidden; padding: 36px 40px; display: flex; flex-direction: column; gap: 28px; color: {INK}; background: {WHITE}; font-family: Pretendard, &quot;Apple SD Gothic Neo&quot;, sans-serif; word-break: keep-all; letter-spacing: -0.16px; font-size: 16px;">'
    '<div style="display: flex; align-items: flex-end; justify-content: space-between; gap: 24px;">'
    '<div style="display: grid; gap: 6px;"><h1 style="margin: 0px; font-size: 33px; line-height: 1.32; font-weight: 800; letter-spacing: -0.035em;">확인할 부탁 4건</h1>'
    f'<p style="margin: 0px; font-size: 18px; line-height: 1.5; color: {MUTED};">긴급, 높음, 연결 안 됨 순서로 보여요.</p></div>'
    f'<div style="display: flex; align-items: center; gap: 8px;">{badge("긴급 1", "urgent")}{badge("높음 1", "high")}{badge("연결 안 됨 1", "mid")}{badge("멈춤 1", "block")}</div></div>'
    '<div style="display: flex; gap: 32px; align-items: flex-start; flex: 1 1 0%; min-height: 0px;">'
    '<div style="flex: 1 1 0%; min-width: 0px; display: grid; gap: 16px;">'
    '<table class="q" style="width: 100%;"><thead><tr>'
    f'<th scope="col" style="width: 15%; {TH}">등급</th><th scope="col" style="width: 25%; {TH}">들어온 때</th><th scope="col" style="width: 15%; {TH}">종류</th><th scope="col" style="width: 25%; {TH}">내용</th><th scope="col" style="width: 20%; {TH}">할 일</th>'
    '</tr></thead><tbody>'
    + tr("긴급", "urgent", "오늘 오전 9시 12분", "말동무", "위기 신호가 있는 말. 109를 안내함", "마무리 확인")
    + tr("높음", "high", "오늘 오전 9시 40분", "병원동행", "휠체어로 병원 검사 동행", "승인 또는 차단", sel=True)
    + tr("연결 안 됨", "mid", "어제 오후 4시 20분", "디지털 도움", "시간이 맞는 도움자가 없음", "전화로 확인")
    + tr("멈춤", "block", "어제 오후 2시 5분", "디지털 도움", "요청자가 멈추기를 누름", "양쪽 이야기 듣기")
    + '</tbody></table>'
    f'<small style="font-size: 16px; line-height: 1.4; color: {MUTED};">시연용 데이터 · 이름과 연락처는 가려져 있어요.</small></div>'
    f'<div style="box-sizing: border-box; flex: 0 0 430px; align-self: stretch; display: flex; flex-direction: column; gap: 14px; padding: 28px; border-radius: 24px; background: {SOFT};">'
    f'<div style="display: flex; align-items: center; gap: 8px;">{badge("높음", "high")}<span style="font-size: 16px; font-weight: 700; color: {MUTED};">병원동행 · 오늘 오전 9시 40분</span></div>'
    '<h2 style="margin: 0px; font-size: 25px; line-height: 1.3; font-weight: 800; letter-spacing: -0.03em;">휠체어로 병원 검사에 함께 갈 사람</h2>'
    '<p style="margin: 0px; font-size: 18px; line-height: 1.5;">“휠체어 타는데 병원 검사받으러 같이 가 줄 사람이 필요해요”</p>'
    '<h3 style="margin: 10px 0px 0px; font-size: 20px; line-height: 1.2; font-weight: 700;">이렇게 판정했어요</h3>'
    '<div style="display: grid; gap: 4px;">' + kv("걸린 규칙", "휠체어 이동이 있는 병원동행") + kv("AI 의견", "중간 (확신 0.86)") + kv("최종", "높음. 규칙과 AI 중 높은 쪽") + '</div>'
    '<h3 style="margin: 10px 0px 0px; font-size: 20px; line-height: 1.2; font-weight: 700;">승인하면</h3>'
    '<p style="margin: 0px; font-size: 18px; line-height: 1.5;">공식 동행서비스를 먼저 안내하고, 도움자는 병원 안의 접수·이동·수납만 돕습니다.</p>'
    + btn_row(btn("차단하고 기관 안내", "white" if False else "soft", size=20), btn("승인", size=20), push=True).replace(f"background: {SOFT}; color: {INK}", f"background: {WHITE}; color: {INK}")
    + f'<small style="display: block; text-align: center; font-size: 16px; line-height: 1.4; color: {MUTED};">누가 언제 판정했는지 기록에 남아요.</small>'
    '</div></div></div>')

_old = "box-sizing: border-box; width: 1280px; height: 800px; overflow: hidden; padding: 36px 40px;"
assert admin.count(_old) == 1 and admin.count("flex: 0 0 430px;") == 1 and admin.count("gap: 32px; align-items: flex-start;") == 1
admin = admin.replace(_old, "box-sizing: border-box; flex: 1 1 0%; min-width: 0px; height: 800px; overflow: hidden; padding: 36px 32px;")
admin = admin.replace("flex: 0 0 430px;", "flex: 0 0 350px;").replace("gap: 32px; align-items: flex-start;", "gap: 24px; align-items: flex-start;")
admin = admin.replace("padding: 28px; border-radius: 24px;", "padding: 24px; border-radius: 24px;").replace(">차단하고 기관 안내<", ">차단<")
for _d in ("오늘", "어제"):
    admin = admin.replace(f'<span style="white-space: nowrap;">{_d} ', f'<span>{_d} ')
admin = re.sub(r'<div style="display: flex; align-items: center; gap: 8px;"><span[^>]*>긴급 1</span>.*?</div>', "", admin, count=1)
admin = (f'<div style="box-sizing: border-box; width: 1280px; height: 800px; overflow: hidden; display: flex; color: {INK}; background: {WHITE}; font-family: Pretendard, &quot;Apple SD Gothic Neo&quot;, sans-serif; word-break: keep-all; letter-spacing: -0.16px; font-size: 16px;">{sidenav()}{admin}</div>')

page(F("a1-1"), "A1 운영자", admin, w=1280, h=800,
     css=f".q{{border-collapse:separate;border-spacing:0;overflow:clip}}\n.q td{{border-bottom:2px solid {LINE}}}\n.q tbody tr:last-child td{{border-bottom:0}}\n")

# =============================================================== 캔버스 색인
ROWS = [
    ("t1", "1. 전화 걸기", ["Main.dc.html", "u1-2", "u1-3"],
     "PRD U1 · RQ-1\n첫 화면의 결정은 '전화 걸기' 하나예요. 큰 마이크 버튼 대신 전화를 거는 것으로 시작해요.\n하던 부탁이 있으면 맨 위에 보여 주고 이어 갈 수 있어요.\n설정은 첫 화면 오른쪽 위에만 있어요. 통화 중에는 '전화 끊기', 약속 뒤에는 '멈추기'로 나오고 따로 메뉴를 두지 않아요."),
    ("t2", "2. 이야기하기", ["u2-1", "u2-2", "u2-3", "u2-4", "u2-5", "u2-6", "u2-7"],
     "PRD U2 · RQ-1~5\n이음ON이 먼저 말을 걸고, 예시 세 줄은 눌러도 돼요.\n말은 본인이 '다 말했어요'로 끝내요.\n못 알아들으면: 다시 말하기 → 눌러서 고르기 → 글로 적기.\n빠진 것은 한 번에 하나만 되물어요."),
    ("t3", "3. 부탁 확인", ["u3-1", "u3-2"],
     "PRD U3 · RQ-4, RQ-6\n언제·어디서·무엇을 한 문장으로 읽어 주고 '네'를 눌러야 접수돼요.\n'아직 신청 전'이라고 알려 주고, '아니요'를 누르면 고칠 곳 하나만 골라요."),
    ("t4", "4. 갈 곳 안내", ["u4-1", "u4-2", "u4-3", "u4-4"],
     "PRD U4 · RT-1~6\n공식 서비스 → 가까운 기관 → 도움자 순서로 세 줄.\n기관은 한 곳씩, 지도보다 '걸어서 5분'과 전화 버튼을 먼저 보여 줘요.\n도움자를 못 찾으면 솔직히 알리고 기관을 안내해요.\n낮음 등급과 기타 유형에는 '도움자' 줄이 없어요."),
    ("t5", "5. 안전하게 막기", ["u5-1", "u5-2"],
     "PRD U5 · SF-1~3\n막을 때는 '안 됩니다' 대신 갈 곳과 전화 버튼을 보여 줘요.\n긴급은 설명보다 전화 버튼이 먼저예요. 확인 화면을 기다리지 않고 바로 떠요."),
    ("t6", "6. 만나고 마치기", ["u6-1", "u6-2", "u6-3", "u6-4", "u6-5", "u6-6", "u6-7"],
     "PRD U6 · SF-4~6, DN-2~4\n단계 막대보다 한 문장이 먼저예요.\n도움이 이어지는 동안 '멈추기'가 늘 같은 자리에 있어요.\n만남과 마침은 위치 없이 버튼으로, 양쪽이 다 눌러야 끝나요.\n별점 대신 두 가지로만 물어요."),
    ("t7", "도움자 화면", ["h1-1", "h2-1", "h2-2"],
     "PRD H1·H2 · DN-1, RT-5, RT-8\n수락 전에는 요청자 이름과 주소가 보이지 않아요.\n추천한 까닭을 한 줄로 보여 줘요.\n해도 되는 일과 안 되는 일을 만나기 전에 다시 보여 줘요.\n아래 탭 3개(부탁, 내 약속, 설정)로 오가요."),
    ("t8", "운영자 화면", ["a1-1"],
     "PRD A1 · OP-1, OP-2, SF-4\n긴급 → 높음 → 연결 안 됨 순서의 할 일 목록.\n판정 근거(걸린 규칙, AI 의견)를 보고 승인하거나 차단해요.\n왼쪽 옆 메뉴로 할 일·도움자·기록·설정을 오가요."),
]

boards, order, notes = {}, [], {}
PITCH_Y = 1140
INTERACTIVE = {p for p, (_, root, _, _, _) in PAGES.items() if "href=" in root}
for r, (nid, title, files, memo) in enumerate(ROWS):
    y = r * PITCH_Y
    x = 0
    for f in files:
        path = f if f.endswith(".dc.html") else F(f)
        t, _, w, h, _ = PAGES[path]
        entry = {"x": x, "y": y, "w": w, "h": h, "title": t}
        if w == 375:
            entry["radius"] = 40
        if path in INTERACTIVE:
            entry["is_interactive"] = True
        boards[path] = entry
        order.append(path)
        x += w + 80
    notes[nid] = {"kind": "title1", "x": 0, "y": y - 260, "text": title, "maxW": max(x - 80, 830)}
    notes["m" + nid[1:]] = {"x": -520, "y": y, "w": 440, "text": memo, "size": 24, "fill": "blue"}

notes["diff"] = {"x": 1445, "y": 0, "w": 560, "size": 24, "fill": "orange", "text": (
    "PRD와 다르게 그린 곳 (11-2안 기준)\n"
    "· U1: 큰 마이크 버튼 → 전화 걸기\n"
    "· U1의 예시 3개 → 통화 첫 화면으로 옮김\n"
    "· U3: 맞아요/고칠래요 → 네/아니요, 고칠 곳은 다음 화면\n"
    "· U4: 지도는 기관 한 곳을 볼 때만\n"
    "· 글자 18px·버튼 56px → 자막 35px·버튼 70px\n"
    "· 화면 문구: 과제카드·매칭·체크인 같은 말은 쓰지 않음")}

canvas = {
    "v": 3,
    "createdOnFiles": {"v": 1, "at": NOW},
    "title": "이음ON UI·UX",
    "launch": {"view": "canvas"},
    "pages": [],
    "boards": boards,
    "order": order,
    "notes": notes,
    "designSystems": [{"title": "이음ON 디자인 시스템", "namespace": "ieumon", "artifact": "https://claude.ai/artifact/J1ndNu65pRrqCEqofHBNfj", "version": "1797588054-5de6", "copiedAt": NOW}],
}
with open(os.path.join(ROOT, "canvas.json"), "w", encoding="utf-8") as f:
    json.dump(canvas, f, ensure_ascii=False, indent=1)

# 링크가 모두 실제 파일을 가리키는지 확인
bad = []
for p, (_, root, *_r) in PAGES.items():
    for h in re.findall(r'href="([^"]+)"', root):
        if h not in PAGES:
            bad.append((p, h))
print("pages", len(PAGES), "bad links", bad)

# =============================================================== 확인용 한 장
FONT_FILE = "file://" + os.path.join(HERE, "..", "디자인_시스템", "project", "fonts", "PretendardVariable.woff2")
imgs = {AI: "file://" + os.path.join(HERE, "..", "디자인_시스템", "assets", "ai-helper.png"), HP: "file://" + os.path.join(HERE, "..", "디자인_시스템", "assets", "helper.png")}
cells = []
for p in order:
    t, root, w, h, css = PAGES[p]
    for k, v in imgs.items():
        root = root.replace(k, v)
    cells.append(f'<figure data-path="{p}" style="margin:0"><figcaption style="font:14px sans-serif;margin:0 0 6px">{p} · {t}</figcaption><div style="outline:1px solid #bbb;width:{w}px;height:{h}px">{root}</div></figure>')
check = f'''<!doctype html><html lang="ko"><head><meta charset="utf-8"><style>
@font-face{{font-family:"Pretendard";src:url("{FONT_FILE}") format("woff2");font-weight:45 930}}
body{{margin:20px;background:#f3f3f3;display:flex;flex-wrap:wrap;gap:28px;align-items:flex-start}}
.q{{border-collapse:separate;border-spacing:0;overflow:clip}} .q td{{border-bottom:2px solid {LINE}}} .q tbody tr:last-child td{{border-bottom:0}}
#report{{flex:0 0 100%;font:14px/1.5 monospace;white-space:pre-wrap;background:#fff;padding:12px}}
</style></head><body><pre id="report">checking</pre>{"".join(cells)}
<script>
document.fonts.ready.then(function(){{
  var out=[];
  document.querySelectorAll('figure').forEach(function(fig){{
    var p=fig.dataset.path, probs=[];
    var inner=fig.querySelector('[data-inner]')||fig.firstElementChild.nextElementSibling.firstElementChild;
    if(inner.scrollHeight>inner.clientHeight+1) probs.push('세로 넘침 '+inner.scrollHeight+'>'+inner.clientHeight);
    if(inner.scrollWidth>inner.clientWidth+1) probs.push('가로 넘침 '+inner.scrollWidth+'>'+inner.clientWidth);
    var box=inner.getBoundingClientRect();
    inner.querySelectorAll('*').forEach(function(el){{var r=el.getBoundingClientRect(); if(r.width>0&&(r.bottom>box.bottom+1||r.right>box.right+1)&&!el.closest('[role=img]')&&!el.closest('span[style*="border-radius: 50%"]')) probs.push('밖으로 나감: '+el.tagName+' '+(el.textContent||'').slice(0,12));}});
    fig.querySelectorAll('[data-sub]').forEach(function(h){{var want=(h.innerHTML.match(/<br>/g)||[]).length+1; var got=Math.round(h.getBoundingClientRect().height/(35*1.42)); if(got!==want) probs.push('자막 줄 수 '+got+'≠'+want+': '+h.textContent.slice(0,14));}});
    fig.querySelectorAll('[data-btn],[data-row]').forEach(function(b){{ if(b.scrollWidth>b.clientWidth+1) probs.push('버튼 글자 넘침: '+b.textContent); }});
    fig.querySelectorAll('[data-row]').forEach(function(b){{ var r=b.getBoundingClientRect(); if(r.height>100) probs.push('줄 높이 '+Math.round(r.height)+': '+b.textContent.slice(0,10)); }});
    var last=inner.lastElementChild.getBoundingClientRect();
    var free=Math.round(box.bottom-22-last.bottom);
    out.push(p+'  '+(probs.length?probs.join(' | '):'ok')+'  (아래 남는 곳 '+free+'px)');
  }});
  document.getElementById('report').textContent=out.join('\\n');
  document.title='done';
}});
</script></body></html>'''
with open(os.path.join(HERE, "check.html"), "w", encoding="utf-8") as f:
    f.write(check)
print("interactive", len(INTERACTIVE))
