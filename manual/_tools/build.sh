#!/bin/bash
# 매뉴얼 전체 재생성: 캡처 → WebP → HTML → PDF → 검증   usage: bash build.sh <repoDir> <rawDir>
# 환경: MM_PW(playwright 경로) · NODE(node 실행 파일, 기본 node) · PY(python, 기본 python)
set -e; cd "$(dirname "$0")"; REPO="$(cd "$1" && (pwd -W 2>/dev/null || pwd))"; RAW="$2"; M="$REPO/manual"; NODE="${NODE:-node}"; PY="${PY:-python}"; rm -rf "$RAW"; mkdir -p "$RAW" "$M/images"
"$NODE" capture_bff.js "$REPO" "$RAW" > "$RAW/_log.json"
"$NODE" mm_save_capture.js "$REPO" "$RAW/sv" > "$RAW/_log_sv.json"   # MM-MANUAL v1.1 공통 절 그림(72 원본)
"$PY" -X utf8 mm_cover_capture.py "$REPO" "$RAW/cv" > "$RAW/_log_cv.json"   # MM-MANUAL v1.3 갑지 절 그림(72 원본) — 선택칸이 숨은 탭이면 --tab "<JS>"
"$PY" -X utf8 - "$RAW" "$M" <<'PY'
import sys,glob,os,shutil
from PIL import Image
raw,M=sys.argv[1],sys.argv[2]
for f in glob.glob(M+'/images/s*.webp'): os.remove(f)
for f in sorted(glob.glob(raw+'/s*.png')): Image.open(f).convert('RGB').save(M+'/images/'+os.path.basename(f)[:-4]+'.webp',quality=82,method=6)
shutil.copy(raw+'/_marks.json',M+'/images/_marks.json'); shutil.copy(raw+'/_example.json',M+'/_tools/_example.json')
PY
"$PY" -X utf8 mm_save_section.py merge "$RAW/sv" "$M"   # 공통 절 그림 webp · _marks.json 합치기(위에서 _marks.json 을 통째로 덮으므로 그 뒤에)
"$PY" -X utf8 mm_cover_section.py merge "$RAW/cv" "$M"   # 갑지 절 그림 합치기
MANUAL_DIR="$M" "$PY" -X utf8 gen_manual_bff.py
"$NODE" pdf_bff.js "$M" BFF_사용자매뉴얼_Ver-6.1.pdf "장애인 편의시설 설치기준 검토 사용자 매뉴얼 Ver-6.1"
"$NODE" verify_bff_judge.js "$REPO"
"$PY" -X utf8 verify_manual.py "$REPO"
