# Hardhat本地测试指南（无需测试BNB）

由于当前BSC测试网水龙头要求用户在主网上拥有至少0.002BNB，我们可以使用**Hardhat本地节点**来测试合约，完全无需任何真实或测试BNB。

## 什么是Hardhat本地节点？

Hardhat本地节点是一个运行在您计算机上的**模拟区块链网络**，用于：
- 开发和测试智能合约
- 无需真实或测试代币
- 无需网络连接
- 可以随时重置状态
- 交易确认速度极快（毫秒级）

## 本地测试步骤

### 步骤1：启动Hardhat本地节点

1. 打开一个终端窗口
2. 运行本地节点命令：
   ```bash
   npx hardhat node
   ```

3. 等待节点启动，您会看到：
   - 本地节点URL：http://127.0.0.1:8545/
   - 20个预配置的测试账户（每个账户有10000 ETH）
   - 每个账户的私钥

### 步骤2：配置MetaMask连接本地节点

1. 打开MetaMask
2. 点击顶部的网络名称，选择 **"添加网络"**
3. 输入本地节点配置：
   - 网络名称：`Hardhat Localhost`
   - 新RPC URL：`http://127.0.0.1:8545/`
   - 链ID：`31337`
   - 符号：`ETH`
   - 区块浏览器URL：留空
4. 点击 **"保存"** 按钮
5. 切换到Hardhat Localhost网络

### 步骤3：导入测试账户到MetaMask

1. 在MetaMask中，点击右上角的头像
2. 选择 **"导入账户"**
3. 复制Hardhat节点输出的第一个私钥（以`0x`开头）
4. 粘贴到MetaMask的私钥输入框
5. 点击 **"导入"** 按钮
6. 您会看到一个拥有10000 ETH的测试账户

### 步骤4：部署合约到本地节点

1. 打开另一个终端窗口（保持本地节点运行）
2. 运行部署命令：
   ```bash
   npx hardhat run scripts/deploy.js --network localhost
   ```

3. 等待部署完成，您会看到：
   - 部署账户地址
   - 账户余额
   - 合约地址
   - 初始代币铸造信息

### 步骤5：与本地合约交互

1. 复制部署输出的合约地址
2. 在MetaMask中，点击 **"添加代币"**
3. 选择 **"自定义代币"**
4. 粘贴您的合约地址
5. MetaMask会自动检测代币信息
6. 点击 **"下一步"** → **"添加代币"**
7. 您会在MetaMask中看到您的代币余额

### 步骤6：测试合约功能

1. 使用Hardhat控制台与合约交互：
   ```bash
   npx hardhat console --network localhost
   ```

2. 在控制台中，连接到已部署的合约：
   ```javascript
   // 替换为您的实际合约地址
   const contract = await ethers.getContractAt("DigitalCoin", "YOUR_CONTRACT_ADDRESS");
   
   // 调用合约函数
   const totalSupply = await contract.totalSupply();
   console.log("Total Supply:", totalSupply.toString());
   
   // 执行每周操作（burn + distribution）
   const tx = await contract.performWeeklyOperations();
   await tx.wait();
   ```

## 本地测试的优势

- ✅ **无需任何真实或测试代币**
- ✅ **无需网络连接**
- ✅ **交易确认速度极快**
- ✅ **可以随时重置节点状态**
- ✅ **适合频繁测试和调试**
- ✅ **完全控制测试环境**

## 本地节点命令

| 命令 | 功能 |
|------|------|
| `npx hardhat node` | 启动本地节点 |
| `npx hardhat run scripts/deploy.js --network localhost` | 部署到本地节点 |
| `npx hardhat console --network localhost` | 连接到本地节点控制台 |
| `npx hardhat test` | 运行测试套件 |

## 重置本地节点

如果您想重置本地节点状态：
1. 按 `Ctrl+C` 停止当前节点
2. 重新运行 `npx hardhat node` 命令
3. 节点会重置到初始状态，所有账户恢复为10000 ETH

## 下一步

1. 在本地节点上测试合约的所有功能
2. 确保合约逻辑正确
3. 修复发现的任何问题
4. 当您准备好部署到真实网络时，再获取测试BNB并部署到BSC测试网

## 从本地测试切换到测试网

1. 停止本地节点（按 `Ctrl+C`）
2. 在MetaMask中切换回 **"BNB Smart Chain Testnet"** 网络
3. 运行测试网部署命令：
   ```bash
   npx hardhat run scripts/deploy.js --network bscTestnet
   ```

祝您测试愉快！ 🚀