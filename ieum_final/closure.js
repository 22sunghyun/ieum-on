// closure.js - 공식서비스·기관으로 요청을 마칠 때 보여 줄 연락처와 신청방법을 만든다.
// 값은 서버가 조회한 공공데이터 항목에서만 가져온다. AI나 요청자가 보낸 값은 쓰지 않는다.

// 요청을 어디로 이어 갈지 (PRD 5장 6~7단계). 도움자는 요청자가 고를 때만 거친다.
const ROUTES = new Set(['official', 'venue', 'helper']);
const CLOSED_STATE = 'closed_official';

function normalizeRoute(value) {
  return ROUTES.has(value) ? value : 'helper';
}

// item: 공식서비스(category 'official') 또는 기관·만남 장소. kind: 'official' | 'venue'
function buildClosure(kind, item) {
  if (!item) return null;
  const hint = item.contact_hint || null;
  const phone = item.phone || (hint && hint.phone) || '';
  const isUrl = value => typeof value === 'string' && /^https?:\/\//.test(value);
  const applyUrl = isUrl(item.source) ? item.source : '';

  let how;
  if (kind === 'official') {
    how = phone
      ? `전화 ${phone}로 문의하거나, 아래 누리집에서 신청 방법을 확인하세요.`
      : '아래 누리집에서 신청 방법을 확인하세요.';
  } else {
    how = item.phone
      ? `전화 ${item.phone}로 먼저 문의한 뒤 찾아가세요.`
      : hint
        ? `이곳은 전화번호가 없어요. 가까운 ${hint.name} ${hint.phone}로 문의한 뒤 찾아가세요.`
        : '직접 찾아가 문의하세요.';
  }

  return {
    kind,
    name: item.name,
    phone,
    phoneFrom: item.phone ? item.name : hint ? hint.name : '',
    address: kind === 'venue' ? item.street || '' : '',
    summary: kind === 'official' ? item.street || '' : '',
    howToApply: how,
    applyUrl,
    source: item.source_name || (isUrl(item.source) ? '공공데이터' : item.source) || '공공데이터',
    sourceDate: item.source_date || '',
  };
}

module.exports = { ROUTES, CLOSED_STATE, normalizeRoute, buildClosure };
