#!/usr/bin/env bash
# SessionStart：告诉 agent 当前项目有没有 graphify 图谱（规则在用户级 CLAUDE.md / AGENTS.md 的 graphify 一节）。
# Claude Code 和 Codex 共用这一份，~/.claude/hooks/ 和 ~/.codex/hooks/ 里的内容保持相同。
# stdout 会作为上下文注入会话；$HOME 不触发，非仓库的父目录只看下一层子项目。
# Claude Code 给 CLAUDE_PROJECT_DIR；Codex 以会话目录为工作目录运行 hook，所以退到 $PWD。
dir="${CLAUDE_PROJECT_DIR:-$PWD}"
[ "$dir" = "$HOME" ] && exit 0

if [ -f "$dir/graphify-out/graph.json" ]; then
  echo "graphify: 本项目已有图谱 graphify-out/graph.json。代码问题先用 graphify query / GRAPH_REPORT.md，改完代码跑 graphify update ."
  exit 0
fi
if git -C "$dir" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "graphify: 本项目还没有图谱。需要读懂或修改代码时，先用 graphify skill 建图（规则见用户级 CLAUDE.md / AGENTS.md）。"
  exit 0
fi

# 既不是仓库也没有图：当作装着多个项目的父目录。没有 .git 也没有图的子目录不算项目，不报。
have="" missing=""
for d in "$dir"/*/; do
  d="${d%/}"
  if [ -f "$d/graphify-out/graph.json" ]; then
    have="$have ${d##*/}"
  elif [ -e "$d/.git" ]; then
    missing="$missing ${d##*/}"
  fi
done
[ -n "$have" ] && echo "graphify: 子项目已有图谱：${have# }。处理其中的代码问题时，进该子项目目录用 graphify query / GRAPH_REPORT.md，改完代码跑 graphify update ."
[ -n "$missing" ] && echo "graphify: 子项目还没有图谱：${missing# }。需要读懂或修改其中的代码时，先进该子项目目录用 graphify skill 建图。"
exit 0
