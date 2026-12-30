# Port Configuration
FRONTEND_PORT ?= 8080

.PHONY: install dev frontend build kill-ports restart

## 安装依赖
install:
	cd frontend && npm install

## 启动所有服务（当前仅前端，后端待开发）
dev: frontend

## 仅启动前端（绑定 0.0.0.0，白名单见 frontend/vite.config.js）
frontend:
	@echo "Starting frontend on 0.0.0.0:$(FRONTEND_PORT)..."
	cd frontend && npm run dev -- --host 0.0.0.0 --port $(FRONTEND_PORT)

## 构建前端产物
build:
	cd frontend && npm run build

## 杀掉前端端口进程（兼容 macOS 和 Linux；无 lsof/fuser 时用 netstat 兜底）
kill-ports:
	@echo "Killing process on port $(FRONTEND_PORT)..."
	@if command -v lsof >/dev/null 2>&1; then \
		lsof -ti:$(FRONTEND_PORT) | xargs -r kill -9 2>/dev/null || true; \
	elif command -v fuser >/dev/null 2>&1; then \
		fuser -k $(FRONTEND_PORT)/tcp 2>/dev/null || true; \
	else \
		netstat -tlnp 2>/dev/null | grep ":$(FRONTEND_PORT) " | awk '{print $$7}' | cut -d/ -f1 | xargs -r kill -9 2>/dev/null || true; \
	fi
	@echo "Port cleared."

## 重启所有服务
restart: kill-ports dev
