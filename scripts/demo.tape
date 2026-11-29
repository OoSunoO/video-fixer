# vhs 录制脚本 —— 生成 README 顶部的演示 GIF
#
# 前置：
#   brew install vhs ffmpeg      # 约 26 MB
#   ./scripts/make-demo.sh       # 生成 demo 视频（纯合成）
#
# 用法：
#   vhs demo.tape                # 输出 demo.gif
#
# 注意：录制的是 demo 目录里合成的假视频，不含任何真实文件。

Output demo.gif

Set FontSize 14
Set FontFamily "Menlo, Monaco, monospace"
Set Width 1000
Set Height 640
Set Padding 16
Set MarginFill "#1e1e2e"
Set Theme "Catppuccin Mocha"
Set TypingSpeed 60ms
Set Shell "bash"

# 进入 demo 目录的上级，让 vf 从「选目录」开始
Hide
Type "cd /tmp/vfdemo"
Enter
Type "clear"
Enter
Show

# 启动
Type "./vf"
Enter
Sleep 1.5s

# 选目录（菜单第 1 项，fzf 里回车确认当前项）
Type "1"
Enter
Sleep 800ms
Enter
Sleep 2.5s

# 等扫描完成，停在结果页
Sleep 3s

# 看明细：展示「每个文件坏在哪」
Type "3"
Enter
Sleep 800ms
Enter
Sleep 3s

# 回主菜单，进设置演示「智能模式」
Escape
Sleep 500ms
Type "6"
Enter
Sleep 800ms
Escape
Sleep 500ms

# 开始处理（dry-run 之前会先给确认页，这里停在确认页就结束，不真跑）
Type "4"
Enter
Sleep 3s

# 收尾：退出
Escape
Sleep 400ms
Type "8"
Enter
Sleep 800ms
