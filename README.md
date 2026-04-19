# Veighna Trader Docker 镜像

基于 Ubuntu 22.04 + xrdp + Openbox 的 Veighna Trader 量化交易平台 Docker 镜像，支持远程桌面访问，开箱即用。

## 功能特性

### 基础环境
- 基础镜像：`zgm0407/ubuntu-xrdp-openbox:latest`
- 远程桌面：xrdp + Openbox 轻量级桌面环境
- 中文字体支持，避免界面乱码
- Python 3.10 开发环境
- QT6 图形界面支持库

### 预装软件
- **TA-Lib 0.6.4**：金融技术分析库（含C++底层库和Python绑定）
- **PySide6 6.8.2.1**：Qt6 Python绑定，GUI界面支持
- **Veighna Trader 4.3.0**：量化交易平台核心框架

### 内置功能模块

#### 策略回测相关
- `vnpy-algotrading`：算法交易框架，支持冰山、TWAP、VWAP、Sniper等多种算法委托
- `vnpy-chartwizard`：图表向导，K线走势和指标可视化分析工具
- `vnpy-ctabacktester`：CTP策略回测引擎，支持历史数据回测、参数优化、绩效分析
- `vnpy-ctastrategy`：CTP策略实盘运行引擎，支持单合约、多合约策略开发和实盘交易
- `vnpy-portfoliostrategy`：投资组合策略引擎，支持多品种、多策略组合交易和仓位管理

#### 数据管理相关
- `vnpy-datamanager`：数据管理器，支持历史数据导入、导出、查看、清理等功能
- `vnpy-datarecorder`：行情记录服务，实时记录Tick和K线数据到本地数据库
- `vnpy-rqdata`：米筐RQData数据服务接口，获取国内市场高质量历史和实时数据
- `vnpy-tushare`：Tushare数据服务接口，免费获取国内金融市场历史数据

#### 账户风控相关
- `vnpy-paperaccount`：模拟账户系统，支持无风险的策略测试和交易模拟
- `vnpy-portfoliomanager`：投资组合管理，多账户、多策略资金和仓位分配管理
- `vnpy-spreadtrading`：价差交易模块，支持跨期、跨品种、跨市场套利策略开发
- `vnpy-riskmanager`：风险管理模块

#### 数据库网关相关
- `vnpy-mysql`：MySQL数据库驱动，支持使用MySQL存储行情、交易、日志数据
- `vnpy-rpcservice`：RPC远程调用服务，支持多进程、分布式部署和跨网络调用
- `vnpy-sqlite`：SQLite数据库驱动，默认本地文件型数据库，无需额外服务

### 内置交易接口

#### 国内柜台接口（C++扩展）
- `vnpy-ctp`：上期技术CTP，国内期货/期权官方标准接口，支持所有期货公司
- `vnpy-ctptest`：CTP测试环境，支持SimNow等模拟交易平台
- `vnpy-rohon`：上期技术飞马，上期所/能源中心期货/期权极速行情交易接口
- `vnpy-tora`：华鑫证券奇点，A股/期权极速交易接口，低延迟场景首选
- `vnpy-xtp`：中泰证券XTP，A股/期权极速交易接口，量化私募常用
- `vnpy-emt`：东方财富EMT，A股极速交易接口，适合个人量化投资者
- `vnpy-tts`：交易师TTS，本地CTP模拟交易接口，完全离线无需连接服务器

#### 可选接口（需手动安装）
- `vnpy-ib`：盈透证券IB - 外盘期货/股票/期权/外汇等全球市场交易接口
- `vnpy-mini`：中金所MiniCTP - 中金所期货/期权极速接口
- `vnpy-esunny`：易盛ESUNNY - 内外盘期货/期权全市场接口
- `vnpy-sopt`：上证所股票期权 - 上交所50ETF/300ETF期权接口
- `vnpy-tap`：直达国际TAP - 外盘期货/美股/港股接口
- `vnpy-uft`：恒生UFT - 期货/期权极速交易接口
- `vnpy-mongodb`：MongoDB数据库驱动
- `vnpy-postgresql`：PostgreSQL数据库驱动
- `vnpy-webtrader`：Web交易端，支持通过浏览器远程访问和操作交易平台

## 快速开始

### 运行容器
```bash
docker run -d \
  --name veighna-trader \
  -p 3389:3389 \
  -p 22:22 \
  -v /path/to/your/data:/home/veighna/ \
  --restart unless-stopped \
  zgm0407/veighna_xrdp:4.3.0
```

### 远程桌面连接
1. 使用Windows远程桌面连接工具（mstsc）
2. 地址：`localhost:3390` 或你的服务器IP
3. 默认用户名：`ubuntu`
4. 默认密码：`ubuntu`
5. 登录后双击桌面的 `Veighna Trader` 图标即可启动


## 目录说明
```
/home/veighna/
├── run.py              # Veighna Trader 启动脚本
├── vnpy.ico            # 程序图标
├── data/               # 数据目录（建议挂载）
│   ├── .vntrader/      # 配置文件和数据存储目录
│   └── ...
└── ...
```

## 自定义配置

### 修改默认密码
首次登录后请修改默认密码：
```bash
passwd ubuntu
```

### 数据持久化
建议将 `/home/veighna/data` 目录挂载到宿主机，避免容器删除后数据丢失。
Veighna Trader 的配置文件和数据默认存储在 `~/.vntrader/` 目录下。

### 安装额外模块
容器内已配置阿里云PyPI源，可直接使用pip安装需要的模块：
```bash
pip3 install vnpy-ib vnpy-mongodb
```

## 注意事项

1. **网络配置**：如果需要连接实盘交易接口，请确保容器网络能够访问对应柜台的服务器地址和端口
2. **时区设置**：容器默认使用UTC时区，如需修改可在运行时添加 `-e TZ=Asia/Shanghai` 参数
3. **资源需求**：建议至少分配2核CPU和4GB内存给容器
4. **安全建议**：
   - 不要在公网直接暴露3389端口，建议使用VPN或IP白名单限制
   - 首次登录后务必修改默认密码
   - 定期备份重要的交易数据和配置文件

## 常见问题

### Q: 远程桌面连接显示黑屏？
A: 首次连接可能需要等待几秒钟桌面加载，如果持续黑屏请重启容器。

### Q: 无法启动Veighna Trader？
A: 检查是否有足够的内存，或在终端运行 `python3 /home/veighna/run.py` 查看错误信息。

### Q: 如何升级Veighna Trader版本？
A: 修改Dockerfile中的版本号重新构建镜像，或在容器内手动升级。

## 版本信息
- Veighna Trader: 4.3.0
- Python: 3.10
- TA-Lib: 0.6.4
- PySide6: 6.8.2.1
- Ubuntu: 22.04 LTS
