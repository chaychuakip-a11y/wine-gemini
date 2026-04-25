#!/usr/bin/env bash
# Wine 接入脚本 (优化版) - 自动识别路径
# 作用：在用户本地创建快捷方式，指向当前目录下的 wine 脚本

# 获取当前脚本所在目录的绝对路径
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SHARED_WINE="$SCRIPT_DIR/wine"
LOCAL_BIN="$HOME/.local/bin"

echo "正在为用户 [$USER] 配置 Wine 环境..."
echo "Wine 源代码位置: $SHARED_WINE"

# 1. 确保源文件有执行权限
chmod +x "$SHARED_WINE"

# 2. 创建本地 bin 目录
mkdir -p "$LOCAL_BIN"

# 3. 创建软链接
ln -sf "$SHARED_WINE" "$LOCAL_BIN/wine-stable"

# 4. 检查 PATH 并写入配置文件
target_rc="$HOME/.bashrc"
[ -f "$HOME/.zshrc" ] && target_rc="$HOME/.zshrc"

if [[ ":$PATH:" != *":$LOCAL_BIN:"* ]]; then
    echo "正在将 $LOCAL_BIN 添加到 $target_rc..."
    echo "" >> "$target_rc"
    echo "# Wine Stable Path" >> "$target_rc"
    echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> "$target_rc"
    echo ">>> 配置已完成！"
else
    echo ">>> PATH 已包含 $LOCAL_BIN，无需重复添加。"
fi

echo "------------------------------------------------"
echo "【重要】请执行以下命令使配置立即生效："
echo "source $target_rc"
echo "------------------------------------------------"
echo "测试命令：wine-stable --version"
