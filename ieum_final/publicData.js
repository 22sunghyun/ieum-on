// Static imports work in both Pages Functions and Express. Generated from the repository CSV snapshots.
const { places } = require('./data/places.json');
const { services } = require('./data/welfare.json');
const DEMO_CENTER = { lat: 37.5124, lng: 126.9393 };
const TOPIC_SERVICES = {
  auth: ['디지털배움터'],
  phone: ['디지털배움터'],
  booking: ['디지털배움터'],
  kiosk: ['디지털배움터'],
  font: ['디지털배움터'],
  photo: ['디지털배움터'],
  companion: ['노인맞춤돌봄서비스', '안부살핌 우편서비스 사업'],
  welfare: ['노인맞춤돌봄서비스', '노인일자리 및 사회활동 지원사업', '노인장기요양보험 복지용구 급여'],
  benefits: ['생계급여(맞춤형 급여)', '긴급복지 생계지원', '기초연금'],
  pension: ['기초연금'],
  jobs: ['노인일자리 및 사회활동 지원사업'],
  dementia: ['치매검사비 지원'],
  childcare: ['지역아동센터 지원'],
};
const kinds = new Map(
  Object.entries({
    meals: 'meal',
    meal: 'meal',
    senior: 'senior',
    childcare: 'child',
    child: 'child',
    dementia: 'dementia',
    centers: 'welfare_facility',
    welfare_facility: 'welfare_facility',
    companion: 'welfare_facility',
  }),
);
const venueTopics = ['auth', 'welfare', 'phone', 'companion', 'booking'];
const norm = (s) =>
  String(s ?? '')
    .normalize('NFKC')
    .replace(/\s+/g, '')
    .toLowerCase();
const addressKey = (s) => norm(s).split('(')[0].replaceAll(',', '');
const contactNames = new Map(
  places.filter((p) => p.kind === 'meal' && p.phone).map((p) => [norm(p.name), p]),
);
const uniquePlaces = [...new Map(places.map((p) => [p.id, p])).values()];
const facilities = uniquePlaces.map((p) => {
  const contact = contactNames.get(norm(p.name));
  const sameAddress = contact && addressKey(p.address) === addressKey(contact.address);
  return {
    ...p,
    street: p.address,
    short: p.kind === 'senior' ? '경로당' : '',
    short_name: '',
    supported_topics: p.category === 'venue' ? venueTopics : [],
    note: p.note || '',
    contact_hint:
      !p.phone && sameAddress
        ? { name: contact.name, phone: contact.phone, source: contact.source }
        : null,
  };
});
const byId = new Map(facilities.map((p) => [p.id, p]));
const byName = new Map(services.map((s) => [s.name, s]));
function getFacility(id) {
  return byId.get(id) || null;
}
function canMeet(p) {
  return (
    p?.category === 'venue' && p.kind === 'senior' && Number.isFinite(p.lat) && Number.isFinite(p.lng)
  );
}
function km(a, b) {
  if (!Number.isFinite(b.lat) || !Number.isFinite(b.lng)) return null;
  const rad = (d) => (d * Math.PI) / 180;
  const h =
    Math.sin(rad(b.lat - a.lat) / 2) ** 2 +
    Math.cos(rad(a.lat)) * Math.cos(rad(b.lat)) * Math.sin(rad(b.lng - a.lng) / 2) ** 2;
  return 12742 * Math.asin(Math.sqrt(Math.min(1, h)));
}
function reference({ lat, lng }) {
  if (
    lat == null ||
    lng == null ||
    !String(lat).trim() ||
    !String(lng).trim() ||
    !(Math.abs(+lat) <= 90 && Math.abs(+lng) <= 180)
  )
    return DEMO_CENTER;
  return { lat: +lat, lng: +lng };
}
function findFacilities(params = {}) {
  const { area, category, topic, kind, q } = params;
  const center = reference(params);
  const filterKind = kind || kinds.get(topic);
  return facilities
    .filter(
      (f) =>
        (!area || norm(f.area + ' ' + f.street + ' ' + f.name).includes(norm(area))) &&
        (!category || category === f.category) &&
        (!filterKind || filterKind === f.kind) &&
        (!topic || filterKind || f.supported_topics.includes(topic)) &&
        (!['centers', 'companion'].includes(topic) || f.name.includes('복지관')) &&
        (!q || norm(f.name + ' ' + f.street).includes(norm(q))),
    )
    .map((f) => ({ ...f, distanceKm: km(center, f) }))
    .sort((a, b) => (a.distanceKm ?? Infinity) - (b.distanceKm ?? Infinity))
    .map((f) => ({ ...f, distanceKm: f.distanceKm == null ? null : Number(f.distanceKm.toFixed(2)) }));
}
const programNames = [...byName.keys()].sort((a, b) => b.length - a.length);
function programIn(text) {
  const x = norm(text);
  return programNames.find((name) => x.includes(norm(name))) || '';
}
function findWelfareServices(topic, limit = 3, q = '') {
  const names = Object.hasOwn(TOPIC_SERVICES, topic) ? TOPIC_SERVICES[topic] : [];
  const search = norm(q);
  const rows = search
    ? services.filter((s) => norm(s.name).includes(search)).sort((a, b) => a.name.length - b.name.length)
    : names.map((n) => byName.get(n)).filter(Boolean);
  return rows.slice(0, limit).map((s) => ({
    ...s,
    short: '',
    area: '',
    street: s.summary,
    category: 'official',
    supported_topics: topic ? [topic] : [],
    source: s.url || s.source,
    source_name: s.source,
    lat: null,
    lng: null,
  }));
}
function lookup(params = {}) {
  const center = reference(params);
  const topic = params.topic || null;
  const area = params.area || null;
  const base = { area, ...center };
  const officialServices = findWelfareServices(topic, 3, params.q);
  const nearbyVenues = findFacilities({ ...base, category: 'venue' })
    .filter(canMeet)
    .slice(0, 5);
  const nearbyInstitutions = findFacilities({
    ...base,
    category: 'institution',
    topic: kinds.has(topic) ? topic : 'centers',
  }).slice(0, 5);
  return {
    query: { topic, area, ...center, reference: center === DEMO_CENTER ? '동작구청' : '지정 위치' },
    officialServices,
    nearbyVenues,
    nearbyInstitutions,
    total: officialServices.length + nearbyVenues.length + nearbyInstitutions.length,
  };
}
const defaultVenue = findFacilities({ category: 'venue' }).find(canMeet);
const counts = { facilities: facilities.length, services: services.length };
module.exports = {
  programIn,
  DEMO_CENTER,
  listFacilities: () => facilities,
  findFacilities,
  getFacility,
  findWelfareServices,
  lookup,
  canMeet,
  defaultVenue,
  counts,
  km,
  loaded: facilities.length > 0,
};
