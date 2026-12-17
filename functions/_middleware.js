// 내부 문서(.md)가 공개 사이트에서 보이지 않게 막는다.
// _redirects는 /PRD%2Emd 처럼 바꿔 쓴 주소를 막지 못해서, 주소를 풀어 본 뒤 검사한다.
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
