# BSC测试网配置指南

## 什么是测试网地址？

测试网地址（BSC Testnet URL）是连接到**BNB Smart Chain测试网络**的RPC端点URL。测试网络是用于开发和测试智能合约的环境，具有以下特点：

- ✅ **免费使用**：不需要真实的BNB，可以通过水龙头获取测试BNB
- ✅ **安全测试**：可以在不损失真实资金的情况下测试合约功能
- ✅ **模拟主网环境**：测试网的功能和主网基本一致，只是资金是虚拟的
- ✅ **适合开发阶段**：合约在测试网验证通过后，再部署到主网更安全

## 配置测试网地址

### 1. 环境变量配置

测试网地址通过`.env`文件中的`BSC_TESTNET_URL`环境变量配置：

1. 复制模板文件创建`.env`文件：
   ```bash
   cp .env.example .env
   ```

2. 在`.env`文件中配置测试网URL：
   ```bash
   # BSC Testnet RPC URL
   BSC_TESTNET_URL=https://data-seed-prebsc-1-s1.binance.org:8545/
   ```

3. 可选的测试网RPC URL：
   ```
   https://data-seed-prebsc-1-s1.binance.org:8545/
   https://data-seed-prebsc-1-s2.binance.org:8545/
   https://data-seed-prebsc-2-s1.binance.org:8545/
   https://data-seed-prebsc-2-s2.binance.org:8545/
   ```

### 2. Hardhat配置

在`hardhat.config.js`文件中，测试网配置已经预设：

```javascript
networks: {
  bscTestnet: {
    url: process.env.BSC_TESTNET_URL || 'https://data-seed-prebsc-1-s1.binance.org:8545/',
    accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
    gasPrice: 10000000000
  }
}
```

- 如果`.env`文件中没有配置`BSC_TESTNET_URL`，将使用默认URL
- `accounts`配置使用`.env`中的`PRIVATE_KEY`
- `gasPrice`设置为10 Gwei，适合测试网

## 获取测试BNB

部署和测试合约需要测试BNB支付gas费用，可以通过以下水龙头获取：

1. **Binance官方测试网水龙头**：
   - 访问：https://testnet.bnbchain.org/faucet-smart
   - 输入你的MetaMask地址（测试网）
   - 点击"Give me BNB"
   - 每个地址每天可以获取一次，每次0.5 BNB

2. **其他测试网水龙头**：
   - https://faucet.bnbchain.org/
   - https://www.bnbchain.org/en/testnet-faucet

## 测试网与主网的区别

| 特性 | 测试网 (BSC Testnet) | 主网 (BSC Mainnet) |
|------|----------------------|--------------------|
| 资金性质 | 虚拟测试币 | 真实BNB |
| 用途 | 开发和测试 | 生产环境 |
| 风险 | 无资金损失风险 | 有真实资金损失风险 |
| RPC URL | https://data-seed-prebsc-1-s1.binance.org:8545/ | https://bsc-dataseed.binance.org/ |
| 区块浏览器 | https://testnet.bscscan.com/ | https://bscscan.com/ |
| 水龙头可用 | ✅ | ❌ |

## 部署到测试网的步骤

1. **配置环境变量**：
   - 在`.env`文件中设置`PRIVATE_KEY`（你的MetaMask私钥）
   - 确保`BSC_TESTNET_URL`已配置

2. **获取测试BNB**：
   - 使用上述水龙头获取测试BNB到你的部署地址

3. **部署合约**：
   ```bash
   npx hardhat run scripts/deploy.js --network bscTestnet
   ```

4. **验证合约**：
   ```bash
   npx hardhat verify --network bscTestnet <CONTRACT_ADDRESS>
   ```

5. **测试合约功能**：
   - 在测试网区块浏览器（https://testnet.bscscan.com/）查看合约
   - 调用合约的`performWeeklyOperations()`函数测试burn和distribution功能

## 常见问题

### Q: 为什么需要测试网？
A: 测试网允许你在不损失真实资金的情况下测试合约功能，确保合约没有bug后再部署到主网。

### Q: 测试网的合约和主网的合约有什么区别？
A: 代码完全相同，但运行环境不同。测试网的合约不能在主网使用，需要重新部署。

### Q: 测试网的BNB能转到主网吗？
A: 不能，测试网的BNB是虚拟的，只能在测试网使用。

### Q: 如何查看测试网的交易？
A: 使用测试网区块浏览器：https://testnet.bscscan.com/，输入交易哈希或合约地址即可查看。

## 下一步

配置完测试网地址后，你可以：
1. 获取测试BNB
2. 部署合约到测试网
3. 测试合约功能
4. 验证合约
5. 准备部署到主网

祝你测试顺利！ 🚀