# 个性化“树洞”网站

《Web开发实践》期末大作业。基于课程提供的“树洞 V2.0”模板二次开发，实现点赞互动、输入校验、界面美化、学号路径访问与留言人省份展示。

- 学号：249210210
- 技术栈：Node.js 22 + Express 4 + SQLite（Node 内置 node:sqlite），前端为原生 HTML/CSS/JS，无构建步骤

## 功能

1. 留言：填写昵称与内容后提交，昵称留空自动使用“匿名树洞”，内容为空时前端拦截、后端返回 400。
2. 点赞：每条留言下方有点赞按钮与数字，点击后通过 Fetch 请求后端，数据库 `likes` 字段自增并返回最新值，页面不刷新。
3. 省份展示：提交时根据客户端 IP 查询归属省份并随留言入库，列表以“IP 属地：省份”显示。
4. 学号路径：所有页面与接口挂在 `/249210210` 下，访问根路径自动跳转。

## 目录结构

```
249210210_源码/
├─ server.js          后端逻辑：建表、路由、接口、IP 归属地
├─ index.js           入口占位，require('./server.js')
├─ package.json       依赖与启动脚本
├─ Dockerfile         容器镜像（选做）
├─ public/
│  ├─ index.html      页面骨架
│  ├─ style.css       样式
│  └─ app.js          前端交互
└─ treehole.db        SQLite 数据库（含 messages 表，初始为空）
```

## 本地运行

环境要求：Node.js 22.5 及以上（使用了内置 `node:sqlite`）。

```
npm install
npm start
```

启动成功后控制台输出：

```
本地访问: http://localhost:8000/249210210/
```

浏览器打开该地址即可。数据库文件 `treehole.db` 若不存在会自动创建；如需要换端口，先设置环境变量 `APP_PORT`。

## 接口

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| GET | `/` | 跳转到 `/249210210/` |
| GET | `/249210210/` | 首页 |
| GET | `/249210210/api/messages` | 留言列表，按 id 倒序 |
| POST | `/249210210/api/messages` | 提交留言，参数 nickname、content |
| POST | `/249210210/api/messages/:id/like` | 点赞，返回最新赞数 |
| GET | `/249210210/api/myip` | 当前访问者的省份 |
| GET | `/health` | 健康检查 |

## 部署

- 内网穿透：`ngrok http 8000`，访问 `https://<分配的域名>/249210210/`。
- 容器：`docker build -t treehole . && docker run -p 8000:8000 treehole`。
- 云平台：Build Command 填 `npm install`，Start Command 填 `node server.js`。免费实例重启会重置文件系统，数据库会回到初始状态。

## 说明

留言人省份依赖第三方免费 IP 库（ip9、ipdatacloud、useragentinfo、pconline），按顺序降级查询，单个接口超时 2.5 秒，全部失败时显示“未知”。本机或内网访问时无法取得公网归属地，按设计显示“本地”。