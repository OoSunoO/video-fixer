# vhs 录制脚本 —— 生成 README 顶部的演示 GIF
#
# 前置：
#   brew install vhs ffmpeg        # 约 26 MB
#   ./scripts/make-demo.sh /tmp/vfdemo
#
# 用法：
#   cd <仓库目录>
#   ./scripts/record-demo.sh        # 一步生成 demo.gif
#
# 录的是 /tmp/vfdemo 里 ffmpeg 合成的假视频，不含任何真实文件。

Output demo.gif

Set FontSize 14
Set FontFamily "Menlo, Monaco, monospace"
Set Width 1000
Set Height 620
Set Padding 16
Set MarginFill "#1e1e2e"
Set Theme "Catppuccin Mocha"
Set TypingSpeed 60ms
Set Shell "bash"

# vf 的配置外部注入，跳过「选目录」直接看扫描
Hide
Type "export VF_CONF=/tmp/vfdemo/cfg VF_CACHE=/tmp/vfdemo/cache"
Enter
Type "clear"
Enter
Show

# 启动：进入主菜单，已经选好目录
# 用 --lang en 强制英文界面（README 主版本是英文）
Type "vf --lang en"
Enter
Sleep 2s

# 注意：vhs 跑的是真 TTY，vf 会走 fzf 分支。
# 在那里数字键是「搜索词」不是「菜单项编号」，必须用方向键。
# vhs 的 Down 有时送不到 fzf，用 Ctrl+N 更可靠。

# 第 2 项「重新扫描」
Ctrl+N
Sleep 400ms
Enter
Sleep 4.5s

# 第 3 项「看结果明细」
Ctrl+N
Sleep 300ms
Ctrl+N
Sleep 300ms
Enter
Sleep 1s
Enter
Sleep 3.5s

# 退出明细
Escape
Sleep 800ms


# 第 6 项「设置」，看一眼智能模式
Ctrl+N
Sleep 250ms
Ctrl+N
Sleep 250ms
Ctrl+N
Sleep 250ms
Ctrl+N
Sleep 250ms
Ctrl+N
Sleep 250ms
Enter
Sleep 1.5s
Escape
Sleep 700ms
Escape
Sleep 700ms

# 收尾：第 8 项「退出」
Ctrl+N
Sleep 300ms
Ctrl+N
Sleep 300ms
Ctrl+N
Sleep 300ms
Ctrl+N
Sleep 300ms
Ctrl+N
Sleep 300ms
Ctrl+N
Sleep 300ms
Ctrl+N
Sleep 300ms
Enter
Sleep 1s
