#!/bin/sh
# 루트에 흩어진 파일을 언어별 폴더로 정리한다. 한 번 돌리고 지우면 됨.
# 사용법: sh organize.sh   (프로젝트 루트에 두고 실행)
set -e
cd "$(dirname "$0")"

mkdir -p cpp python c java js bin data

mv -- *.cpp cpp/ 2>/dev/null || true
mv -- *.py  python/ 2>/dev/null || true
mv -- *.PY  python/ 2>/dev/null || true
mv -- *.c   c/ 2>/dev/null || true
mv -- *.java java/ 2>/dev/null || true
mv -- *.class java/ 2>/dev/null || true
mv -- *.js  js/ 2>/dev/null || true
mv -- *.exe bin/ 2>/dev/null || true
mv -- *.csv data/ 2>/dev/null || true

# 확장자 없는 파일 = 전부 컴파일 결과물(Mach-O) 또는 빈 파일
for f in *; do
	[ -f "$f" ] || continue
	case "$f" in
		*.*|organize.sh) continue ;;
	esac
	mv -- "$f" bin/
done

# 빌드 결과물 추적 해제 (파일은 bin/ 에 남음. 지우려면 rm -rf bin)
git rm -r --cached --quiet bin >/dev/null 2>&1 || true
grep -qx 'bin/' .gitignore 2>/dev/null || printf 'bin/\n*.class\n' >> .gitignore

echo "done:"
for d in cpp python c java js bin data; do
	printf '  %-8s %s\n' "$d" "$(ls "$d" | wc -l | tr -d ' ')"
done
