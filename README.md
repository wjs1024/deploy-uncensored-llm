# deploy-uncensored-llm

一个给 AI Agent（Claude Code、Codex、Cherry Studio 等）用的 **Skill**：带着普通用户从零开始，在自己的电脑上部署开源大模型的**无审查版本**（abliterated / Heretic），并且可以选择让 Mac、手机等其他设备远程使用。

An agent skill that takes a non-technical user from zero to a working local uncensored (abliterated / Heretic) open-weight LLM, with optional secure remote access from other devices. Docs are in Chinese.

## 它会做什么

1. **先问清楚**：只在本机用，还是其他设备也要用；硬件配置（会先自动检测）；主要用途；更在意速度还是质量。
2. **联网调研**：针对用户的配置，找 3～5 个"无审查模型 + 量化版本 + 推理引擎"的组合，附上拒答率、质量数据和来源链接，让用户自己选。
3. **生成执行任务书**：把确认好的信息填进一份详细的模板。能力较弱的 Agent 拿到它也能一步步照做：每一步都有命令、验证标准、失败处理，以及必须停下来问人的情况。
4. **安装**：驱动检查、运行库、Python、推理引擎、下载模型并做 SHA256 校验。所有大文件放在用户指定的盘，不占系统盘。
5. **测试和调优**：测速、"藏暗号"上下文测试、超限测试、无审查抽查、显存预留调优、上下文扩容。
6. **双击启动**：做桌面快捷方式，双击启动、关窗口就停，默认不开机自启。
7. **远程访问（可选）**：Tailscale 私有网络 + API 密钥 + 只放行 Tailscale 网段的防火墙规则。**绝不暴露到公网。**
8. **客户端配置和交付**：Cherry Studio / Chatbox 的配置步骤，并生成《使用说明》和《部署记录》。

## 目录

```
SKILL.md                       主流程（Agent 从这里开始读）
references/01~10               问诊、选模型、选引擎、安装、测试调优、启动、远程、客户端、交付、上下文扩容
templates/执行任务书模板.md      交给执行 Agent 的详细任务书
templates/上下文扩容任务书模板.md
templates/start-local.bat / start-server.bat
templates/部署记录模板.md / 使用说明模板.md
```

## 怎么安装

- **Claude Code**：把整个文件夹放到 `~/.claude/skills/deploy-uncensored-llm/`（或项目里的 `.claude/skills/`）。
- **Cherry Studio**：把仓库打包成 zip → 资源库 → 添加技能 → 本地导入。
- **其他 Agent**：把 `SKILL.md` 和 `references/`、`templates/` 一起交给它，让它从 `SKILL.md` 开始执行。

然后对 Agent 说："帮我在这台电脑上部署一个本地无审查大模型。"

## 注意

- 文件里的具体模型、引擎和参数（例如 Qwen4-35B-A3B + Basalt + RTX 5060 Ti 16GB）是 **2026 年 12 月**的调研快照，只作参考。Skill 会要求 Agent 每次都重新联网核实。
- 无审查模型不会拒绝回答，但同样会出错，重要信息请自行核实。请遵守所在地法律，对自己的使用负责。
