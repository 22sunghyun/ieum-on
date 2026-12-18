// publicDataSource.js - 공공데이터 JSON을 한 곳에서 읽어 넘긴다.
// JSON을 require로 읽어서 Node(테스트)와 Pages Functions 번들러 양쪽에서 같은 방식으로 동작한다.
module.exports = {
  places: require('./data/places.json'),
  welfare: require('./data/welfare.json')
};
