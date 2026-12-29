#!/usr/bin/env bash
# Звіряє README з живою вітриною DIST: кількість проєктів і повноту сторінок /p/<slug>/.
set -euo pipefail

readonly readme="${1:-README.md}"
readonly hub="https://ajjs1ajjs.github.io/dist"

fetch() {
  curl --proto '=https' --tlsv1.2 --fail --location --silent --show-error \
    --retry 2 --connect-timeout 10 --max-time 30 "$1"
}

hub_html="$(fetch "$hub/")"
sitemap="$(fetch "$hub/sitemap.xml")"
status=0

expected="$(grep -oE '<article[[:space:]]+class="card([[:space:]]|")' <<<"$hub_html" | wc -l | tr -d '[:space:]' || true)"
if [[ ! "$expected" =~ ^[1-9][0-9]*$ ]]; then
  echo "На вітрині не знайдено карток проєктів" >&2
  exit 1
fi

title_count="$(grep -oE '<title>[^<]*' <<<"$hub_html" | grep -oE '[0-9]+ проєкт' | grep -oE '[0-9]+' || true)"
if [[ ! "$title_count" =~ ^[0-9]+$ ]]; then
  echo "Не вдалося прочитати кількість проєктів із <title> вітрини" >&2
  exit 1
fi
if [[ "$title_count" != "$expected" ]]; then
  echo "Заголовок вітрини вказує $title_count проєктів, знайдено $expected карток" >&2
  status=1
fi

counts="$(grep -oE '[0-9]+[ _](проєкт|[Pp]roject)' "$readme" | grep -oE '^[0-9]+' || true)"
if [[ -z "$counts" ]]; then
  echo "У $readme не знайдено кількості проєктів" >&2
  status=1
fi
while read -r count; do
  if [[ -n "$count" && "$count" != "$expected" ]]; then
    echo "$readme: вказано $count проєктів, на вітрині $expected" >&2
    status=1
  fi
done <<<"$counts"

slugs="$(grep -oE '/p/[a-z0-9-]+/' <<<"$sitemap" | sort -u || true)"
if [[ -z "$slugs" ]]; then
  echo "У sitemap.xml вітрини немає сторінок продуктів" >&2
  exit 1
fi
while read -r slug; do
  if ! grep -qF "$hub$slug" "$readme"; then
    echo "$readme: немає посилання на $hub$slug" >&2
    status=1
  fi
done <<<"$slugs"

if [[ "$status" -eq 0 ]]; then
  echo "README відповідає вітрині: $expected проєктів, $(wc -l <<<"$slugs" | tr -d ' ') сторінок"
fi
exit "$status"
