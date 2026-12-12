# vdesign

一套源自 OneClip 的圆润极简设计 Skill，配有可选的 Claude Code 和 Codex 中文工作流配置。

**同一套设计语言，四种平台体验。** 共用中性色、内容层级、形状与状态规则；窗口布局、触控范围、键盘操作和返回行为由平台决定。

## 使用 Skill

从仓库根目录复制整个 [skills/vdesign](skills/vdesign) 目录，保留其中的 `references/` 和 `agents/`。无需安装脚本，也不要求先启用下方的工作流配置。

| 客户端 | 用户级安装位置 |
| --- | --- |
| Codex | `~/.agents/skills/vdesign/` |
| Claude Code | `~/.claude/skills/vdesign/` |

在 macOS 或 Linux 上，两端可以共用同一份文件。以下命令遇到已有安装或符号链接时会跳过对应路径，不覆盖现有版本。

```bash
mkdir -p ~/.agents/skills ~/.claude/skills
if [ ! -e ~/.agents/skills/vdesign ] && [ ! -L ~/.agents/skills/vdesign ]; then
  cp -R skills/vdesign ~/.agents/skills/
fi
if [ -f ~/.agents/skills/vdesign/SKILL.md ] && [ ! -e ~/.claude/skills/vdesign ] && [ ! -L ~/.claude/skills/vdesign ]; then
  ln -s ~/.agents/skills/vdesign ~/.claude/skills/vdesign
fi
```

打开新会话试用：

- Codex：`用 $vdesign 审查设置页，指出影响操作的问题，先不要改代码。`
- Claude Code：`/vdesign 把这个工具的界面适配到手机，保留现有业务逻辑。`

## 设计参考

[共用规范](skills/vdesign/references/foundation.md) · [macOS](skills/vdesign/references/macos.md) · [iOS / iPadOS](skills/vdesign/references/ios.md) · [Android](skills/vdesign/references/android.md) · [Web](skills/vdesign/references/web.md)

## 可选：中文工作流配置

| 目录 | 内容 |
| --- | --- |
| [claude-config](claude-config) | `CLAUDE.md` 与 Graphify 会话启动检查脚本 |
| [codex-config](codex-config) | `AGENTS.md`、同一份检查脚本与 `hooks.graphify.json` 配置片段 |

两套配置包含中文回复偏好、Git 约定、Graphify 使用规则、设计与动画流程。它们是独立的配置示例，不会随 Skill 自动启用。引用的其他工具和技能需要另行安装。

建议先阅读并按需合并到自己的用户级配置，不要直接替换已有文件。若使用 Graphify 检查，把对应的 `hooks/graphify-check.sh` 放到客户端的用户级 `hooks/` 目录，并在会话启动事件中注册。Codex 的配置片段只包含这一项；Claude Code 的脚本路径是 `~/.claude/hooks/graphify-check.sh`。脚本仅报告图谱状态，不负责安装 Graphify 或建图。
