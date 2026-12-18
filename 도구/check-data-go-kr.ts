// 공공데이터포털 인증키 확인: 레포 루트에서 `node 도구/check-data-go-kr.ts`
// 레포 루트 .env의 DATA_GO_KR_SERVICE_KEY로 8개 API를 한 건씩 불러 결과만 보여 준다. 키는 출력하지 않는다.
import { readFileSync, existsSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { dirname, join } from "node:path";
import { callDataGoKr, DATA_GO_KR_APIS, DataGoKrError, type DataGoKrApiId } from "../03_개발/publicdata/dataGoKr.ts";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const envPath = join(root, ".env");
if (existsSync(envPath)) {
  for (const line of readFileSync(envPath, "utf8").split(/\r?\n/)) {
    const m = line.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*)\s*$/);
    if (m && !line.trimStart().startsWith("#") && process.env[m[1]] === undefined) {
      process.env[m[1]] = m[2].replace(/^["']|["']$/g, "");
    }
  }
}

const key = process.env.DATA_GO_KR_SERVICE_KEY;
if (!key) {
  console.error("레포 루트 .env에 DATA_GO_KR_SERVICE_KEY=발급받은키 를 넣어 주세요. (03_개발/publicdata/API_인증키_발급가이드.md)");
  process.exit(1);
}

let fail = 0;
for (const id of Object.keys(DATA_GO_KR_APIS) as DataGoKrApiId[]) {
  const api = DATA_GO_KR_APIS[id];
  try {
    const r = await callDataGoKr(id, { numOfRows: 1, ...api.sample }, { serviceKey: key });
    console.log(`✅ ${api.datasetId} ${api.name} | 전체 ${r.totalCount ?? "?"}건`);
  } catch (e) {
    fail++;
    console.log(`❌ ${api.datasetId} ${e instanceof DataGoKrError ? e.message : `${api.name}: 알 수 없는 오류`}`);
  }
}
console.log(fail ? `\n${fail}개 실패. 활용신청을 안 한 API이거나, 승인 직후라 반영 대기 중일 수 있습니다.` : "\n8개 모두 정상입니다.");
process.exit(fail ? 1 : 0);
