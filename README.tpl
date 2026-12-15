#!yaml-readme -p data/*.yaml --output README.md --group-by kind

{{- $icons := dict "Agent SDK" "📦" "Benchmark" "📊" "Coding Agent" "🧑‍💻" "MCP Server" "📡" "Memory Server" "🗄️" "Research" "🔬" "Resource" "📚"}}
{{- $descs := dict "Agent SDK" "在自有 agent 产品中嵌入的记忆层与框架" "Benchmark" "记忆能力的评测基准、数据集与排行榜" "Coding Agent" "给 Claude Code、Codex、Cursor 等编码 agent 的跨会话记忆" "MCP Server" "以 MCP 协议对外提供记忆服务的工具" "Memory Server" "可自托管的记忆服务与平台" "Research" "论文配套实现与实验性记忆系统" "Resource" "论文列表、教程与同类资源合集"}}
{{- $total := 0}}
{{- $creators := dict}}
{{- range $key, $val := .}}
{{- $total = add $total (len $val)}}
{{- range $item := $val}}
{{- if not (hasKey $creators $item.creator)}}{{$_ := set $creators $item.creator true}}{{end}}
{{- end}}
{{- end}}
<div align="center">

<img src="docs/logo.svg" width="110" alt="awesome-agent-memory logo" />

# 🧠 Awesome Agent Memory

**面向 AI Agent 的开源记忆项目精选：编码助手记忆、记忆 SDK、MCP 服务、自托管平台、评测基准与论文实现，持续更新**

已收录 **{{$total}}** 个项目 · 覆盖 **{{len $creators}}** 个团队 / 作者 · **{{len .}}** 个分类（见[目录](#目录)）

[![Stars](https://img.shields.io/github/stars/LinuxSuRen/awesome-agent-memory?style=flat-square)](https://github.com/LinuxSuRen/awesome-agent-memory/stargazers)
[![Last Commit](https://img.shields.io/github/last-commit/LinuxSuRen/awesome-agent-memory?style=flat-square)](https://github.com/LinuxSuRen/awesome-agent-memory/commits)
[![Entries](https://img.shields.io/badge/entries-{{$total}}-blue?style=flat-square)](#目录)
[![License](https://img.shields.io/badge/license-Apache--2.0-green?style=flat-square)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen?style=flat-square)](CONTRIBUTING.md)
[![Validate](https://github.com/LinuxSuRen/awesome-agent-memory/actions/workflows/validate.yaml/badge.svg)](https://github.com/LinuxSuRen/awesome-agent-memory/actions/workflows/validate.yaml)

</div>

## 目录

{{- range $key, $val := .}}
- {{index $icons $key}} [{{$key}}](#{{lower $key | replace " " "-"}})（{{len $val}}）
{{- end}}

## 如何选型

| 你的场景 | 建议从哪类看起 |
|---|---|
| 想让 Claude Code / Codex / Cursor 记住项目上下文 | 🧑‍💻 [Coding Agent](#coding-agent) |
| 在自己的 agent 产品里加记忆能力 | 📦 [Agent SDK](#agent-sdk) |
| 想给任意 MCP 客户端接一个记忆服务器 | 📡 [MCP Server](#mcp-server) |
| 需要团队自托管、数据自己掌控 | 🗄️ [Memory Server](#memory-server) |
| 想验证或对比记忆方案的效果 | 📊 [Benchmark](#benchmark) |
| 想了解背后的方法与资料 | 🔬 [Research](#research) · 📚 [Resource](#resource) |

{{range $key, $val := .}}
<a id="{{lower $key | replace " " "-"}}"></a>
## {{index $icons $key}} {{$key}}({{len $val}})

> {{index $descs $key}}

| 名称 | 说明 | 语言 | 作者 / 组织 |
|---|---|---|---|
{{- range $item := $val}}
| [{{$item.name}}]({{$item.link}}) | {{$item.desc}} | {{if $item.lang}}{{$item.lang}}{{else}}—{{end}} | {{$item.creator}} |
{{- end}}
{{end}}

{{printStarHistory "LinuxSuRen" "awesome-agent-memory"}}

## 贡献

欢迎推荐新的记忆项目，步骤与字段规范见 [CONTRIBUTING.md](CONTRIBUTING.md)。要点：

1. 在 [data](data) 目录新增一个 YAML 文件（如 `data/my-memory.yaml`），**请勿直接编辑 README.md**
2. `kind` 请使用现有分类，README 由 [generator workflow](.github/workflows/generator.yaml) 自动重新生成
3. **收录门槛**：开源且可访问、与 agent 记忆直接相关、链接真实可用；已归档或长期停更的项目不收（经典基准数据集除外），详见 [CONTRIBUTING.md](CONTRIBUTING.md#收录条件不符合的-pr-将被拒绝)

## 许可

本清单以 [Apache-2.0](LICENSE) 发布；各项目的版权与许可归其作者所有。清单只做索引，不代表对其功能、安全性与合规性的背书。
