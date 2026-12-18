#!/usr/bin/env bash
# 下载 NYC TLC Trip Record Data（按月分文件的 parquet 数据集）
# 用法: ./download.sh [类型] [年份] [起始月] [结束月]
#   类型: green(默认) | yellow | fhv | fhvhv
#   示例: ./download.sh                      # green 2024 全年
#         ./download.sh yellow 2024 1 3      # yellow 2024 年 1-3 月
set -euo pipefail

TYPE="${1:-green}"
YEAR="${2:-2024}"
START="${3:-1}"
END="${4:-12}"
BASE_URL="https://d37ci6vzurychx.cloudfront.net/trip-data"

case "$TYPE" in
  green | yellow | fhv | fhvhv) ;;
  *) echo "未知类型: $TYPE (可选: green yellow fhv fhvhv)" >&2; exit 1 ;;
esac

DEST="$(cd "$(dirname "$0")" && pwd)/$TYPE"
mkdir -p "$DEST"

for ((m = START; m <= END; m++)); do
  name="$(printf '%s_tripdata_%04d-%02d.parquet' "$TYPE" "$YEAR" "$m")"
  if [[ -s "$DEST/$name" ]]; then
    echo "skip   $name"
    continue
  fi
  echo "fetch  $name"
  curl -fsSL --retry 3 --connect-timeout 15 --max-time 1800 -o "$DEST/$name.part" "$BASE_URL/$name"
  mv "$DEST/$name.part" "$DEST/$name"
done

echo "done -> $DEST"
