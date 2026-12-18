// 공공데이터포털 OpenAPI 호출 (PRD 13장 공공데이터). 서버(Workers)와 노트북 적재 도구에서만 쓴다.
// 인증키는 인자로 받는다. Workers에서는 env.DATA_GO_KR_SERVICE_KEY, 노트북에서는 .env 값을 넘긴다.
// 브라우저 코드에서 import하지 않는다. 키가 화면에 노출된다.

export type DataGoKrApiId =
  | "nationalWelfare"
  | "localWelfare"
  | "welfareFacility"
  | "volunteer"
  | "hospital"
  | "population"
  | "privateResource"
  | "socialServiceProvider";

export interface DataGoKrApi {
  id: DataGoKrApiId;
  name: string;
  /** 공공데이터포털 데이터셋 ID. https://www.data.go.kr/data/{datasetId}/openapi.do */
  datasetId: string;
  url: string;
  /** 인증키 파라미터 이름. 사회서비스 제공기관만 대문자 ServiceKey를 쓴다. */
  keyParam: "serviceKey" | "ServiceKey";
  /** 개발계정 하루 호출 한도. 100회 API는 요청마다 부르지 말고 적재해서 쓴다. */
  dailyLimit: number | null;
  /** 2026-12-18 실제 호출로 확인한 예시 조건 (서울 동작구). */
  sample: Record<string, string>;
}

const B = "https://apis.data.go.kr";
const DONGJAK = "1159000000"; // 서울 동작구 행정기관코드

export const DATA_GO_KR_APIS: Record<DataGoKrApiId, DataGoKrApi> = {
  nationalWelfare: {
    id: "nationalWelfare", name: "한국사회보장정보원_중앙부처복지서비스", datasetId: "15090532",
    url: `${B}/B554287/NationalWelfareInformationsV001/NationalWelfarelistV001`, keyParam: "serviceKey", dailyLimit: 100,
    sample: { callTp: "L", srchKeyCode: "001" },
  },
  localWelfare: {
    id: "localWelfare", name: "한국사회보장정보원_지자체복지서비스", datasetId: "15108347",
    url: `${B}/B554287/LocalGovernmentWelfareInformations/LcgvWelfarelist`, keyParam: "serviceKey", dailyLimit: 1000,
    sample: {},
  },
  welfareFacility: {
    id: "welfareFacility", name: "한국사회보장정보원_사회복지시설정보서비스 현황", datasetId: "15001848",
    url: `${B}/B554287/sclWlfrFcltInfoInqirService2/getFcltKindCodeInfoInqire2`, keyParam: "serviceKey", dailyLimit: 10000,
    sample: {},
  },
  volunteer: {
    id: "volunteer", name: "한국사회복지협의회_봉사활동정보 조회", datasetId: "15077681",
    url: `${B}/B460014/vmsdataview/getCenterList`, keyParam: "serviceKey", dailyLimit: 10000,
    sample: {},
  },
  hospital: {
    id: "hospital", name: "국립중앙의료원_전국 병·의원 찾기 서비스", datasetId: "15000736",
    url: `${B}/B552657/HsptlAsembySearchService/getHsptlMdcncListInfoInqire`, keyParam: "serviceKey", dailyLimit: 1000,
    sample: { Q0: "서울특별시", Q1: "동작구" },
  },
  population: {
    id: "population", name: "행정안전부_행정동별(통반단위) 성/연령별 주민등록 인구수", datasetId: "15108072",
    url: `${B}/1741000/admmSexdAgePpltn/selectAdmmSexdAgePpltn`, keyParam: "serviceKey", dailyLimit: null,
    sample: { type: "json", admmCd: DONGJAK, srchFrYm: "202511", srchToYm: "202511", lv: "1", regSeCd: "1" },
  },
  privateResource: {
    id: "privateResource", name: "한국사회보장정보원_자원정보서비스 현황", datasetId: "15001839",
    // jrsdSggCd(관할 시군구 코드)가 없으면 "데이터 없음"으로 온다.
    url: `${B}/B554287/resrceInfoInqireService2/getPrvateResrcInfoInqire2`, keyParam: "serviceKey", dailyLimit: 10000,
    sample: { jrsdSggCd: DONGJAK },
  },
  // 주의: 이 API는 2026-12-18 확인 결과 틀린 키로도 데이터가 온다. 키가 맞는지 이 API로 판단하지 않는다.
  socialServiceProvider: {
    id: "socialServiceProvider", name: "한국사회보장정보원_사회서비스 제공기관 정보 검색", datasetId: "15057683",
    // 이 API만 기관 서버로 직접 부른다 (참고문서 OpenAPI활용가이드_사회서비스전자바우처 기준).
    url: "https://api.socialservice.or.kr:444/api/service/provider/providerList", keyParam: "ServiceKey", dailyLimit: 100,
    sample: {},
  },
};

