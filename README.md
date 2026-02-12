# DigitalUSD (DUSD) - 下一代通缩型稳定币解决方案

## 📖 项目简介

DigitalUSD (DUSD) 是基于币安智能链 (BSC) 开发的创新型通缩稳定币，锚定美元价值，通过独特的销毁机制和每周持币分红系统，实现代币价值的长期增长和持有者利益最大化。

### 🎯 核心愿景

打造一个透明、高效、稳定的数字货币生态系统，为用户提供安全的价值存储和便捷的交易体验，同时通过创新的通缩机制和持币激励，确保代币的稀缺性和长期价值。

### ✨ 核心亮点

| 亮点 | 说明 |
|------|------|
| **通缩销毁机制** | 每周自动销毁持币总量1%的代币，直至总量稳定在1亿枚 |
| **持币分红激励** | 每周从代币池分发1万枚DUSD，按持币比例分配给所有持有者 |
| **美元价值锚定** | 稳定币设计，价值锚定美元，降低价格波动风险 |
| **BSC链上部署** | 利用BSC高速、低成本的交易优势，Gas费用仅为以太坊的1/100 |
| **透明运营** | 完整的路线图和运营机制，所有操作均在链上公开可查 |
| **社区驱动** | 逐步引入社区治理，让持币者参与项目决策 |

## 📊 技术规格

| 参数 | 详情 |
|------|------|
| 代币名称 | DigitalUSD |
| 代币符号 | DUSD |
| 智能合约标准 | BEP-20 (BSC) |
| 初始总供应量 | 10,000,000,000 DUSD (18位小数) |
| 最终总供应量 | 100,000,000 DUSD (18位小数) |
| 小数位数 | 18 |
| 发行链 | 币安智能链 (BSC) |
| 智能合约地址 | 待部署 |
| 审计状态 | 待审计 |

## 🔥 销毁机制

DUSD 采用创新的通缩销毁机制，确保代币总量从10亿枚逐步减少至1亿枚，从而提升代币的稀缺性和价值：

### 🔄 销毁流程

1. **每周计算**：系统每周自动计算所有持币地址的总余额
2. **销毁公式**：销毁数量 = 持币总余额 × 1%（1/100）
3. **销毁执行**：从项目方的代币池地址执行销毁操作
4. **终止条件**：当代币总量 ≤ 1亿枚时，销毁机制自动停止

### 📈 销毁机制示意图

```
┌────────────────────────────────────────────────────────────┐
│                      每周销毁流程                          │
├───────────┬────────────────────────────────────────────────┤
│  时间点   │  操作内容                                      │
├───────────┼────────────────────────────────────────────────┤
│  第1天    │  统计所有持币地址和持币数量                    │
├───────────┼────────────────────────────────────────────────┤
│  第2天    │  计算销毁数量：持币总量 × 1%（1/100）         │
├───────────┼────────────────────────────────────────────────┤
│  第3天    │  执行销毁操作，更新总供应量                    │
├───────────┼────────────────────────────────────────────────┤
│  第4天    │  发布销毁报告，更新链上数据                    │
└───────────┴────────────────────────────────────────────────┘
```

### 📊 销毁效果预测

| 阶段 | 预期销毁量 | 剩余总量 |
|------|------------|----------|
| 初始 | 0 | 10,000,000,000 DUSD |
| 第1周 | 持币总量×1% | 约9,900,000,000 DUSD |
| 第2周 | 持币总量×1% | 约9,801,000,000 DUSD |
| ... | ... | ... |
| 最终 | 0 | 100,000,000 DUSD |

## 🎁 每周分发机制

为了激励长期持有者，DUSD 实施每周代币分发计划，确保持币者能够分享项目增长的收益：

### 🔄 分发流程

1. **分发总量**：每周固定从代币池取出10,000 DUSD
2. **分发规则**：根据持币地址的持币数量占比进行分发
3. **自动执行**：与销毁机制同时执行，每周一次
4. **无门槛参与**：所有持币地址均有资格参与分发，多持多得
5. **链上透明**：所有分发记录均在链上可查

### 📊 分发示例

| 持币地址 | 持币数量 | 占比 | 每周可获得 |
|----------|----------|------|------------|
| 地址A | 1,000,000 DUSD | 50% | 5,000 DUSD |
| 地址B | 500,000 DUSD | 25% | 2,500 DUSD |
| 地址C | 300,000 DUSD | 15% | 1,500 DUSD |
| 地址D | 200,000 DUSD | 10% | 1,000 DUSD |
| **总计** | **2,000,000 DUSD** | **100%** | **10,000 DUSD** |

## 🗺️ 项目路线图

### 📅 阶段1：项目启动 (2024 Q1)

- ✅ 完成智能合约开发和测试
- ✅ 部署至BSC测试网，进行全面测试
- ✅ 建立社交媒体账号，启动社区建设
- ✅ 完成项目文档编写

### 🚀 阶段2：主网部署与生态启动 (2024 Q2)

- 🚀 完成智能合约安全审计
- 🚀 部署至BSC主网
- 🚀 上线PancakeSwap等DEX
- 🚀 启动销毁机制和每周分发
- 🚀 开展社区推广活动

### 🌐 阶段3：生态扩张 (2024 Q3-Q4)

- 📈 上线主流CEX交易所
- 📈 开发DUSD专属钱包应用
- 📈 与DeFi项目集成（借贷、保险、NFT等）
- 📈 启动社区治理，引入治理代币
- 📈 开展全球推广活动

