# 参与开发

## 环境

```bash
brew install ffmpeg fzf python3 shellcheck
```

需要 macOS（工具用了 BSD 的 `stat -f` 和 `script -q`）。

## 提交前必须跑

```bash
./vf-check
```

这是四层硬栅栏：语法 → shellcheck → 自定义规则 → 测试。**任何一层不过都不能提 PR**，CI 也会跑同一套。

另外两道：

```bash
./vf-test                            # 单独跑测试
./scripts/make-demo.sh /tmp/vfdemo   # 生成测试用假视频（纯 ffmpeg 合成）
```

## 代码约定

**保持单文件**。整个工具就是一个 `vf`，不要拆成模块或多个 .sh。代价是文件长，收益是部署和审计都简单——这条不为了「整洁」破例。

**界面文案走 `ui_t`**：

```bash
echo "  主菜单"                    # ✗ 硬编码
echo "  $(ui_t menu_title)"        # ✓ 走词条表
```

**危险动作必须可取消**。凡是耗时或有副作用的操作（扫描、重封装、删除、改名），落地前插一次确认。判断标准：这一步做错了，用户会不会损失时间或数据。

**失败不销毁源文件**。删除只在成功后执行，每个 `mv` / `rm` 判返回值。

**新增功能要带测试断言**。断言要验**副作用**（文件真被删了 / 真的改名了），不能只验输出文字。

## 测试怎么写

三层，各管一段：

| 层 | 手段 | 管什么 |
|---|---|---|
| 逻辑 | `printf '2\n3\n' \| ./vf` | 分支、文案、计数 |
| 界面副作用 | `script -q /dev/null` 喂按键 | fzf 真跑起来了、勾选生效了 |
| 人眼 | 实际终端跑一遍 | 对齐、颜色、看得清不清 |

断言辅助函数在 `vf-test` 顶部（`has` / `hasnt` / `conf` / `run`）。

## 提 PR

- 描述里写清**改了什么、为什么、怎么验的**
- 界面相关的改动附截图或 GIF
- 不要顺手重构无关代码
- 不要引入新的第三方依赖（保持零依赖是设计目标）

## Commit message

```
fix: 「当前设置」行显示内部状态码
feat: 加 demo 生成脚本
docs: README 只留用法
ci: 加 brew 缓存
```

中文可以，类型前缀用英文。

## 发布

维护者操作：

```bash
git tag -a v1.x -m "v1.x"
git push origin v1.x
gh release create v1.x --title "v1.x" --notes "..."
```
