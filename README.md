# vdesign

vdesign 根据项目现有功能、用户角色和业务流程，为 macOS、iOS、Android 与 Web 选择布局、交互和视觉风格。可用于新设计、改版、审查和局部打磨。

例如，运营人员找海报时需要认图，客服排查设备时需要逐行对照状态。两页可以共用品牌与组件，分别采用封面网格和设备表格。OneClip 圆润极简保留为可选风格。

## 2.0 · 先看关键屏，再决定怎么做

- **方向未定的新设计与整体改版**：用同一视口、同一组脱敏数据做两份关键屏效果图或可渲染原型。比较构图、视觉焦点与操作路径，不把换色或明暗主题当作两个方案。
- **方向已定**：只细化该方向，给出可落地的字体、语义色、间距、边界和交互状态。允许实施时先做关键屏，再对照定稿复验。
- **只做审查或小修**：聚焦指定问题，不强制双稿。只要方案时不动产品代码。明确要求直接做时按项目的确认规则推进。

可指定界面语言、交付格式和想看的场景。没有渲染条件时会说明限制，不把文字说明当成已验证的效果图。项目已有 Graphify 图谱时可以借助它定位业务流程，单独使用技能无需安装 Graphify。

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

上述命令只适用于首次安装。升级时先备份并比较现有自定义内容，再同步整个技能目录（包括新增的参考文件）。如果安装位置是符号链接，请更新它指向的共享目录。

打开新会话试用

- `用 $vdesign 重新设计节目发布页，用相同数据出两版英文高保真原型，中文解释取舍，等我选定后再改代码。`
- `用 $vdesign 审查设置页，指出影响操作的问题，先不要改代码。`
- `/vdesign 把这个工具的界面适配到手机，沿用 OneClip 风格，保留现有业务逻辑。`

## 设计参考

[视觉方向与出稿](skills/vdesign/references/visual-direction.md) · [共用规范](skills/vdesign/references/foundation.md) · [macOS](skills/vdesign/references/macos.md) · [iOS / iPadOS](skills/vdesign/references/ios.md) · [Android](skills/vdesign/references/android.md) · [Web](skills/vdesign/references/web.md)

## 可选：中文工作流配置

| 目录 | 内容 |
| --- | --- |
| [claude-config](claude-config) | `CLAUDE.md` 与 Graphify 会话启动检查脚本 |
| [codex-config](codex-config) | `AGENTS.md`、同一份检查脚本与 `hooks.graphify.json` 配置片段 |

两套配置包含中文回复偏好、Git 约定、Graphify 使用规则、设计与动画流程。它们是独立的配置示例，不会随 Skill 自动启用。引用的其他工具和技能需要另行安装。

建议先阅读并按需合并到自己的用户级配置，不要直接替换已有文件。若使用 Graphify 检查，把对应的 `hooks/graphify-check.sh` 放到客户端的用户级 `hooks/` 目录，并在会话启动事件中注册。Codex 的配置片段只包含这一项；Claude Code 的脚本路径是 `~/.claude/hooks/graphify-check.sh`。脚本仅报告图谱状态，不负责安装 Graphify 或建图。
