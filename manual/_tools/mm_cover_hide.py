# -*- coding: utf-8 -*-
"""MM-MANUAL v1.5 공통 — 매뉴얼 캡처 때 갑지(MM-COVER) 숨김, Python playwright(sync)판 (2026-12-29). mm_cover_hide.js 와 같은 규칙.
   각 매뉴얼 _tools 사본은 직접 고치지 말 것(72 원본 → inject.py --cover).
   숨길 때만 <style id="mm-cover-hide"> 를 넣고 보일 때는 뺀다(숨김 그림이 없으면 문서가 바뀌지 않음).
   사용: import mm_cover_hide as MMC
         MMC.init(page)          — new_page 바로 뒤(지금은 아무것도 하지 않음 — 끼울 자리 유지용)
         MMC.set(page, show)     — 그림마다 좌표 계산 전(show=False 인 그림 = A4 한 장 통째 그림만 갑지 숨김)"""
ID, CSS = 'mm-cover-hide', '.mm-cover{display:none!important}'
SET = ("([id,css,show])=>{const s=document.getElementById(id);"
       "if(show){if(!s)return false;s.remove();}else{if(s)return false;const n=document.createElement('style');n.id=id;n.textContent=css;document.head.appendChild(n);}"
       "window.dispatchEvent(new Event('resize'));return true;}")


def init(page):
    pass   # v1.5: 미리 넣지 않음


def set(page, show=True):
    changed = page.evaluate(SET, [ID, CSS, bool(show)])
    if changed:
        page.wait_for_timeout(300)
    return changed
