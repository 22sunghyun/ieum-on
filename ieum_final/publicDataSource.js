// publicDataSource.js - 공공데이터 JSON을 한 곳에서 읽어 넘긴다.
// JSON을 require로 읽어서 Node(테스트)와 Pages Functions 번들러 양쪽에서 같은 방식으로 동작한다.
module.exports = {
  places: require('./data/places.json'),
  welfare: require('./data/welfare.json'),
  // 병·의원: scripts/fetch-hospitals.js가 API에서 받아 저장한다. 아직 안 받았으면 빈 목록이다.
  hospitals: require('./data/hospitals.json')
};
