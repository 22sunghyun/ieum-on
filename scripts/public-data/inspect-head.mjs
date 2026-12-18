// data/raw/<데이터셋>/ 의 원본 파일 구조만 확인한다. 파일 앞 32KB만 읽고, 헤더와 첫 3행만 보여 준다.
import { open, stat, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { findSourceFile, parseCsv } from './lib/read-table.mjs';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..', '..');
const DATASETS = ['senior-center', 'library', 'community-center'];
const HEAD_BYTES = 32 * 1024;

function decodeHead(buf) {
  let b = buf;
  if (b[0] === 0xef && b[1] === 0xbb && b[2] === 0xbf) b = b.subarray(3);
  // 앞부분만 잘라 읽었으므로 끝의 잘린 글자는 버리고 판정한다.
  for (let cut = 0; cut <= 3; cut += 1) {
    try {
      return { text: new TextDecoder('utf-8', { fatal: true }).decode(b.subarray(0, b.length - cut)), encoding: 'utf-8' };
    } catch {
      // 다음 cut으로 재시도
    }
  }
  return { text: new TextDecoder('euc-kr').decode(b), encoding: 'euc-kr' };
}

const clip = (v) => (v.length > 40 ? `${v.slice(0, 40)}…` : v);

// 콘솔 인코딩 문제를 피하려고 결과를 UTF-8 파일로 직접 쓴다. 경로를 안 주면 화면에 출력한다.
const outPath = process.argv[2];
const lines = [];
const log = (s) => lines.push(s);

for (const name of DATASETS) {
  const dir = path.join(ROOT, 'data', 'raw', name);
  const file = await findSourceFile(dir);
  if (!file) {
    log(`## ${name}: 원본 파일 없음`);
    continue;
  }
  const size = (await stat(file)).size;
  const fh = await open(file, 'r');
  const buf = Buffer.alloc(Math.min(HEAD_BYTES, size));
  await fh.read(buf, 0, buf.length, 0);
  await fh.close();
  const { text, encoding } = decodeHead(buf);
  log(`## ${name}: ${path.basename(file)} (${size} bytes, ${encoding})`);
  if (/\.json$/i.test(file)) {
    log(text.slice(0, 600));
    continue;
  }
  const rows = parseCsv(text).slice(0, 4);
  const [header, ...sample] = rows;
  log(`열 ${header.length}개: ${header.map((h, i) => `${i}:${h.trim()}`).join(' | ')}`);
  sample.forEach((r, i) => log(`행${i + 1}: ${r.map(clip).join(' | ')}`));
}

if (outPath) {
  await writeFile(path.resolve(outPath), `${lines.join('\n')}\n`, 'utf8');
} else {
  console.log(lines.join('\n'));
}
