# demo

MilletCode Web 应用。启动端口为 8080，启动 host 为 0.0.0.0，vite.config.js 白名单为 `*.milletcode.cn` 和 `*.milletcode.com`。

**暂时先只做前端部分**，Go 后端待开发（技术栈已预留）。

## 技术栈

- **App 类型**: web
- **后端**: golang（待开发，暂未初始化）
- **前端**: svelte 5 + vite 8
- **样式**: tailwindcss 4

## 快速开始

### 依赖安装

```bash
make install
```

### 开发模式

```bash
make dev
```

前端绑定 `0.0.0.0:8080`，仅允许 `*.milletcode.cn` / `*.milletcode.com` 域名访问（见 `frontend/vite.config.js` 的 `server.allowedHosts`）。

### 构建

```bash
make build
```

### 杀端口 / 重启

```bash
make kill-ports
make restart
```

## 端口配置

- **前端**: 8080（0.0.0.0）
- **后端**: 3000（预留，暂未启用）

## 项目结构

```
demo/
├── .milletcode/
│   └── project.json
├── frontend/          # Svelte 5 + Vite 8 + Tailwind CSS 4
│   ├── public/
│   ├── src/
│   ├── index.html
│   ├── package.json
│   ├── svelte.config.js
│   └── vite.config.js
├── backend/           # Go 后端（待开发）
├── README.md
├── Makefile
└── .gitignore
```

## 许可证

MIT
