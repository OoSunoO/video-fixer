#!/usr/bin/env bash
# 生成一套覆盖所有状态的测试视频。纯 ffmpeg 合成，不含任何真实内容。
#
# 用法：./scripts/make-demo.sh [输出目录]   默认 ./demo
# 生成：
#   正常视频.mp4      —— 有索引，能正常播放
#   碎片化视频.mp4    —— 缺索引，播放器拖不动进度条（可重封装修复）
#   真身是mkv.mp4     —— 内容真是 matroska，名字却叫 mp4（改后缀即可）
#   文件头损坏.mp4    —— 只剩 500 字节，救不回来
set -euo pipefail

OUT="${1:-./demo}"
FF="${FFMPEG:-ffmpeg}"

command -v "$FF" >/dev/null 2>&1 || { echo "需要 ffmpeg：brew install ffmpeg" >&2; exit 1; }
mkdir -p "$OUT"

echo "生成到 $OUT ..."

# 3 秒彩条 + 静音轨，够小（40KB）又完整
"$FF" -loglevel error \
  -f lavfi -i "testsrc=duration=3:size=320x240:rate=15" \
  -f lavfi -i "anullsrc=r=44100:cl=mono" \
  -t 3 -c:v libx264 -preset ultrafast -pix_fmt yuv420p -c:a aac \
  -y "$OUT/正常视频.mp4"

# 碎片化：frag_keyframe + empty_moov 就是「边下边播」那种结构，
# moov 在最前面但没有完整索引，必须重封装才能拖进度
"$FF" -loglevel error -i "$OUT/正常视频.mp4" -c copy \
  -movflags frag_keyframe+empty_moov+default_base_moof \
  -y "$OUT/碎片化视频.mp4"

# 后缀不符：-f matroska 强制封装成 MKV，文件名仍叫 .mp4
"$FF" -loglevel error -i "$OUT/正常视频.mp4" -c copy -f matroska \
  -y "$OUT/真身是mkv.mp4"

# 文件头损坏：只留前面 500 字节，连 EBML/ftyp 都解析不出来
head -c 500 "$OUT/正常视频.mp4" > "$OUT/文件头损坏.mp4"

echo "完成："
ls -l "$OUT" | awk 'NR>1 {printf "  %-24s %8s bytes\n", $9, $5}'
