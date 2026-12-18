// 포털에서 내려받은 CSV·JSON 원본 파일을 표 형태(헤더 + 행 객체)로 읽는다.
import { readdir, readFile } from 'node:fs/promises';
import path from 'node:path';

/** 폴더 안의 원본 파일 1개를 찾는다. 없으면 null, 2개 이상이면 오류. */
export async function findSourceFile(dir) {
  let names;
  try {
    names = await readdir(dir);
  } catch {
    return null;
  }
  const files = names.filter((n) => /\.(csv|json)$/i.test(n));
  if (files.length === 0) return null;
  if (files.length > 1) {
    throw new Error(`${dir} 에 원본 파일이 ${files.length}개 있습니다 (${files.join(', ')}). 1개만 남겨 주세요.`);
  }
  return path.join(dir, files[0]);
}

/** UTF-8이면 그대로, 아니면 EUC-KR(CP949)로 읽는다. */
export function decodeText(buffer) {
  let buf = buffer;
  if (buf[0] === 0xef && buf[1] === 0xbb && buf[2] === 0xbf) buf = buf.subarray(3);
  try {
    return { text: new TextDecoder('utf-8', { fatal: true }).decode(buf), encoding: 'utf-8' };
  } catch {
    return { text: new TextDecoder('euc-kr').decode(buf), encoding: 'euc-kr' };
  }
}

/** 따옴표·줄바꿈을 지키는 CSV 파서. 행마다 문자열 배열을 돌려준다. */
export function parseCsv(text) {
  const rows = [];
  let row = [];
  let field = '';
  let inQuotes = false;
  for (let i = 0; i < text.length; i += 1) {
    const ch = text[i];
    if (inQuotes) {
      if (ch === '"') {
        if (text[i + 1] === '"') {
          field += '"';
          i += 1;
        } else {
          inQuotes = false;
        }
      } else {
        field += ch;
      }
    } else if (ch === '"') {
      inQuotes = true;
    } else if (ch === ',') {
      row.push(field);
      field = '';
    } else if (ch === '\n' || ch === '\r') {
      if (ch === '\r' && text[i + 1] === '\n') i += 1;
      row.push(field);
      rows.push(row);
      row = [];
      field = '';
    } else {
      field += ch;
    }
  }
  if (field !== '' || row.length > 0) {
    row.push(field);
    rows.push(row);
  }
  return rows;
}

/**
 * 원본 파일을 읽는다.
 * - CSV: 첫 행이 헤더. 열 개수가 헤더와 다른 행은 `malformed`로 세고 버린다(밀려 읽는 것을 막기 위해).
 * - JSON: 포털 형식 {fields, records} 또는 배열.
 */
export async function readTable(file) {
  const buffer = await readFile(file);
  const { text, encoding } = decodeText(buffer);
  const format = /\.json$/i.test(file) ? 'json' : 'csv';

  if (format === 'json') {
    const parsed = JSON.parse(text);
    const records = Array.isArray(parsed) ? parsed : parsed.records ?? parsed.data ?? parsed.items;
    if (!Array.isArray(records)) {
      throw new Error(`${file}: JSON에서 레코드 배열을 찾지 못했습니다 (최상위 키: ${Object.keys(parsed).join(', ')})`);
    }
    const headerSet = new Set();
    for (const rec of records) for (const key of Object.keys(rec)) headerSet.add(key);
    return { headers: [...headerSet], rows: records, malformed: 0, encoding, format, bytes: buffer.length };
  }

  const matrix = parseCsv(text).filter((r) => !(r.length === 1 && r[0].trim() === ''));
  if (matrix.length === 0) throw new Error(`${file}: 비어 있는 파일입니다.`);
  const headers = matrix[0].map((h) => h.trim());
  const rows = [];
  let malformed = 0;
  for (const cells of matrix.slice(1)) {
    if (cells.length !== headers.length) {
      malformed += 1;
      continue;
    }
    const obj = {};
    headers.forEach((h, idx) => {
      obj[h] = cells[idx];
    });
    rows.push(obj);
  }
  return { headers, rows, malformed, encoding, format, bytes: buffer.length };
}
