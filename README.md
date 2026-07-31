# LXD-ChatBox · 项目展示（Public）

> 作者：[lxd666](https://github.com/lxd666)  
> 本仓库**只含介绍**：README、截图、架构说明，**不含可运行源码**  
> 完整源码在私有仓库，仅本人可下载；面试请看本页

---

## 界面与品牌

品牌：**蓝底白鸽**　·　口号：**大道之行　臻于至善**

![品牌图标](docs/brand-dove.png)

![界面截图](docs/ui-screenshot.png)

---

## 项目是什么

**LXD-ChatBox** 是本地可运行的 AI 对话应用（类 ChatGPT）：

- 会话历史管理（新建 / 删除 / 重命名）
- 流式对话：思考过程 + 正式回答（SSE）
- Markdown、代码块折叠与复制
- 多模型路由、附件、智能搜索等

---

## 技术栈

| 层 | 技术 |
|----|------|
| 前端 | React 19、Vite、Tailwind CSS v4、Zustand |
| 后端 | FastAPI、Uvicorn、SQLAlchemy、SQLite |
| 模型 | DeepSeek V4 Pro（思考模式）；可选 GPT-4o 识图 |
| 通信 | Server-Sent Events（SSE） |

---

## 架构说明

```text
浏览器 UI (React + Zustand)
        │  HTTP / SSE  /api
        ▼
FastAPI 后端
  ├── 会话 / 消息 CRUD（SQLite）
  ├── SSE 聊天
  └── 模型路由 → DeepSeek / OpenAI / 自定义端点
```

要点：API Key 只放后端；流式先思考后回答；前后端分离开发。

---

## 能力清单

1. SQLite 会话持久化  
2. SSE：`reasoning` → `content` → `done`  
3. 停止生成  
4. Markdown + 代码折叠/复制  
5. 消息精细删除、智能标题  
6. 多模型与健康检查  
7. 文本/图片附件  

---

## 源码说明

| 内容 | 本 Public 仓 |
|------|----------------|
| README / 截图 / 架构 | ✅ |
| backend / frontend 源码 | ❌ 不公开 |
| 克隆后直接跑工程 | ❌ |

完整工程见私有仓（仅账号本人）。面试如需看代码，可临时授权或现场 Demo。