### 🏆 阶段4：全球应用 (2025)

- 🌍 扩展至其他区块链网络（ETH、Arbitrum等）
- 🌍 与传统金融机构合作，支持法币兑换
- 🌍 推出线下支付解决方案
- 🌍 实现1亿枚最终总量
- 🌍 成为全球前10大稳定币

## 🛠️ 快速开始

### 环境要求

- Node.js 16.x 或更高版本
- npm 或 yarn 包管理器
- Hardhat 开发框架
- MetaMask 钱包（配置BSC网络）
- Git 版本控制工具

### 安装依赖

```bash
# 克隆项目仓库
git clone <repository-url>
cd digital-coin

# 安装依赖包
npm install
```

### 编译合约

```bash
npx hardhat compile
```

### 运行测试

```bash
npx hardhat test
```

### 部署至测试网

```bash
# 配置环境变量（复制.env.example为.env并填写）
cp .env.example .env

# 部署至BSC测试网
npx hardhat run scripts/deploy.js --network bscTestnet
```

### 部署至主网

```bash
# 配置环境变量（确保包含正确的私钥和API密钥）
cp .env.example .env

# 部署至BSC主网
npx hardhat run scripts/deploy.js --network bsc
```

## 🔧 部署指南

### 1. 环境准备

1. 安装Node.js和npm
2. 安装Hardhat：`npm install -g hardhat`
3. 配置MetaMask钱包，添加BSC网络
4. 获取测试网BNB（用于测试网部署）
5. 准备主网BNB（用于主网部署）

### 2. 配置环境变量

创建 `.env` 文件，添加以下内容：

```env
# 私钥（用于部署合约，务必保密）
PRIVATE_KEY=your_private_key_here

# BSC主网RPC URL
BSC_MAINNET_URL=https://bsc-dataseed.binance.org/

# BSC测试网RPC URL
BSC_TESTNET_URL=https://data-seed-prebsc-1-s1.binance.org:8545/

# BscScan API Key（用于合约验证）
BSCSCAN_API_KEY=your_bscscan_api_key_here
```

### 3. 部署流程

1. **编译合约**：`npx hardhat compile`
2. **运行测试**：`npx hardhat test`
3. **部署至测试网**：`npx hardhat run scripts/deploy.js --network bscTestnet`
4. **测试网验证**：在测试网上测试合约功能
5. **部署至主网**：`npx hardhat run scripts/deploy.js --network bsc`
6. **主网验证**：在BscScan上验证合约

### 4. 合约验证

合约部署后，可通过以下命令验证：

```bash
# 验证BSC主网合约
npx hardhat verify --network bsc <contract-address>

# 验证BSC测试网合约
npx hardhat verify --network bscTestnet <contract-address>
```

## 🧪 测试

### 运行所有测试

```bash
npx hardhat test
```

### 运行特定测试文件

```bash
npx hardhat test test/DigitalCoin.test.js
```

### 生成测试覆盖率报告

```bash
npx hardhat coverage
```

## 🔒 安全考虑

### 智能合约安全

- ✅ 使用OpenZeppelin合约库，经过行业验证的安全实现
- ✅ 完整的测试用例，覆盖核心功能
- ✅ 支持紧急暂停机制，可手动停止销毁和分发
- ✅ 计划进行第三方安全审计（如CertiK、SlowMist）

### 钱包安全

- 🚨 永远不要分享你的私钥或助记词
- 🚨 建议使用硬件钱包（如Ledger、Trezor）存储大额DUSD
- 🚨 启用MetaMask的双重验证
- 🚨 定期备份钱包助记词

### 交易安全

- 🚨 确认交易地址的正确性，避免钓鱼攻击
- 🚨 注意Gas费用，避免设置过低导致交易失败
- 🚨 小金额测试后再进行大额交易

## 📚 文档结构

| 文档 | 说明 | 路径 |
|------|------|------|
| 项目说明 | 项目概述、亮点、技术规格等 | README.md |
| 路线图与运营机制 | 详细的项目路线图和运营机制 | docs/ROADMAP.md |
| 部署指南 | 完整的部署流程和步骤 | docs/DEPLOYMENT_GUIDE.md |
| 智能合约文档 | 合约接口和功能说明 | 待生成 |

## 🤝 社区与贡献

### 加入社区

- **Twitter**：@DigitalUSD_Official
- **Telegram**：https://t.me/DigitalUSD_Official
- **Discord**：待上线
- **GitHub**：https://github.com/your-username/digital-coin

### 贡献指南

1. Fork 项目仓库
2. 创建特性分支：`git checkout -b feature/AmazingFeature`
3. 提交更改：`git commit -m 'Add some AmazingFeature'`
4. 推送到分支：`git push origin feature/AmazingFeature`
5. 提交 Pull Request

## 📄 许可证

本项目采用 **MIT 许可证**，详见 [LICENSE](LICENSE) 文件。

## 📞 联系方式

- **项目方**：DigitalUSD Team
- **邮箱**：contact@digitalusd.io
- **官网**：https://digitalusd.io（待上线）
- **GitHub**：https://github.com/your-username/digital-coin

---

**DigitalUSD (DUSD)** - 下一代通缩型稳定币解决方案

© 2024 DigitalUSD Team. All rights reserved.

**免责声明**：本项目仅供学习和研究使用，不构成任何投资建议。加密货币投资存在风险，请谨慎决策。

