# video-fixer

[![check](https://github.com/OoSunoO/video-fixer/actions/workflows/check.yml/badge.svg)](https://github.com/OoSunoO/video-fixer/actions/workflows/check.yml)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![platform](https://img.shields.io/badge/platform-macOS-lightgrey.svg)](#已知限制)

[English](README.md) | 中文

扫描一堆视频，判断哪些能修、怎么修，然后批量处理。

典型场景：视频双击能打开，播放器却卡住、或者拖不动进度条。

不转码、不改画质、不上传、不联网。

![演示](demo.zh-CN.gif)

## 安装

```bash
brew install ffmpeg fzf python3
git clone https://github.com/OoSunoO/video-fixer.git
cd video-fixer
./vf
```

想在任何目录直接用 `vf`：

```bash
ln -sfn "$(pwd)/vf" ~/bin/vf
```

不用编译，不用 `pip install`。删掉目录就是卸载。

## 用法

```bash
./vf
```

主菜单：

```
  主菜单
       操作                    当前
    1) 选目录                  （未选）
    2) 重新扫描                （未扫描）
    3) 看结果明细
    4) 开始处理                智能
    5) 批量改名                不改名
    6) 设置
    7) 更多
    8) 退出
```

流程：**选目录 → 扫描 → 看明细 → 开始处理**。

按键：`↑↓` 选择，`Enter` 确认，`Esc` 返回。也可以直接打字搜索。

### 扫描

扫描后按类别列出：

```
扫描结果：
  正常               1 个   不用动
  无索引/碎片化      1 个   可重封装
  后缀不符           1 个   可改名
  文件头损坏         1 个   基本修不了

无索引/碎片化（1 个）：
  · 碎片化视频.mp4  — 无索引/碎片化
  ...
```

### 处理

| 模式 | 做什么 |
|---|---|
| **智能**（默认） | 后缀不对就改后缀；索引坏了才重封装 |
| 一律重封装 | 每个文件都完整重建一遍 |

开始前会让你确认范围，可以选：

- 按当前设置全处理
- 只处理某一类
- 手动挑几个文件

处理时逐个显示进度，结束后报告成功/失败/跳过各多少，失败的可以重试。

### 批量改名

三种规则：

| 规则 | 说明 |
|---|---|
| 按建议 | 自动识别文件名里要剥离的片段 |
| 正则 | 自己写 `sed` 表达式 |
| 模板 | 用 `{name}`、`{ext}` 占位符 |

操作顺序：预览 → 逐条确认 → 执行。

- 有冲突会先列出来，不会盲改
- 改完有撤销日志，可以整个回滚
- 只改文件名，不动文件内容
- 想手动微调的话，会让你用编辑器打开计划逐行改

### 设置

`6) 设置` 里可以改：处理哪些类型、处理方式、源文件去向、扫描范围、输出目录、是否强校验编码、界面语言。

## 配置

配置存在工具目录的 `config` 文件里，也可以全部通过菜单改。所有文件（配置、扫描报告、日志、临时文件）都在工具目录内，不写 `~/.config`、`~/.cache`。

想换机器用，把整个目录拷走就行。

## 界面语言

默认跟随系统语言，检测不到时用英文。三种改法：

- **菜单**：`6) 设置` → `8) 界面语言` → 中文 / English / 跟随系统。改完立刻生效，选「跟随系统」会把已存的值清掉
- **单次运行**：`./vf --lang zh`（或 `en`）
- **配置或环境变量**：`config` 里写 `LANG_UI=zh`，或 `LANG_UI=zh ./vf`。环境变量压过配置文件，`--lang` 压过两者。

`config` 是纯机器文件：每次保存都整份重写，注释和未知键会被丢弃，没设置过的项会被写成显式默认值。

## 安全

- 默认保留源文件，要移走或删除得自己显式设置
- 处理失败时不动源文件
- 删除前要手敲 `DELETE` 确认
- 任何一步都能按 `Esc` 退

## 已知限制

- **只支持 macOS**（用了 BSD 的 `stat -f` 和 `script`）
- **只能修索引问题**。数据本身损坏的，重封装也救不回来
- **缺文件头的救不回来**（ffmpeg 读不出时长）
- **不做转码**，要转码请直接用 ffmpeg

## 开发

```bash
./vf-test     # 跑测试
./vf-check    # 语法 + shellcheck + 规则 + i18n 自检 + 测试
./scripts/make-demo.sh /tmp/vfdemo   # 生成演示用的假视频
```

## 许可

MIT，见 [LICENSE](LICENSE)。
