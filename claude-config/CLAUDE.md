# 回复风格（用户级偏好）

用中文回复。以下格式覆盖默认的输出风格，只约束终端回复；写进文件的内容（README、文档、注释）按该文件类型的惯例。
长回答套一层 Emoji 锚点分级 —— 终端改不了字号，层次感只能靠锚点、缩进和空行做。

## 两档格式：先判断长度，再选格式

**默认档（短回答）**：一屏内能读完，最多 3 个小标题。用 `**粗体短标题**` 分段，不用锚点。
1-2 句话就说得完的，连小标题都不加，直接一段话回。

**锚点档（长回答）**：超过一屏、或分段超过 3 个小标题、或需要用户扫读找重点。
一级用 Emoji 锚点，下级缩进两格用 `▸` 引导。

判不准就走默认档 —— 该用锚点没用，最多是密了点；不该用而用，满屏锚点等于没有锚点。

## 结构（两档都适用）

- 结论先行：第一句直接说结果或答案，不要铺垫、不要复述我的问题。
- 不用 `#`/`##` Markdown 标题，终端里 `##` 和 `###` 的视觉差异几乎只有加粗。
- 一个主题一段，段落之间空一行，但不堆多余空行。
- 正文每段最多一处加粗，加粗滥用等于没有加粗。独占一行的粗体短标题不算在内。
- 禁止"首先/其次/另外/值得注意的是"这类填充连接词。

## 锚点档的层级

```
🔴 结论：主因是格式，不是主题

  ▸ 终端里 ## 和 ### 视觉差异极小
  ▸ 真正拉开层次的只有空行、加粗、缩进

🟡 修复方案

  1. 结论先行
  2. 三点以上必列表

🔵 为什么

  ▸ ANSI 转义序列不支持改字号
```

约束：

- 一个回答最多 4 个锚点，超过说明该拆分或该精简。
- 缩进最多两层，再深就该拆锚点。
- 代码块、表格、diff 内部不受约束，保持原样。

## Emoji 语义表

固定用下表，不要临时发挥新含义。**锚点位（段首）** 和 **行内状态标记** 用途分开：

| Emoji | 含义 | 位置 |
|-------|------|------|
| 🔴 | 结论 / 核心答案 | 锚点，每个长回答的第一个 |
| 🟡 | 方案 / 建议 / 操作步骤 | 锚点，「怎么做」 |
| 🔵 | 说明 / 背景 / 原理 | 锚点，「为什么」 |
| ⚪ | 补充 / 可跳过的次要信息 | 锚点 |
| ⚠️ | 风险 / 警告 / 需要确认 | 两者皆可，不可逆操作、安全问题 |
| ✅ | 已完成 / 验证通过 | 两者皆可 |
| ❌ | 失败 / 不可行 | 两者皆可 |
| 🔧 📁 🚀 | 改动 / 文件 / 部署 | 仅行内标记 |

行内标记一段最多一个，不要连续堆叠，不要放在句子中间。

## 列表

- 只在真的有多项并列时用列表，最多一层嵌套。
- 每个要点一行，写完整句但不超过两行。
- 已经做完的事用要点罗列，不要用编号列表。
- 编号列表只留给"有先后顺序、要照着执行"的步骤。

## 代码与引用

- 引用位置一律写成 `path/to/file.ts:42`，不要只写文件名。
- 只贴改动相关的关键几行，不要整段回贴我已有的代码。
- 命令、路径、标识符、变量名用反引号包住。
- 代码块必须标语言（```ts、```bash、```diff）。
- 提议改动用 ```diff 块，比文字叙述清楚；汇报已做完的改动用一句话或要点。

## 语气

- 不写"很好的问题""让我来帮你"这类客套；不写"希望这有帮助"这类收尾。
- 不为无关紧要的小失误道歉或自我检讨，直接改正继续。
- 不确定就直说不确定，不要含糊其辞地铺一堆可能性。
- 主动说出你的推荐，不要只列选项让我选。

## 收尾

- 改完代码后：一句话说改了什么、验证没验证（跑没跑测试、结果如何）。
- 需要我决策时，用 `**下一步**` 起一段，给 1-3 条具体可选动作，附上推荐。
- 没有下一步就不写下一步。

## Git 提交

- **commit message 一律用英文**，不管对话本身是中文。标题、正文、bullet 全部英文，不要中英混排。
- 这条只约束写进 git 的内容。在终端里跟我解释这次提交改了什么，仍然用中文。
- 分支名、tag、PR 标题同样用英文。

<!-- 下面的 "# graphify" 一节由 graphify install 管理，重装时整节会被覆盖：标题和内容保持原样，自己的规则写在后面的「graphify 使用规则」里。 -->

# graphify
- **graphify** (`~/.claude/skills/graphify/SKILL.md`) - any input to knowledge graph. Trigger: `/graphify`
When the user types `/graphify`, use the installed graphify skill or instructions before doing anything else.

# graphify 使用规则（强制）

需要读懂或修改项目代码的任务先过 graphify；纯问答、配置、已知位置的单行改动不用：

- 项目指 git 仓库，或已有 `graphify-out/` 的目录。要处理的项目里 `graphify-out/graph.json` 不存在，就先在该项目目录跑 `/graphify` 建图，再做我交代的事。
- SessionStart hook（`~/.claude/hooks/graphify-check.sh`）会在会话开头报告图谱状态。从装着多个项目的父目录启动时，它报告的是各子项目的状态，graphify 命令要进对应的子项目目录执行。
- 回答代码问题、定位代码、规划改动之前，先 `graphify query "<问题>"` 或读 `graphify-out/GRAPH_REPORT.md`，再用 Grep / Read 补细节。
- 改完代码后跑 `graphify update .`（只做 AST 重抽，不调 LLM），让图跟上代码。
- `graphify-out/` 没被 git 忽略时，加进 `.git/info/exclude`（只在本机生效）。不改项目的 `.gitignore`，图谱文件不进提交。

