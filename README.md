# Veighna Trader 4.3.0 Docker 镜像

量化交易平台Docker镜像，基于官方vnpy 4.3.0版本优化构建，支持国内所有主流交易接口，功能完整无阉割。

## 📁 文件说明

| 文件名 | 用途 | 特点 | 镜像大小 |
|--------|------|------|----------|
| **Dockerfile_4.3.0** | 标准优化版本，带XRDP远程桌面 | 完整GUI图形界面，所有功能开箱即用 | ~1.6GB |
| **Dockerfile_slim** | 极致瘦身版本，保留全部功能 | 优化冗余文件，体积最小，功能100%完整 | ~1GB |

> ⚠️ **注意：** slim版不是阉割版，所有交易接口、策略模块、核心功能完全保留，仅删除了文档、测试、缓存等无用文件，体积更小启动更快。

## ✨ 优化特性

- ✅ **多阶段构建**：编译与运行分离，最终镜像不含冗余编译工具
- ✅ **极致瘦身**：删除所有测试文件、文档、缓存文件、PySide6冗余组件（减少300MB+）
- ✅ **国标编码**：采用GB18030编码，完全适配国内环境，无中文乱码
- ✅ **依赖完整**：所有运行时依赖预安装，启动无任何依赖缺失
- ✅ **全接口支持**：CTP、CTP测试、飞马、易盛、顶点、xtp、ems、tts等国内主流交易接口全部可用

## 🚀 构建方法

### 1. 构建标准优化版（带桌面）
```bash
docker build -t zgm0407/veighna_xrdp:4.3.0 -f Dockerfile_4.3.0 .
```

### 2. 构建极致瘦身版（体积最小）
```bash
docker build -t zgm0407/veighna_xrdp:4.3.0-slim -f Dockerfile_slim .
```

## 🏃 运行方法

### 官方原版基础镜像运行
```bash
docker run -d --name vnpy --rm \
  -v "d:\vnpy_data:/home/vnpy" \
  -p 3390:3389 \
  zgm0407/ubuntu-xrdp-openbox:1.2.3 \
  vnpy vnpy yes
```

### 本项目优化镜像运行
```bash
# 标准优化版（功能完整）
docker run -d --name vnpy --rm \
  -v "d:\vnpy_data:/home/vnpy" \
  -p 3390:3389 \
  zgm0407/veighna_xrdp:4.3.0 \
  vnpy vnpy yes

# slim瘦身版（体积更小，功能相同）
docker run -d --name vnpy --rm \
  -v "d:\vnpy_data:/home/vnpy" \
  -p 3390:3389 \
  zgm0407/veighna_xrdp:4.3.0-slim \
  vnpy vnpy yes
```

**参数说明：**
| 参数 | 说明 |
|------|------|
| `--name vnpy` | 容器名称，可自定义 |
| `--rm` | 容器停止后自动删除，方便测试 |
| `-v "d:\vnpy_data:/home/vnpy"` | 本地数据目录映射，持久化策略、配置、历史数据 |
| `-p 3390:3389` | 端口映射，本地3390端口对应容器内3389远程桌面端口 |
| `zgm0407/veighna_xrdp:4.3.0` | 镜像名，根据实际构建的镜像名调整 |
| `vnpy vnpy yes` | 启动参数，分别是：用户名、密码、是否自动创建用户 |

### 使用步骤
1. 执行上述命令启动容器
2. 打开Windows远程桌面连接，地址输入 `localhost:3390`（根据映射的端口调整）
3. 输入用户名 `vnpy`，密码 `vnpy` 登录系统
4. 桌面有Veighna Trader快捷方式，双击即可启动交易平台

## 🔧 自定义配置

### 添加新的交易接口
修改Dockerfile中的pip安装部分，添加对应的接口包：
```dockerfile
RUN pip3 install --break-system-packages --no-cache-dir \
    # 现有依赖...
    vnpy-yourapi  # 添加新接口包
```

### 端口映射说明
- 3389：XRDP远程桌面端口
- 2014：vnpy RPC服务默认端口
- 其他端口根据需要自行映射

## 📊 内置模块（两个版本全部包含）

### 策略模块
- CTA策略引擎
- 算法交易
- 投资组合策略
- 价差交易
- CTA回测

### 功能模块
- 数据管理
- 行情录制
- 绩效统计
- 风控管理
- RPC远程服务
- 图表模块

### 数据库支持
- MySQL
- PostgreSQL
- MongoDB
- SQLite

## 推送到GitHub步骤

```bash
# 首次提交
git init
git add .
git commit -m "Initial commit: Veighna Trader 4.3.0 Docker优化版"
git branch -M main
git remote add origin 你的GitHub仓库地址.git
git push -u origin main

# 后续更新
git add .
git commit -m "更新内容说明"
git push
```

## ⚠️ 免责声明

本项目仅供学习交流使用，交易风险自负，实盘交易前请充分测试验证。

---
Veighna Trader 量化交易平台 © 2025
