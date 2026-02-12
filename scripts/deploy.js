// We require the Hardhat Runtime Environment explicitly here. This is optional
// but useful for running the script in a standalone fashion through `node <script>`.//
// You can also run a script with `npx hardhat run <script>`. If you do that,
// Hardhat will compile your contracts, add the Hardhat Runtime Environment's
// members to the global scope, and execute the script.
const hre = require("hardhat");

async function main() {
  // Get the signer (deployer) information
  const [deployer] = await hre.ethers.getSigners();
  console.log("\n========================================");
  console.log("Deploying contract with the account:", deployer.address);
  console.log("Account balance:", (await deployer.getBalance()).toString());
  console.log("========================================\n");
  
  // Get the contract factory
  const DigitalCoin = await hre.ethers.getContractFactory("DigitalCoin");
  
  // Deploy the contract
  console.log("Deploying DigitalCoin contract...");
  const digitalCoin = await DigitalCoin.deploy();
  
  // Wait for the contract to be deployed
  await digitalCoin.deployed();
  
  console.log("✅ DigitalCoin deployed successfully!");
  console.log("Contract address:", digitalCoin.address);
  
  // Log contract details
  console.log("\n📊 Contract Details:");
  console.log("===================");
  console.log(`Name: ${await digitalCoin.name()}`);
  console.log(`Symbol: ${await digitalCoin.symbol()}`);
  console.log(`Total Supply: ${await digitalCoin.totalSupply()}`);
  console.log(`Initial Supply: ${await digitalCoin.INITIAL_SUPPLY()}`);
  console.log(`Final Supply: ${await digitalCoin.FINAL_SUPPLY()}`);
  console.log(`Weekly Distribution: ${await digitalCoin.WEEKLY_DISTRIBUTION()}`);
  console.log(`Burn Percentage: ${await digitalCoin.BURN_PERCENTAGE()}%`);
  
  // Important note for deployer
  console.log("\n📌 Important Note:");
  console.log("================");
  console.log(`All initial tokens have been minted to the deployer address: ${deployer.address}`);
  console.log("This is your developer address where you'll hold the majority of tokens.");
  console.log("Make sure this address is secure and backed up!");
  
  // Verify contract on BscScan (if deployed to mainnet or testnet)
  if (hre.network.name === "bsc" || hre.network.name === "bscTestnet") {
    console.log("\n🔍 Verifying contract on BscScan...");
    try {
      await digitalCoin.deployTransaction.wait(5);
      await hre.run("verify:verify", {
        address: digitalCoin.address,
        constructorArguments: [],
      });
      console.log("✅ Contract verified on BscScan!");
      console.log(`📋 Verification URL: https://${hre.network.name === "bsc" ? "www" : "testnet"}.bscscan.com/address/${digitalCoin.address}`);
    } catch (error) {
      console.log("⚠️ Error verifying contract:", error.message);
      console.log("🔗 Manual verification URL:");
      console.log(`https://${hre.network.name === "bsc" ? "www" : "testnet"}.bscscan.com/address/${digitalCoin.address}`);
      console.log("📝 Please verify the contract manually with the following information:");
      console.log("   - Contract Address: ", digitalCoin.address);
      console.log("   - Compiler Version: 0.8.17");
      console.log("   - Optimization: Enabled (200 runs)");
      console.log("   - Constructor Arguments: []");
    }
  }
  
  console.log("\n🚀 Deployment process completed!");
  console.log("📚 Next steps:");
  console.log("   1. Check your wallet for the initial token balance");
  console.log("   2. Test the contract functions on the block explorer");
  console.log("   3. Prepare for mainnet deployment (if applicable)");
  console.log("========================================\n");
}

// We recommend this pattern to be able to use async/await everywhere
// and properly handle errors.
main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
