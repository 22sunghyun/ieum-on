// publicData.js - Node용 공공데이터 로더. 실제 로직은 publicDataCore.js에 있다.
// 파일이 없으면 경고를 남기고 빈 데이터로 동작한다.
const fs = require('fs');
const path = require('path');
const { createPublicData } = require('./publicDataCore');

function readJson(name) {
  try {
    return JSON.parse(fs.readFileSync(path.join(__dirname, 'data', name), 'utf8'));
  } catch (_e) {
    console.warn(`[공공데이터] data/${name}이 없어요. node scripts/build-public-data.js 를 먼저 실행하세요.`);
    return null;
  }
}

module.exports = createPublicData(readJson('places.json'), readJson('welfare.json'), readJson('hospitals.json'));
