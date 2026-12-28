#!/bin/bash
# Uppcoder 自定义启动钩子：放在仓库根目录，部署后会被复制到 /home/uppcoder/app/
# 平台默认执行 `node --watch index.js`，本脚本显式用 server.js 启动并监听 APP_PORT
set -e

APP_DIR="${APP_DIR:-/home/uppcoder/app}"
cd "$APP_DIR"

export PORT="${APP_PORT:-8000}"
export APP_PORT="${APP_PORT:-8000}"

if [ ! -d node_modules ]; then
  npm install --omit=dev
fi

echo "starting treehole on port ${PORT}"
exec node server.js
