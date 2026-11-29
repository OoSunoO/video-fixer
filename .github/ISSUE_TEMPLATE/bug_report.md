---
name: 报告问题
about: 某个文件没处理成功，或者工具行为不对
title: ''
labels: bug
assignees: ''
---

## 环境

- macOS 版本：（`sw_vers -productVersion`）
- ffmpeg 版本：（`ffmpeg -version | head -1`）
- 是否装了 fzf：（`fzf --version`）

## 现象

<!-- 说清楚：你期望发生什么，实际发生了什么 -->

## 复现步骤

1.
2.
3.

## 视频信息

如果和某个具体文件有关，跑一下这个，把输出贴上来：

```bash
ffprobe -v error -show_format -show_streams "你的文件.mp4" | head -40
```

**不要贴文件名或路径**，那个不相关。只看格式。

## 报错信息

<!-- vf 的最后几行输出，或者 logs/ 里对应的日志 -->
