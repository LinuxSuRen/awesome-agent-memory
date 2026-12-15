# Contribution

欢迎推荐新的 AI Agent 记忆项目！本仓库的 README 由 [generator workflow](.github/workflows/generator.yaml) 基于 `data/` 目录下的 YAML 文件自动生成，请按以下规范提交。

## 收录条目

在 [data](data) 目录新增一个 YAML 文件，文件名用项目名的 kebab-case（如 `my-memory.yaml`）：

```yaml
name: My Memory
link: https://github.com/example/my-memory
kind: Agent SDK
creator: example
desc: 一句话说明这个项目解决什么记忆问题
lang: Go
```

| 字段 | 必填 | 说明 |
|---|---|---|
| `name` | ✅ | 项目名称，用官方写法（如 `mem0`、`Dense-Mem`） |
| `link` | ✅ | 项目官方仓库地址，须为可正常访问的公开仓库；不要填 fork、镜像站或推广落地页 |
| `kind` | ✅ | 分类，必须使用下方现有分类之一 |
| `creator` | ✅ | 作者或团队（GitHub owner 即可） |
| `desc` | ✅ | 一句话中文说明（≤ 40 字），说清"它做什么"，不写营销话术 |
| `lang` | 可选 | 主要实现语言；无法确定时留空 |

如需临时下架某个条目又不想删除文件，可以加一行 `ignore: true`，生成时会跳过它。

## 分类（kind）白名单

`Agent SDK`、`Benchmark`、`Coding Agent`、`MCP Server`、`Memory Server`、`Research`、`Resource`

| 分类 | 含义 |
|---|---|
| `Coding Agent` | 给 Claude Code、Codex、Cursor 等编码 agent 的跨会话记忆 |
| `Agent SDK` | 在自有 agent 产品中嵌入的记忆层与框架 |
| `MCP Server` | 以 MCP 协议对外提供记忆服务的工具 |
| `Memory Server` | 可自托管的记忆服务与平台 |
| `Benchmark` | 记忆能力的评测基准、数据集与排行榜 |
| `Research` | 论文配套实现与实验性记忆系统 |
| `Resource` | 论文列表、教程与同类资源合集 |

不新增分类——分类一旦膨胀，目录就失去导航价值。确实不好归类的，请先开 issue 讨论。

**一个项目只占一条**：存在多种形态（SDK + MCP + 服务端）时，按项目的主要定位归类，不重复收录。

## 收录条件（不符合的 PR 将被拒绝）

格式合规只是下限，条目本身还须满足：

1. **开源且链接可访问**：`link` 指向公开代码仓库，提交前自行打开确认不是死链；合并后例行检查发现的死链会被移除。
2. **与 agent 记忆直接相关**：核心能力是让 AI 记住并检索跨会话信息。通用 RAG 框架、向量数据库、单纯的知识库管理工具不在收录范围。
3. **仓库未归档、近 12 个月有更新**：已归档或长期停更的项目不收；经典评测基准与数据集（如 LoCoMo、LongMemEval 类）不受更新频率限制。
4. **不收录搬运与仿冒**：直接 fork 后改名的项目、借用他人项目名混淆视听的站点不收；确实由原作者维护的迁移请给出说明。
5. **描述客观**：`desc` 只写能力，不写"最强""第一"等无法核实的排名（除非条目自身公开了可复现的基准成绩）。

## 提交流程

1. Fork 本仓库，在 `data/` 目录新增 YAML 文件；
2. 提交 PR，PR 描述里补一句"这是什么项目、为什么值得收录"；
3. CI 会校验字段、分类白名单与链接可达性，通过后由维护者合并；
4. 合并后 README 由 CI 自动重新生成，**不要在 PR 里修改 README.md**（改动 README.md 的 PR 会被校验拦下）。

## 其他

- 每个项目一个文件，不要在别人的文件里追加条目；
- 分类、字段与收录条件的调整请先开 issue；
- 条目被合并即视为同意以本仓库的 [Apache-2.0](LICENSE) 许可分发该条元数据。
