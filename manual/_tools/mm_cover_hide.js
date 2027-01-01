/* MM-MANUAL v1.5 공통 — 매뉴얼 캡처 때 갑지(MM-COVER) 숨김 (2026-12-29). 각 매뉴얼 _tools 사본은 직접 고치지 말 것(72 원본 → inject.py --cover).
   규칙: 도구 캡처 그림은 갑지가 보이는 것이 기본이다(사용자 화면 그대로).
         A4 한 장을 통째로 찍는 그림(#a4Page 전체 등)만 그림 정의에 cover:false 를 준다 — 갑지가 앞에 붙어 그림이 길어지고 번호가 밀리므로.
         갑지 자체는 「갑지」 절 그림(mm_cover_capture.py 의 cv1~cv3)에서 따로 설명한다.
   방식: 숨길 때만 <style id="mm-cover-hide">.mm-cover{display:none!important}</style> 를 넣고, 보일 때는 뺀다.
         숨김 그림이 없는 페이지는 문서가 전혀 바뀌지 않는다(빈 스타일을 미리 넣으면 11 · 52 그림이 달라짐 — 2026-12-29 시험).
         도구 파일 · 사본을 고치지 않고, 「갑지 포함」 선택칸이 없는 도구에도 똑같이 듣는다.
   사용: const MMC=require('./mm_cover_hide.js');
         await MMC.init(page)                  — newPage 바로 뒤(지금은 아무것도 하지 않음 — 끼울 자리 유지용)
         await MMC.set(page, S.cover!==false)  — 그림마다 좌표 계산 전(바뀔 때만 resize · 300 ms 기다림) */
const ID = 'mm-cover-hide', CSS = '.mm-cover{display:none!important}';
async function init(page) { /* v1.5: 미리 넣지 않음 */ }
async function set(page, show) {
  const changed = await page.evaluate(([id, css, show]) => {
    const s = document.getElementById(id);
    if (show) { if (!s) return false; s.remove(); }
    else { if (s) return false; const n = document.createElement('style'); n.id = id; n.textContent = css; document.head.appendChild(n); }
    window.dispatchEvent(new Event('resize')); return true;
  }, [ID, CSS, !!show]);
  if (changed) await page.waitForTimeout(300);
  return changed;
}
module.exports = { init, set, ID, CSS, version: 'v1.5' };
