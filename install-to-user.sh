#!/usr/bin/env bash
# Wine 接入脚本 - 由内网用户执行
# 作用：在用户本地创建快捷方式，无需手动输入长路径

SHARED_WINE="/home/lty/wine-gemini/wine"
LOCAL_BIN="$HOME/.local/bin"

echo "正在为当前用户 [$USER] 配置 Wine 环境..."

# 1. 创建本地 bin 目录
mkdir -p "$LOCAL_BIN"

# 2. 创建软链接 (命名为 wine-stable 以免和系统自带冲突)
ln -sf "$SHARED_WINE" "$LOCAL_BIN/wine-stable"

# 3. 检查 PATH
if [[ ":$PATH:" != *":$LOCAL_BIN:"* ]]; then
    echo "正在将 $LOCAL_BIN 添加到您的 PATH 中..."
    shell_rc="$HOME/.bashrc"
    [ -f "$HOME/.zshrc" ] && shell_rc="$HOME/.zshrc"
    echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> "$shell_rc"
    echo "配置已添加到 $shell_rc，请执行 'source $shell_rc' 或重新打开终端。"
else
    echo "配置成功！您现在可以直接使用 'wine-stable' 命令了。"
fi

echo "------------------------------------------------"
echo "使用示例："
echo "wine-stable winecfg      (打开配置界面)"
echo "wine-stable your_app.exe (运行程序)"
echo "------------------------------------------------"
