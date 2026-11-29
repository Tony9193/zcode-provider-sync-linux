#!/usr/bin/env bash
# Linux 启动器（等价于 Windows 的 获取模型列表.bat）
set -e
cd "$(dirname "$(readlink -f "$0")")"

if ! python3 -c "import tkinter" 2>/dev/null; then
    echo "缺少 tkinter，请先安装：" >&2
    echo "  Fedora/RHEL:  sudo dnf install python3-tkinter" >&2
    echo "  Debian/Ubuntu: sudo apt install python3-tk" >&2
    echo "  Arch:          sudo pacman -S tk" >&2
    read -r -p "按回车退出..."
    exit 1
fi

exec python3 app.py "$@"