export class DataGoKrError extends Error {
  code: string | undefined;
  status: number;
  constructor(message: string, code: string | undefined, status: number) {
    super(message);
    this.name = "DataGoKrError";
    this.code = code;
    this.status = status;
  }
}

export interface DataGoKrResult {
  status: number;
  /** "00"·"0"·"INFO-0"이면 정상. */
  resultCode: string | undefined;
  resultMsg: string | undefined;
  totalCount: number | undefined;
  /** 응답 본문. type=json을 지원하는 API는 JSON, 나머지는 XML 문자열. */
  body: string;
}

/** 포털의 Encoding 키를 넣어도 동작하도록 Decoding 형태로 맞춘다. */
export function normalizeServiceKey(key: string | undefined): string {
  const k = (key ?? "").trim();
  if (!k) throw new DataGoKrError("DATA_GO_KR_SERVICE_KEY가 비어 있습니다. 03_개발/publicdata/API_인증키_발급가이드.md를 보세요.", undefined, 0);
  return k.includes("%") ? decodeURIComponent(k) : k;
}

const pick = (body: string, tags: string[]): string | undefined => {
  for (const t of tags) {
    const m = body.match(new RegExp(`<${t}>([^<]*)</${t}>`)) ?? body.match(new RegExp(`"${t}"\\s*:\\s*"?([^",}]*)`));
    if (m) return m[1].trim();
  }
  return undefined;
};

const OK = new Set(["00", "0", "000", "INFO-0"]);
const HINT: Record<string, string> = {
  "30": "등록되지 않은 키. 승인 직후면 1~2시간 뒤 다시 시도",
  "22": "하루 호출 한도 초과",
  "12": "API 주소가 없거나 폐기됨",
  "31": "활용기간 만료",
  "32": "등록되지 않은 IP",
};

/**
 * API 하나를 부른다. 결과 코드가 정상이 아니면 DataGoKrError를 던진다.
 * 오류 메시지와 로그에는 키가 들어가지 않는다.
 */
export async function callDataGoKr(
  id: DataGoKrApiId,
  params: Record<string, string | number>,
  opts: { serviceKey: string | undefined; fetch?: typeof fetch },
): Promise<DataGoKrResult> {
  const api = DATA_GO_KR_APIS[id];
  const key = normalizeServiceKey(opts.serviceKey);
  const q = new URLSearchParams({ pageNo: "1", numOfRows: "10" });
  for (const [k, v] of Object.entries(params)) q.set(k, String(v));
  q.set(api.keyParam, key);
  const doFetch = opts.fetch ?? fetch;
  let res: Response;
  try {
    res = await doFetch(`${api.url}?${q}`);
  } catch (e) {
    throw new DataGoKrError(`${api.name}: 연결 실패 (${String((e as Error).message ?? e).split(key).join("***")})`, undefined, 0);
  }
  const body = (await res.text()).split(key).join("***");
  const resultCode = pick(body, ["resultCode", "returnReasonCode"]);
  const resultMsg = pick(body, ["resultMsg", "returnAuthMsg", "errMsg"]);
  const tc = pick(body, ["totalCount"]);
  const result: DataGoKrResult = { status: res.status, resultCode, resultMsg, totalCount: tc ? Number(tc) : undefined, body };
  if (body.includes("SERVICE_KEY_IS_NOT_REGISTERED")) throw new DataGoKrError(`${api.name}: ${HINT["30"]}`, "30", res.status);
  if (!res.ok || (resultCode !== undefined && !OK.has(resultCode))) {
    const hint = resultCode ? HINT[resultCode] : undefined;
    throw new DataGoKrError(`${api.name}: HTTP ${res.status}, 결과코드 ${resultCode ?? "?"} ${resultMsg ?? ""}${hint ? ` (${hint})` : ""}`.trim(), resultCode, res.status);
  }
  return result;
}
