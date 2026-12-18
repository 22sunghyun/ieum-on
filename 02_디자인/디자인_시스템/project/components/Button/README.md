# Button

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
