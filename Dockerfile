FROM zgm0407/ubuntu-xrdp-openbox:latest
# 安装中文字库、python3、build-essential、pip、QT显示支持库
RUN apt-get update && \
    apt-get install -y --no-install-recommends wget build-essential python3 python3-dev python3-pip \
    libxcb-cursor0 libxkbcommon-x11-0 libxcb-xinerama0 libxcb-randr0 libxcb-shape0 \
    libxcb-xfixes0 libxcb-sync1 libxcb-shm0 libxcb-keysyms1 libxcb-icccm4 libx11-xcb1 \
    libxrender1 libxrandr2 libxfixes3 libxi6 libxtst6 libsm6 libice6 libglib2.0-0 qt6-qpa-plugins && \
    apt-get clean && apt-get autoremove -y && \
    rm -rf /var/lib/apt/lists/* && \
    rm -rf /var/log/*

# 配置PyPI源
RUN pip3 config set global.index-url https://mirrors.aliyun.com/pypi/simple/ \
    && pip3 config set global.trusted-host mirrors.aliyun.com \
    && pip3 config set global.timeout 600 \
    && pip3 config set global.retries 20

RUN pip3 install --break-system-packages numpy==2.2.3 && \
    wget https://pip.vnpy.com/colletion/ta-lib-0.6.4-src.tar.gz && \
    tar -xf ta-lib-0.6.4-src.tar.gz && rm ta-lib-0.6.4-src.tar.gz && \
    cd ta-lib-0.6.4 && \
    ./configure --prefix=/usr/local && \
    make -j$(nproc) && \
    make install && make clean && cd .. && rm -rf ta-lib-0.6.4

# 3. 安装TA-Lib Python绑定
RUN pip3 install --break-system-packages --no-cache-dir --timeout 1200 ta-lib==0.6.4

# GUI依赖：PySide6图形界面框架，运行Veighna Trader界面必备
RUN pip3 install --break-system-packages --no-cache-dir --timeout 300 pyside6==6.8.2.1 tzlocal \
    && rm -rf /root/.cache/pip/* /tmp/* /var/tmp/*

WORKDIR /home/veighna

RUN wget https://github.com/vnpy/vnpy/archive/refs/tags/4.3.0.tar.gz && \
    tar -xf 4.3.0.tar.gz && rm 4.3.0.tar.gz && \
    cd vnpy-4.3.0 && pip3 install --break-system-packages --no-cache . && \
    mv /home/veighna/vnpy-4.3.0/examples/veighna_trader/run.py /home/veighna/run.py && \
    mv /home/veighna/vnpy-4.3.0/vnpy/trader/ui/ico/vnpy.ico /home/veighna/vnpy.ico && \
    cd .. && rm -rf vnpy-4.3.0 \
    && rm -rf /root/.cache/pip/* /tmp/* /var/tmp/*

##########################################################################
# 扩展模块1：策略回测相关功能（纯Python模块）
##########################################################################
# vnpy-algotrading:  算法交易框架，支持多种算法委托（冰山、TWAP、VWAP、Sniper等）
# vnpy-chartwizard:  图表向导，K线走势和指标可视化分析工具
# vnpy-ctabacktester:CTP策略回测引擎，支持历史数据回测、参数优化、绩效分析
# vnpy-ctastrategy:  CTP策略实盘运行引擎，支持单合约、多合约策略开发和实盘交易
# vnpy-portfoliostrategy: 投资组合策略引擎，支持多品种、多策略组合交易和仓位管理
RUN pip3 install --break-system-packages --no-cache-dir --timeout 300 \
    vnpy-algotrading \
    vnpy-chartwizard \
    vnpy-ctabacktester \
    vnpy-ctastrategy \
    vnpy-portfoliostrategy \
    && rm -rf /root/.cache/pip/* /tmp/* /var/tmp/*

##########################################################################
# 扩展模块2：数据管理相关功能（纯Python模块）
##########################################################################
# vnpy-datamanager:  数据管理器，支持历史数据导入、导出、查看、清理等功能
# vnpy-datarecorder: 行情记录服务，实时记录Tick和K线数据到本地数据库
# vnpy-rqdata:       米筐RQData数据服务接口，获取国内市场高质量历史和实时数据
# vnpy-tushare:      Tushare数据服务接口，免费获取国内金融市场历史数据
# vnpy-webtrader:    Web交易端，支持通过浏览器远程访问和操作交易平台
# vnpy-webtrader \
RUN pip3 install --break-system-packages --no-cache-dir --timeout 300 \
    vnpy-datamanager \
    vnpy-datarecorder \
    vnpy-rqdata \
    vnpy-tushare \
    && rm -rf /root/.cache/pip/* /tmp/* /var/tmp/*

##########################################################################
# 扩展模块3：账户风控相关功能（纯Python模块）
##########################################################################
# vnpy-paperaccount: 模拟账户系统，支持无风险的策略测试和交易模拟
# vnpy-portfoliomanager: 投资组合管理，多账户、多策略资金和仓位分配管理
# vnpy-spreadtrading: 价差交易模块，支持跨期、跨品种、跨市场套利策略开发
# vnpy-riskmanager:   风险管理模块（已在编译层安装）
RUN pip3 install --break-system-packages --no-cache-dir --timeout 300 \
    vnpy-paperaccount \
    vnpy-portfoliomanager \
    vnpy-spreadtrading \
    && rm -rf /root/.cache/pip/* /tmp/* /var/tmp/*

##########################################################################
# 扩展模块4：数据库网关相关功能（纯Python模块）
##########################################################################
# vnpy-mongodb:      MongoDB数据库驱动，支持使用MongoDB存储行情、交易、日志数据
# vnpy-mysql:        MySQL数据库驱动，支持使用MySQL存储行情、交易、日志数据
# vnpy-postgresql:   PostgreSQL数据库驱动，支持使用PostgreSQL存储数据
# vnpy-rpcservice:   RPC远程调用服务，支持多进程、分布式部署和跨网络调用
# vnpy-sqlite:       SQLite数据库驱动，默认本地文件型数据库，无需额外服务
# vnpy-postgresql 
# vnpy-mongodb
RUN pip3 install --break-system-packages --no-cache-dir --timeout 300 \
    vnpy-mysql \
    vnpy-rpcservice \
    vnpy-sqlite \
    && rm -rf /root/.cache/pip/* /tmp/* /var/tmp/*

# 5. 安装需要编译的交易接口（国内柜台C++扩展）
# vnpy-ctp:         上期技术CTP，国内期货/期权官方标准接口，支持所有期货公司
# vnpy-ctptest:     CTP测试环境，支持SimNow等模拟交易平台
# vnpy-rohon:       上期技术飞马，上期所/能源中心期货/期权极速行情交易接口
# vnpy-tora:        华鑫证券奇点，A股/期权极速交易接口，低延迟场景首选
# vnpy-xtp:         中泰证券XTP，A股/期权极速交易接口，量化私募常用
# vnpy-ost:         东方证券OST，A股极速交易接口，pybind11与Python3.12不兼容，暂时注释
# vnpy-emt:         东方财富EMT，A股极速交易接口，适合个人量化投资者
# vnpy-tts:         交易师TTS，本地CTP模拟交易接口，完全离线无需连接服务器
RUN pip3 install --break-system-packages --no-cache-dir --timeout 300 \
    vnpy-ctp \
    vnpy-ctptest \
    vnpy-rohon \
    vnpy-tora \
    vnpy-xtp \
    # vnpy-ost \
    vnpy-emt \
    vnpy-tts \
    vnpy-riskmanager \
    && rm -rf /root/.cache/pip/* /tmp/* /var/tmp/*

##########################################################################
# 路径配置：把vnpy源码目录加入Python路径，不需要安装
##########################################################################
RUN PYTHON_VERSION=$(python3 -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')") \
    && echo "/home/veighna" > /usr/local/lib/python$PYTHON_VERSION/dist-packages/vnpy.pth

##########################################################################
# 交易接口：纯Python接口，不需要编译
##########################################################################
# 接口说明：
# vnpy-ib        盈透证券IB - 外盘期货/股票/期权/外汇等全球市场交易接口（纯Python）
# vnpy-mini      中金所MiniCTP - 中金所期货/期权极速接口（已注释）
# vnpy-esunny    易盛ESUNNY - 内外盘期货/期权全市场接口（已注释）
# vnpy-sopt      上证所股票期权 - 上交所50ETF/300ETF期权接口（已注释）
# vnpy-tap       直达国际TAP - 外盘期货/美股/港股接口（已注释）
# vnpy-uft       恒生UFT - 期货/期权极速交易接口（已注释）
# 国内期货/证券接口（vnpy-ctp/vnpy-rohon等）已在编译层安装
# vnpy-optionmaster  期权交易模块
RUN mkdir -p /etc/skel/Desktop && \
    # Veighna Trader 快捷方式
    echo '[Desktop Entry]' > /etc/skel/Desktop/VeighnaTrader.desktop && \
    echo 'Name=Veighna Trader' >> /etc/skel/Desktop/VeighnaTrader.desktop && \
    echo 'Comment=Veighna Quantitative Trading Platform' >> /etc/skel/Desktop/VeighnaTrader.desktop && \
    echo 'Exec=python3 /home/veighna/run.py' >> /etc/skel/Desktop/VeighnaTrader.desktop && \
    echo 'Icon=/home/veighna/vnpy.ico' >> /etc/skel/Desktop/VeighnaTrader.desktop && \
    echo 'Terminal=false' >> /etc/skel/Desktop/VeighnaTrader.desktop && \
    echo 'Type=Application' >> /etc/skel/Desktop/VeighnaTrader.desktop && \
    echo 'Categories=Office;Finance;' >> /etc/skel/Desktop/VeighnaTrader.desktop && \
    chmod +x /etc/skel/Desktop/VeighnaTrader.desktop
# 沿用zgm0407/ubuntu-xrdp-openbox ENTRYPOINT
ENTRYPOINT ["/usr/bin/run.sh"]
