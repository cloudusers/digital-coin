# MetaMask配置BSC测试网详细指南

## 您的BNB Chain地址

您提供的地址 `0x0D83F23c2056d6Eaf20e4bF9f1448057131Cd5Da` 是您的**BNB Chain地址**，这个地址可以同时用于：
- BNB Chain主网（使用真实BNB）
- BNB Chain测试网（使用虚拟测试BNB）

## 最新版MetaMask添加BSC测试网步骤

### 方法1：通过MetaMask设置添加网络

1. **打开MetaMask扩展**
   - 点击浏览器右上角的MetaMask图标
   - 输入密码解锁钱包

2. **进入网络选择界面**
   - 点击MetaMask顶部的网络名称（默认为"以太坊主网"或您当前使用的网络）
   - 这会打开网络列表

3. **找到添加网络选项**
   - 向下滚动网络列表，找到并点击 **"添加网络"** 或 **"Add Network"**
   - 如果没有看到这个选项，点击 **"显示/隐藏已测试的网络"** 或类似选项

4. **手动输入BSC测试网配置**
   - 在"添加网络"页面，手动输入以下BSC测试网信息：

   | 配置项 | 数值 |
   |--------|------|
   | 网络名称 | `BNB Smart Chain Testnet` |
   | 新RPC URL | `https://data-seed-prebsc-1-s1.binance.org:8545/` |
   | 链ID | `97` |
   | 符号 | `tBNB` |
   | 区块浏览器URL | `https://testnet.bscscan.com/` |

5. **保存网络配置**
   - 点击页面底部的 **"保存"** 或 **"Save"** 按钮
   - MetaMask会自动切换到BNB Smart Chain Testnet

### 方法2：通过链列表自动添加

如果您看不到手动添加选项，可以通过以下方式添加：

1. **访问BNB Chain官方网站**
   - 打开：https://www.bnbchain.org/en/testnet
   - 向下滚动找到"Add BNB Smart Chain Testnet to MetaMask"
   - 点击"Add to MetaMask"按钮
   - 会自动弹出MetaMask，确认添加网络

### 方法3：通过网络ID快速切换

1. 点击MetaMask顶部的网络名称
2. 滚动到列表底部，点击 **"添加网络"**
3. 选择 **"手动添加网络"**
4. 输入上述BSC测试网配置

## 验证BSC测试网添加成功

添加完成后，您可以通过以下方式验证：

1. **检查网络名称**：MetaMask顶部应该显示 "BNB Smart Chain Testnet"
2. **查看账户余额**：初始余额为0 tBNB（需要从水龙头获取）
3. **检查地址**：您的地址仍然是 `0x0D83F23c2056d6Eaf20e4bF9f1448057131Cd5Da`

## 获取测试BNB

现在您可以使用以下水龙头获取测试BNB到您的地址：

### 1. Binance官方测试网水龙头

- 访问：https://testnet.bnbchain.org/faucet-smart
- 输入您的地址：`0x0D83F23c2056d6Eaf20e4bF9f1448057131Cd5Da`
- 点击 "Give me BNB"
- 等待几秒钟，测试BNB会自动到账
- 每个地址每天可以获取一次，每次0.5 tBNB

### 2. 其他测试网水龙头

- https://faucet.bnbchain.org/
- https://www.bnbchain.org/en/testnet-faucet

## 确认测试BNB到账

1. 在MetaMask中确保已切换到 "BNB Smart Chain Testnet"
2. 查看账户余额，应该显示0.5 tBNB（或您获取的金额）
3. 您可以在测试网区块浏览器中查看交易：
   - 访问：https://testnet.bscscan.com/
   - 粘贴您的地址：`0x0D83F23c2056d6Eaf20e4bF9f1448057131Cd5Da`
   - 查看交易记录，确认测试BNB已经到账

## 常见问题解决

### Q: 为什么我看不到"添加网络"选项？
A: 确保您使用的是最新版MetaMask，或者尝试以下方法：
- 点击MetaMask顶部的网络名称
- 向下滚动到底部，点击 **"显示/隐藏已测试的网络"**
- 刷新页面或重新加载MetaMask扩展

### Q: 添加网络后，为什么余额为0？
A: 测试网余额初始为0，需要从水龙头获取测试BNB

### Q: 水龙头提示"已达到每日限额"怎么办？
A: 等待24小时后再次尝试，或者使用其他水龙头

### Q: 如何切换回主网？
A: 点击MetaMask顶部的网络名称，选择 "BNB Chain" 或 "以太坊主网"

## 下一步

1. 成功添加BSC测试网后，获取测试BNB
2. 将您的MetaMask私钥添加到 `.env` 文件中
3. 部署合约到BSC测试网
4. 测试合约功能

祝您配置成功！ 🚀