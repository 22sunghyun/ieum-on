// 도움자 추천 순위 계산 (PRD 9.2). 서버(Workers)에서만 실행한다.
// 순수 함수라 DB·네트워크에 의존하지 않는다. 후보 목록은 호출하는 쪽에서 DB로 가져온다.

export type RequestType = "companion" | "digital" | "hospital" | "other";
export type Risk = "low" | "medium" | "high";
export type Certification = "partner" | "vms1365" | "idOnly";
export type SortBy = "score" | "type" | "distance" | "time";

export interface HelpRequest {
  id: string;
  type: RequestType;
  risk: Risk;
  /** 높음 등급은 운영자 승인 뒤에만 추천한다. */
  operatorApproved?: boolean;
  /** 만남 장소 좌표 (공공장소). */
  place: { lat: number; lng: number };
  /** 희망 시작 시각 (ISO 8601). */
  desiredStart: string;
  /** 요청자가 거부한 도움자 id. */
  rejectedHelperIds?: string[];
}

export interface Helper {
  id: string;
  certification: Certification | null; // null 또는 만료면 제외
  certificationValid: boolean;
  /** 맡을 수 있는 유형. */
  types: RequestType[];
  /** 같은 유형 교육·경험이 있는 유형. */
  experienced: RequestType[];
  /** 활동 기준 위치. 지도에는 표시하지 않는다(SF-5). */
  base: { lat: number; lng: number };
  /** 가능한 시간대 (ISO 8601). */
  availability: { start: string; end: string }[];
  /** 신고·멈추기로 제한된 상태. */
  restricted: boolean;
}

export interface Ranked {
  helperId: string;
  total: number;
  scores: { certification: number; type: number; distance: number; time: number };
  distanceKm: number;
  /** 희망 시각과 가장 가까운 가능 시간대의 차이(분). 0이면 같음. */
  timeGapMin: number;
  /** "디지털 도움 인증, 장소까지 600m" 형식의 한 줄 이유 (RT-5). */
  reason: string;
}

export class MatchNotAllowedError extends Error {}

export const MAX_DISTANCE_KM = 3;
export const MAX_SUGGESTIONS = 3;
const HOUR_MS = 3_600_000;

const TYPE_LABEL: Record<RequestType, string> = {
  companion: "말동무",
  digital: "디지털 도움",
  hospital: "병원동행",
  other: "기타",
};
const CERT_LABEL: Record<Certification, string> = {
  partner: "협약기관 추천",
  vms1365: "1365·VMS 활동 확인",
  idOnly: "본인확인",
};
const CERT_SCORE: Record<Certification, number> = { partner: 35, vms1365: 25, idOnly: 10 };

export function distanceKm(a: { lat: number; lng: number }, b: { lat: number; lng: number }): number {
  const rad = (d: number) => (d * Math.PI) / 180;
  const h =
    Math.sin(rad(b.lat - a.lat) / 2) ** 2 +
    Math.cos(rad(a.lat)) * Math.cos(rad(b.lat)) * Math.sin(rad(b.lng - a.lng) / 2) ** 2;
  return 2 * 6371 * Math.asin(Math.sqrt(h));
}

/** 희망 시각과 가능 시간대의 차이(분). 시간대 안에 들면 0, 모두 1시간 넘게 벗어나면 null. */
function timeGapMin(desiredIso: string, slots: Helper["availability"]): number | null {
  const t = Date.parse(desiredIso);
  let best: number | null = null;
  for (const s of slots) {
    const start = Date.parse(s.start);
    const end = Date.parse(s.end);
    const gap = t < start ? start - t : t > end ? t - end : 0;
    if (gap <= HOUR_MS && (best === null || gap < best)) best = gap;
  }
  return best === null ? null : Math.round(best / 60_000);
}

/** RT-7: 낮음 등급·기타 유형은 추천하지 않는다. 서버가 직접 거부한다. */
export function assertMatchable(req: HelpRequest): void {
  if (req.type === "other") throw new MatchNotAllowedError("기타 유형은 도움자를 추천하지 않습니다.");
  if (req.risk === "low") throw new MatchNotAllowedError("낮음 등급은 도움자를 추천하지 않습니다.");
  if (req.risk === "high" && !req.operatorApproved)
    throw new MatchNotAllowedError("높음 등급은 운영자 승인 뒤에만 추천합니다.");
}

/** 필수 조건을 거르고 점수를 계산한다. 조건을 하나라도 어기면 null. */
export function scoreHelper(req: HelpRequest, h: Helper): Ranked | null {
  if (!h.certificationValid || !h.certification) return null;
  if (!h.types.includes(req.type)) return null;
  if (h.restricted) return null;
  if (req.rejectedHelperIds?.includes(h.id)) return null;

  const km = distanceKm(req.place, h.base);
  if (km > MAX_DISTANCE_KM) return null;

  const gap = timeGapMin(req.desiredStart, h.availability);
  if (gap === null) return null;

  const scores = {
    certification: CERT_SCORE[h.certification],
    type: h.experienced.includes(req.type) ? 25 : 10,
    distance: Math.round(20 * (1 - km / MAX_DISTANCE_KM) * 10) / 10,
    time: gap === 0 ? 20 : 10,
  };
  const total = scores.certification + scores.type + scores.distance + scores.time;
  const dist = km < 1 ? `${Math.round(km * 10) * 100}m` : `${km.toFixed(1)}km`;
  const reason =
    `${CERT_LABEL[h.certification]}, ` +
    `${h.experienced.includes(req.type) ? `${TYPE_LABEL[req.type]} 경험` : `${TYPE_LABEL[req.type]} 가능`}, ` +
    `장소까지 ${dist}`;
  return { helperId: h.id, total, scores, distanceKm: km, timeGapMin: gap, reason };
}

// 정렬 기준별 비교 함수. 앞 기준이 같으면 나머지 기준으로 가른다. 마지막은 id로 고정해 결과가 매번 같게 한다.
const COMPARATORS: Record<SortBy, (a: Ranked, b: Ranked) => number> = {
  score: (a, b) => b.total - a.total || a.distanceKm - b.distanceKm || a.timeGapMin - b.timeGapMin,
  type: (a, b) => b.scores.type - a.scores.type || b.total - a.total || a.distanceKm - b.distanceKm,
  distance: (a, b) => a.distanceKm - b.distanceKm || b.total - a.total || a.timeGapMin - b.timeGapMin,
  time: (a, b) => a.timeGapMin - b.timeGapMin || b.total - a.total || a.distanceKm - b.distanceKm,
};

/**
 * 도움자를 거르고 점수순(기본) 또는 유형·거리·시간순으로 정렬해 최대 3명을 돌려준다.
 * 유형 적합이 같으면 점수 → 거리 순, 거리·시간 정렬도 같은 값이면 총점이 높은 쪽이 앞이다.
 */
export function rankHelpers(
  req: HelpRequest,
  helpers: Helper[],
  opts: { sortBy?: SortBy; limit?: number } = {},
): Ranked[] {
  assertMatchable(req);
  const sortBy = opts.sortBy ?? "score";
  const limit = Math.min(opts.limit ?? MAX_SUGGESTIONS, MAX_SUGGESTIONS);
  return helpers
    .map((h) => scoreHelper(req, h))
    .filter((r): r is Ranked => r !== null)
    .sort((a, b) => COMPARATORS[sortBy](a, b) || a.helperId.localeCompare(b.helperId))
    .slice(0, limit);
}
