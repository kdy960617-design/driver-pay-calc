#!/bin/sh
# 기사님 수당 계산기 재배포: main 과 gh-pages 둘 다 push (Pages 소스 = gh-pages)
set -e
OWNER=kdy960617-design
REPO=driver-pay-calc
cd "$(dirname "$0")"

git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$OWNER/$REPO.git"

git add -A
git -c user.name="김도연" -c user.email="kdy960617@gmail.com" commit -m "${1:-앱 업데이트}" || echo "변경 없음"
git push origin main
git push origin main:gh-pages

echo "=== 주소 확인 (최대 3분) ==="
for i in $(seq 1 12); do
  code=$(curl -s -o /dev/null -w '%{http_code}' "https://$OWNER.github.io/$REPO/")
  echo "try $i: / = $code"
  [ "$code" = "200" ] && break
  sleep 15
done

echo "=== Pages 상태 ==="
gh api "repos/$OWNER/$REPO/pages" --jq '{status,html_url,https_enforced,source}' || true
echo "라이브: https://$OWNER.github.io/$REPO/"
