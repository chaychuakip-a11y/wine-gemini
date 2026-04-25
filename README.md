# Wine 6.0.4 Stable for CentOS 7 (Multi-User)

这是专为 CentOS 7 (glibc 2.17) 环境定制的 Wine 稳定版，支持多用户共用且互不干扰。

## 目录结构
- `wine-stable-6.0.4/`: Wine 程序核心文件 (只读共享)
- `wine`: 启动脚本 (自动处理用户隔离)

## 部署建议 (家目录共享)
当前位置：`/home/lty/wine-gemini`

1. **设置权限**：为了让其他用户能访问，需要给家目录和项目目录开放权限：
   ```bash
   chmod o+x /home/lty          # 允许其他用户进入您的家目录
   chmod -R 755 /home/lty/wine-gemini  # 允许其他用户读取和执行 Wine
   ```

2. **用户使用方法**：
   其他用户只需在终端直接运行：
   ```bash
   /home/lty/wine-gemini/wine winecfg
   ```

### 自动隔离逻辑：
- **数据独立**：每个用户的配置自动存放在其家目录下的 `~/.wine-stable-6.0`。
- **防止冲突**：自动重定向 `TMPDIR`，多人同时使用时不会抢占 `/tmp` 挂载点。
