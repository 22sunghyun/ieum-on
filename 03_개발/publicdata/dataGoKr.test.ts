import { test } from "node:test";
import assert from "node:assert/strict";
import { callDataGoKr, normalizeServiceKey, DataGoKrError, DATA_GO_KR_APIS } from "./dataGoKr.ts";

const KEY = "abc+def/ghi=";
const fake = (body: string, status = 200) => {
  const calls: string[] = [];
  const f = (async (url: string) => {
    calls.push(url);
    return new Response(body, { status });
  }) as unknown as typeof fetch;
  return { f, calls };
};

test("키가 비어 있으면 가이드 위치를 알려 주는 오류", () => {
  assert.throws(() => normalizeServiceKey(""), /API_인증키_발급가이드/);
  assert.throws(() => normalizeServiceKey(undefined), DataGoKrError);
});

test("Encoding 키를 넣어도 Decoding 키로 바꾼다", () => {
  assert.equal(normalizeServiceKey("abc%2Bdef%2Fghi%3D"), KEY);
  assert.equal(normalizeServiceKey(` ${KEY} `), KEY);
});

test("API마다 맞는 키 파라미터 이름으로 보낸다", async () => {
  const ok = "<response><header><resultCode>00</resultCode></header><body><totalCount>3</totalCount></body></response>";
  const a = fake(ok);
  const r = await callDataGoKr("hospital", { Q1: "동작구" }, { serviceKey: KEY, fetch: a.f });
  const u = new URL(a.calls[0]);
  assert.equal(u.searchParams.get("serviceKey"), KEY);
  assert.equal(u.searchParams.get("Q1"), "동작구");
  assert.equal(r.totalCount, 3);

  const b = fake(ok);
  await callDataGoKr("socialServiceProvider", {}, { serviceKey: KEY, fetch: b.f });
  assert.equal(new URL(b.calls[0]).searchParams.get("ServiceKey"), KEY);
  assert.equal(new URL(b.calls[0]).searchParams.get("serviceKey"), null);
});

test("JSON 응답의 결과코드도 읽는다", async () => {
  const a = fake('{"Response":{"head":{"resultCode":"0","resultMsg":"NORMAL_SERVICE","totalCount":"17"}}}');
  const r = await callDataGoKr("population", DATA_GO_KR_APIS.population.sample, { serviceKey: KEY, fetch: a.f });
  assert.equal(r.resultCode, "0");
  assert.equal(r.totalCount, 17);
});

test("미등록 키·한도 초과는 이유를 알려 주고, 오류에 키가 나오지 않는다", async () => {
  const echo = `<OpenAPI_ServiceResponse><cmmMsgHeader><returnAuthMsg>SERVICE_KEY_IS_NOT_REGISTERED_ERROR</returnAuthMsg><returnReasonCode>30</returnReasonCode><key>${KEY}</key></cmmMsgHeader></OpenAPI_ServiceResponse>`;
  await assert.rejects(callDataGoKr("volunteer", {}, { serviceKey: KEY, fetch: fake(echo).f }), (e: DataGoKrError) => {
    assert.equal(e.code, "30");
    assert.match(e.message, /1~2시간/);
    assert.ok(!e.message.includes(KEY));
    return true;
  });
  const limit = "<response><header><resultCode>22</resultCode><resultMsg>LIMITED_NUMBER_OF_SERVICE_REQUESTS_EXCEEDS_ERROR</resultMsg></header></response>";
  await assert.rejects(callDataGoKr("nationalWelfare", {}, { serviceKey: KEY, fetch: fake(limit).f }), /한도 초과/);
});

test("연결 오류 메시지에서도 키를 지운다", async () => {
  const boom = (async () => { throw new Error(`fetch failed for ?serviceKey=${KEY}`); }) as unknown as typeof fetch;
  await assert.rejects(callDataGoKr("localWelfare", {}, { serviceKey: KEY, fetch: boom }), (e: Error) => !e.message.includes(KEY));
});
