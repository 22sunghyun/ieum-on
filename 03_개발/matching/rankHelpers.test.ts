import { test } from "node:test";
import assert from "node:assert/strict";
import { rankHelpers, MatchNotAllowedError, type Helper, type HelpRequest } from "./rankHelpers.ts";

const place = { lat: 37.5665, lng: 126.978 };
const at = (dLat: number) => ({ lat: place.lat + dLat, lng: place.lng }); // 0.009도 ≈ 1km
const req: HelpRequest = { id: "r1", type: "digital", risk: "medium", place, desiredStart: "2026-12-20T10:00:00+09:00" };
const slot = [{ start: "2026-12-20T09:00:00+09:00", end: "2026-12-20T12:00:00+09:00" }];
const h = (id: string, o: Partial<Helper> = {}): Helper => ({
  id, certification: "vms1365", certificationValid: true, types: ["digital"], experienced: [],
  base: at(0.0045), availability: slot, restricted: false, ...o,
});

test("필수 조건을 어기면 제외", () => {
  const out = rankHelpers(req, [
    h("ok"),
    h("far", { base: at(0.04) }),
    h("restricted", { restricted: true }),
    h("expired", { certificationValid: false }),
    h("wrongType", { types: ["companion"] }),
    h("noTime", { availability: [{ start: "2026-12-20T15:00:00+09:00", end: "2026-12-20T16:00:00+09:00" }] }),
  ]);
  assert.deepEqual(out.map((r) => r.helperId), ["ok"]);
});

test("요청자가 거부한 도움자는 제외", () => {
  assert.equal(rankHelpers({ ...req, rejectedHelperIds: ["a"] }, [h("a")]).length, 0);
});

test("점수순: 협약기관 > 활동확인", () => {
  const out = rankHelpers(req, [h("v"), h("p", { certification: "partner" })]);
  assert.equal(out[0].helperId, "p");
});

test("거리순·시간순·유형순", () => {
  const hs = [
    h("near", { base: at(0.0009), certification: "idOnly" }),
    h("exp", { base: at(0.02), experienced: ["digital"] }),
    h("late", { availability: [{ start: "2026-12-20T10:40:00+09:00", end: "2026-12-20T12:00:00+09:00" }] }),
  ];
  assert.equal(rankHelpers(req, hs, { sortBy: "distance" })[0].helperId, "near");
  assert.equal(rankHelpers(req, hs, { sortBy: "type" })[0].helperId, "exp");
  assert.equal(rankHelpers(req, hs, { sortBy: "time" }).at(-1)!.helperId, "late");
});

test("최대 3명", () => {
  assert.equal(rankHelpers(req, ["a", "b", "c", "d"].map((i) => h(i))).length, 3);
});

test("낮음·기타·미승인 높음은 서버가 거부", () => {
  assert.throws(() => rankHelpers({ ...req, risk: "low" }, []), MatchNotAllowedError);
  assert.throws(() => rankHelpers({ ...req, type: "other" }, []), MatchNotAllowedError);
  assert.throws(() => rankHelpers({ ...req, risk: "high" }, []), MatchNotAllowedError);
  assert.equal(rankHelpers({ ...req, risk: "high", operatorApproved: true }, []).length, 0);
});

test("추천 이유 한 줄", () => {
  const [r] = rankHelpers(req, [h("a", { base: at(0.0054), experienced: ["digital"] })]);
  assert.equal(r.reason, "1365·VMS 활동 확인, 디지털 도움 경험, 장소까지 600m");
});