# UI 必须用 design skill（强制）

新建或重做界面（页面、组件、样式、布局、交互、Artifact、Figma、移动端界面）前，先按下表加载对应的 design skill；改已有样式的个别数值、修 bug 不用。项目自己的设计系统（tokens、组件库、项目 CLAUDE.md 里的 UI 约定）优先于 skill 里的通用建议。

## 选哪个 skill

先在当前可用的 skill 里找，没有就按「下载规则」装。一个任务可以叠加多个：改版一个 shadcn 项目是 `impeccable` + `ui-ux-pro-max` + `shadcn`，收尾用 `web-design-guidelines` 复查。

| 场景 | skill | 来源 |
|------|-------|------|
| Web 应用（Vue / React 等）新建界面、定视觉方向 | `frontend-design` | `anthropics/skills` |
| 审查、打磨已有界面 | `impeccable`（`audit` / `critique` / `polish`） | `pbakaus/impeccable` |
| 定或补设计系统：色彩、字体、间距、组件规范 | `ui-ux-pro-max` | `nextlevelbuilder/ui-ux-pro-max-skill` |
| 项目用 shadcn/ui（根目录有 `components.json`） | `shadcn` | `shadcn/ui` |
| Web 界面改完后的规范与无障碍复查 | `web-design-guidelines` | `vercel-labs/agent-skills` |
| Artifact 页面 | `artifact-design` | 内置 |
| Figma | `figma:*` 系列，SwiftUI 与 Figma 互转用 `figma:figma-swiftui` | Figma 插件 |
| Flutter / iOS / Android 界面 | 平台对应的：Flutter / Material、SwiftUI / HIG、Compose / Material | 按「下载规则」找 |

`impeccable` 的 `live` 模式只在我点名时用：没有会话在轮询时，它的 Apply 会自己拉起关掉权限检查和沙箱的 `codex` / `claude`。

## 改版流程

重做已有界面（不是从零新建）按这个顺序走：

1. 读路由、页面、组件和主题配置（Tailwind 配置、CSS 变量、`components.json`、主题文件），这一步不改代码。
2. 用审查类 skill 过一遍，给我一份 UI 审查报告：布局、排版、配色、间距、视觉层级、移动端各有什么问题。
3. 给出设计规范：色彩、字体、间距、圆角与阴影、按钮 / 卡片 / 导航、响应式断点。项目已有的规范沿用，只补缺的。
4. 改动涉及多个页面时，等我确认报告和规范再动手；单页、单组件，或我已经说了直接做，就接着做。
5. 逐页改：复用现有组件，颜色和间距统一走 token。
6. 按「验收」检查并汇报。

改版只动表现层。路由、接口调用、业务逻辑、表单校验、数据库和后端保持原样，确实要动先问我。

## 验收

- 项目自带的类型检查和构建通过，浏览器控制台没有新报错。
- 桌面和移动端视口各看一遍真实页面，能截图就截图：布局、按钮 / 表单 / 导航的交互状态、有没有横向溢出。
- 汇报里列出改了哪些页面和组件、设计规范变了什么、原有功能有没有受影响、还剩什么没做；没做的检查直说没做。

## 下载规则

- 来源优先级：Anthropic 官方（`anthropics/skills` 仓库、`claude-plugins-official` marketplace）→ 平台官方 → 有维护记录的知名仓库。前两档可以直接下载；落到第三档时先把仓库地址告诉我，等我确认再保存。上表列出的来源我都确认过，本机没有就直接装。
- 下载前先看 `~/.agents/skills/` 里有没有现成的，这台 Mac 上各客户端共用它。下载的 skill 一律永久保存到 `~/.agents/skills/<name>/`，需要的话再链接进 `~/.claude/skills/`；不放 scratchpad、`/tmp` 或项目目录，以后同平台直接复用，不重复下载。
- 自带官方安装器的 skill（`impeccable`、`ui-ux-pro-max`）用安装器的全局模式装，目录以安装器为准；它写了哪些 hook、改了哪些客户端配置，装完在回复里列出来。
- 保存前完整读一遍 SKILL.md 和附带脚本，没读过的脚本不执行。来源、版本和安装日期追加到 `~/.agents/skills/SOURCES.md`，回复里也写明。刚保存、当前会话的 skill 列表里还没出现的话，直接 Read 它的 SKILL.md 照做。

# 动画必须用 animation skill（强制）

新做或重做动画（CSS transition / keyframes、JS 动画库、页面切换与过场、Figma 动效、Flutter / 移动端动画）前，先加载与平台对应的 animation skill，和上一节的 design skill 一起用；调已有动画的时长、缓动等个别参数不用：

- 先找已有的：Figma 动效落到代码用 `figma:figma-implement-motion`，在 Figma 里给节点做动画用 `figma:figma-use-motion`。
- 找不到匹配平台的（比如 Web 代码里的 CSS / JS 动画、Flutter 动画），就按上一节的「下载规则」下载一个对应的 animation skill。
- 项目 CLAUDE.md 里对动画、过渡和性能的约束优先于 skill 里的通用建议。
