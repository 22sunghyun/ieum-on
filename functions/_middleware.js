// 임시 파일: 2026-12-25 이후 지워도 된다.
// 공개 범위는 wrangler.toml의 public 폴더 설정이 정한다. 이 파일은 그 전에 공개됐던
// PRD.md 사본이 Cloudflare 캐시(최대 7일)에서 다시 보이지 않게 막는다.
export async function onRequest({ request, next }) {
  let path = new URL(request.url).pathname;
  try {
    for (let i = 0; i < 5 && path.includes("%"); i++) path = decodeURIComponent(path);
  } catch {
    return new Response("Bad request", { status: 400 });
  }
  if (/\.md\/*$/i.test(path)) return new Response("Not found", { status: 404 });
  return next();
}
