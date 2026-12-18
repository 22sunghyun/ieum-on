# Badge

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
