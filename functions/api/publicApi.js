// functions/api/publicApi.js
// 공공데이터포털 OpenAPI 8종을 서버에서 부르는 모듈. 키(Cloudflare의 DATA_GO_KR_SERVICE_KEY)는 서버 밖으로 나가지 않는다.
// 호출 규칙은 03_개발/publicdata/dataGoKr.ts(키 정규화·결과코드 검사·키 가림)를 그대로 쓴다.
// 하루 호출 한도가 작은 API(중앙부처복지·사회서비스 제공기관: 100회)를 지키려고 결과를 Cloudflare 캐시에 둔다.

import { callDataGoKr, DATA_GO_KR_APIS, DataGoKrError } from '../../03_개발/publicdata/dataGoKr.ts';

// 브라우저가 직접 고를 수 있는 값은 이름 모양과 길이만 허용한다. 주소·경로는 고정이라 다른 곳으로 보낼 수 없다.
const PARAM_NAME = /^[A-Za-z][A-Za-z0-9_]{0,29}$/;
const MAX_VALUE_LEN = 100;
const MAX_ROWS = 100;
const KEY_PARAMS = new Set(['serviceKey', 'ServiceKey', 'servicekey']);

// 하루 한도 100회 API는 길게, 나머지는 짧게 둔다(초).
function ttlOf(api) {
  return api.dailyLimit && api.dailyLimit <= 1000 ? 6 * 3600 : 3600;
}

export function listPublicApis() {
  return Object.values(DATA_GO_KR_APIS).map(a => ({
    id: a.id, name: a.name, datasetId: a.datasetId, dailyLimit: a.dailyLimit, defaults: a.sample
  }));
}

// <item> 안의 한 단계 태그를 { 태그: 값 }으로 바꾼다. 공공데이터포털 XML 응답 대부분이 이 모양이다.
function xmlItems(body) {
  return [...body.matchAll(/<(item|servList|row)>([\s\S]*?)<\/\1>/g)].map(m => {
    const out = {};
    for (const f of m[2].matchAll(/<([A-Za-z][A-Za-z0-9_]*)>(?:<!\[CDATA\[)?([\s\S]*?)(?:\]\]>)?<\/\1>/g)) out[f[1]] = f[2].trim();
    return out;
  });
}

function shape(api, result) {
  const base = {
    api: api.id, name: api.name, datasetId: api.datasetId,
    resultCode: result.resultCode ?? null, totalCount: result.totalCount ?? null
  };
  const text = result.body.trim();
  if (text.startsWith('{') || text.startsWith('[')) {
    try { return { ...base, format: 'json', data: JSON.parse(text) }; } catch (_) { /* 아래 XML 처리 */ }
  }
  return { ...base, format: 'xml', items: xmlItems(text) };
}

function cleanParams(api, searchParams) {
  const params = { ...api.sample };
  let rows = Number(searchParams.get('numOfRows'));
  rows = Number.isFinite(rows) && rows > 0 ? Math.min(Math.floor(rows), MAX_ROWS) : 10;
  params.numOfRows = rows;
  for (const [k, v] of searchParams) {
    if (k === 'numOfRows' || KEY_PARAMS.has(k)) continue;
    if (!PARAM_NAME.test(k) || v.length > MAX_VALUE_LEN) continue;
    params[k] = v;
  }
  return params;
}

// id의 API를 부른다. env.DATA_GO_KR_SERVICE_KEY가 키. 캐시에 있으면 호출하지 않는다.
export async function fetchPublicApi(id, searchParams, env) {
  const api = DATA_GO_KR_APIS[id];
  if (!api) throw new DataGoKrError('지원하지 않는 공공데이터 API예요.', undefined, 404);
  const params = cleanParams(api, searchParams);

  const cache = typeof caches !== 'undefined' ? caches.default : null;
  const cacheKey = new Request(`https://public-data.cache.invalid/${id}?${new URLSearchParams(
    Object.entries(params).sort(([a], [b]) => a.localeCompare(b)).map(([k, v]) => [k, String(v)])
  )}`);
  if (cache) {
    const hit = await cache.match(cacheKey);
    if (hit) return { ...(await hit.json()), cached: true };
  }

  const result = await callDataGoKr(id, params, {
    serviceKey: env.DATA_GO_KR_SERVICE_KEY,
    fetch: (url, init) => fetch(url, { ...init, signal: AbortSignal.timeout(8000) })
  });
  const out = { ...shape(api, result), fetchedAt: new Date().toISOString() };
  if (cache) {
    await cache.put(cacheKey, new Response(JSON.stringify(out), {
      headers: { 'Content-Type': 'application/json', 'Cache-Control': `public, max-age=${ttlOf(api)}` }
    }));
  }
  return { ...out, cached: false };
}

// 병·의원 목록(동작구). 대화·시설 조회가 쓴다. 못 받으면 빈 목록(이름을 지어내지 않는다).
let hospitalCache = { at: 0, rows: [] };
export async function loadHospitals(env) {
  if (hospitalCache.rows.length && Date.now() - hospitalCache.at < 6 * 3600_000) return hospitalCache.rows;
  const rows = [];
  try {
    for (let page = 1; page <= 5; page++) {
      const r = await fetchPublicApi('hospital', new URLSearchParams({ pageNo: String(page), numOfRows: '100' }), env);
      for (const x of r.items || []) {
        const lat = Number(x.wgs84Lat), lng = Number(x.wgs84Lon);
        if (!x.dutyName || !x.dutyAddr || !Number.isFinite(lat) || !Number.isFinite(lng)) continue;
        rows.push({
          id: `hospital-${x.hpid || x.dutyName}`, kind: 'hospital', category: 'hospital', name: x.dutyName,
          address: x.dutyAddr, street: x.dutyAddr, phone: x.dutyTel1 || '', lat, lng, area: '동작구',
          note: x.dutyDivNam || '', source: '국립중앙의료원 전국 병·의원 찾기 서비스(15000736)'
        });
      }
      if (!(r.items || []).length || page * 100 >= Number(r.totalCount || 0)) break;
    }
  } catch (_) { /* 시간 초과·키 없음·연결 실패: 빈 목록 */ }
  if (rows.length) hospitalCache = { at: Date.now(), rows };
  return hospitalCache.rows;
}

export { DataGoKrError };
