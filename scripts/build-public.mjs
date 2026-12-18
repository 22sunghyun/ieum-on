// 공개 사이트용 폴더(dist/)를 만든다.
// 레포 루트에서 "노출하면 안 되는 것"만 빼고 나머지를 복사한다. AGENTS.md "공개 범위" 참고.
// 실행: node scripts/build-public.mjs
// 제외 목록 밖에 민감한 파일이 생기면 여기에 추가한다. 빌드 끝의 검사가 실패하면 배포하지 않는다.

import { cpSync, existsSync, mkdirSync, readdirSync, readFileSync, rmSync, statSync } from 'node:fs';
import { join, relative, sep, extname, basename } from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = join(fileURLToPath(new URL('.', import.meta.url)), '..');
const OUT = join(ROOT, 'dist');

// 루트에서 제외할 이름 (파일·폴더)
const EXCLUDE_NAMES = new Set([
  'dist', 'scripts', 'functions', 'ieum_final', 'node_modules', '도구', // 도구: 개발 도구(확장 프로그램 등)
  '02_디자인', // 시안·내부 자료. 웹에 쓰는 assets만 아래 ALLOW_PATHS로 따로 넣는다
  'PRD.md', 'AGENTS.md', 'CLAUDE.md', 'README.md', 'wrangler.toml', 'test_api.py',
  '.gitignore', '.DS_Store',
]);

// 이 경로 아래는 제외 목록과 상관없이 복사한다 (웹이 실제로 쓰는 이미지)
const ALLOW_PATHS = ['02_디자인/디자인_시스템/assets'];

// 어떤 위치에 있든 복사하지 않는 확장자 (문서·데이터·비밀 파일)
const DENY_EXT = new Set([
  '.md', '.pdf', '.py', '.csv', '.xlsx', '.xls', '.hwp', '.hwpx', '.docx', '.pptx', '.key',
  '.vsix', '.zip', '.log', '.sql', '.pem', '.map', '.sh', '.mjs', '.cjs', '.venv',
]);

// 숫자_이름 폴더(00_계획서, 03_개발 같은 작업 폴더)와 점으로 시작하는 이름은 기본적으로 제외
const isInternalName = (name) => name.startsWith('.') || /^\d\d_/.test(name);

const toPosix = (p) => p.split(sep).join('/');
const isAllowed = (rel) => ALLOW_PATHS.some((a) => rel === a || rel.startsWith(a + '/'));

function shouldCopy(srcPath) {
  const rel = toPosix(relative(ROOT, srcPath));
  if (isAllowed(rel)) return true;
  const name = basename(srcPath);
  if (EXCLUDE_NAMES.has(name) || isInternalName(name)) return false;
  if (name.startsWith('.env')) return false;
  if (statSync(srcPath).isFile() && DENY_EXT.has(extname(name).toLowerCase())) return false;
  return true;
}

// 허용 경로(ALLOW_PATHS)의 부모 폴더 안쪽은 자동 복사 대상이 아니므로 따로 처리한다
function collectTopLevel() {
  return readdirSync(ROOT, { withFileTypes: true })
    .map((d) => join(ROOT, d.name))
    .filter((p) => shouldCopy(p));
}

function copyTree() {
  rmSync(OUT, { recursive: true, force: true });
  mkdirSync(OUT, { recursive: true });
  for (const src of collectTopLevel()) {
    const dest = join(OUT, relative(ROOT, src));
    cpSync(src, dest, {
      recursive: true,
      filter: (s) => {
        // 부모 폴더(02_디자인)는 제외되었지만 허용 경로 아래 파일은 들어가야 한다
        const rel = toPosix(relative(ROOT, s));
        if (isAllowed(rel)) return true;
        return shouldCopy(s);
      },
    });
  }
  // 제외된 폴더 안의 허용 경로(02_디자인/디자인_시스템/assets)를 같은 위치에 복사
  for (const a of ALLOW_PATHS) {
    const src = join(ROOT, a);
    if (existsSync(src)) cpSync(src, join(OUT, a), { recursive: true });
  }
}

function walk(dir, acc = []) {
  for (const name of readdirSync(dir)) {
    const p = join(dir, name);
    if (statSync(p).isDirectory()) walk(p, acc);
    else acc.push(p);
  }
  return acc;
}

function verify() {
  const problems = [];
  const files = walk(OUT);
  for (const f of files) {
    const rel = toPosix(relative(OUT, f));
    const name = basename(f);
    if (DENY_EXT.has(extname(name).toLowerCase()) && !isAllowed(rel)) problems.push(`금지 확장자: ${rel}`);
    if (name.startsWith('.env')) problems.push(`환경 파일: ${rel}`);
    if (rel.split('/').some((seg) => isInternalName(seg) && !isAllowed(rel))) problems.push(`내부 폴더: ${rel}`);
    if (rel.split('/').some((seg) => EXCLUDE_NAMES.has(seg) && !isAllowed(rel))) problems.push(`제외 항목: ${rel}`);
  }

  // 웹 페이지가 참조하는 로컬 파일이 dist 안에 있는지 확인
  const html = join(OUT, 'index.html');
  if (!existsSync(html)) {
    problems.push('index.html 없음');
  } else {
    const text = readFileSync(html, 'utf8');
    const refs = new Set();
    for (const m of text.matchAll(/(?:src|href)="([^"#?$:]+)"/g)) refs.add(m[1]);
    for (const m of text.matchAll(/url\(["']?([^"')$:]+)["']?\)/g)) refs.add(m[1]);
    for (const r of refs) {
      if (/^(https?:|\/\/|data:|mailto:|tel:|javascript:)/.test(r) || r.startsWith('/')) continue;
      if (!existsSync(join(OUT, r))) problems.push(`index.html이 참조하는 파일 없음: ${r}`);
    }
  }
  return { files, problems };
}

copyTree();
const { files, problems } = verify();
if (problems.length) {
  console.error('빌드 검사 실패. 민감한 파일이 들어갔거나 참조 파일이 빠졌습니다:');
  for (const p of problems) console.error(' -', p);
  process.exit(1);
}
console.log(`dist/ 생성 완료: 파일 ${files.length}개`);
for (const f of files) console.log('  ', toPosix(relative(OUT, f)));
