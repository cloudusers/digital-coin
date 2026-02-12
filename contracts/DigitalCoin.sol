// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract DigitalCoin is ERC20, Ownable {
    
    // Constants
    uint256 public constant INITIAL_SUPPLY = 10_000_000_000 * 10**18; // 10 billion tokens (18 decimals)
    uint256 public constant FINAL_SUPPLY = 100_000_000 * 10**18; // 100 million tokens (18 decimals)
    uint256 public constant WEEKLY_DISTRIBUTION = 10_000 * 10**18; // 10,000 tokens per week
    uint256 public constant WEEK_DURATION = 7 days; // 1 week in seconds
    uint256 public constant BURN_PERCENTAGE = 1; // Weekly burn percentage (1%)
    
    // State variables
    uint256 public lastOperationTime; // Last time weekly operation was performed
    bool public burnMechanismActive = true; // Whether burn mechanism is active
    mapping(address => bool) public isExcludedFromFees; // Addresses excluded from fees
    
    // Events
    event TokensBurned(uint256 amount, uint256 newTotalSupply, uint256 timestamp);
    event WeeklyDistribution(address[] recipients, uint256[] amounts, uint256 timestamp);
    event BurnMechanismStopped(uint256 finalSupply, uint256 timestamp);
    
    // Constructor with explicit owner assignment
    constructor() ERC20("DigitalUSD", "DUSD") Ownable() {
        _mint(owner(), INITIAL_SUPPLY); // Initial tokens minted to owner's wallet (token pool)
        lastOperationTime = block.timestamp;
    }
    
    // Perform weekly operations: burn and distribute
    function performWeeklyOperations() external onlyOwner {
        require(block.timestamp >= lastOperationTime + WEEK_DURATION, "Operations can only be performed once per week");
        require(balanceOf(owner()) >= WEEKLY_DISTRIBUTION, "Insufficient tokens in pool for weekly distribution");
        
        // Get all token holders (in production, use The Graph or BSC Scan API for accurate holder data)
        address[] memory holders = getActiveHolders();
        require(holders.length > 0, "No token holders found");
        
        // Calculate total holder balance
        uint256 totalHolderBalance = 0;
        for (uint256 i = 0; i < holders.length; i++) {
            totalHolderBalance += balanceOf(holders[i]);
        }
        require(totalHolderBalance > 0, "Total holder balance is zero");
        
        // 1. Burn tokens if burn mechanism is active and total supply > final supply
        if (burnMechanismActive && totalSupply() > FINAL_SUPPLY) {
            uint256 burnAmount = totalHolderBalance * BURN_PERCENTAGE / 100; // Burn 1% of total holder balance
            
            // Ensure we don't burn below final supply
            uint256 maxBurn = totalSupply() - FINAL_SUPPLY;
            if (burnAmount > maxBurn) {
                burnAmount = maxBurn;
            }
            
            if (burnAmount > 0) {
                _burn(owner(), burnAmount); // Burn from token pool
                emit TokensBurned(burnAmount, totalSupply(), block.timestamp);
                
                // Check if we've reached or exceeded final supply
                if (totalSupply() <= FINAL_SUPPLY) {
                    burnMechanismActive = false;
                    emit BurnMechanismStopped(totalSupply(), block.timestamp);
                }
            }
        }
        
        // 2. Distribute tokens to holders based on their balance
        uint256[] memory distributeAmounts = new uint256[](holders.length);
        uint256 totalDistributed = 0;
        
        for (uint256 i = 0; i < holders.length; i++) {
            uint256 holderBalance = balanceOf(holders[i]);
            uint256 amount = (holderBalance * WEEKLY_DISTRIBUTION) / totalHolderBalance;
            distributeAmounts[i] = amount;
            totalDistributed += amount;
        }
        
        // Distribute tokens from pool to holders
        for (uint256 i = 0; i < holders.length; i++) {
            if (distributeAmounts[i] > 0) {
                _transfer(owner(), holders[i], distributeAmounts[i]); // Transfer from token pool
            }
        }
        
        // Handle any remaining tokens (due to division)
        uint256 remaining = WEEKLY_DISTRIBUTION - totalDistributed;
        if (remaining > 0) {
            _transfer(owner(), holders[0], remaining); // Transfer remaining to first holder
            distributeAmounts[0] += remaining;
        }
        
        emit WeeklyDistribution(holders, distributeAmounts, block.timestamp);
        
        // Update last operation time
        lastOperationTime = block.timestamp;
    }
    
    // Get active token holders with balance > 0
    // Note: In production, this function should be replaced with data from The Graph or BSC Scan API
    // This implementation is optimized for on-chain use with a reasonable number of holders
    function getActiveHolders() public view returns (address[] memory) {
        // Create a temporary array to hold active holders
        address[] memory allHolders = getAllHolders();
        uint256 activeCount = 0;
        
        // First pass: count active holders
        for (uint256 i = 0; i < allHolders.length; i++) {
            if (balanceOf(allHolders[i]) > 0) {
                activeCount++;
            }
        }
        
        // Second pass: collect active holders
        address[] memory activeHolders = new address[](activeCount);
        uint256 activeIndex = 0;
        
        for (uint256 i = 0; i < allHolders.length; i++) {
            if (balanceOf(allHolders[i]) > 0) {
                activeHolders[activeIndex] = allHolders[i];
                activeIndex++;
            }
        }
        
        return activeHolders;
    }
    
    // Get all registered token holders
    // Note: This is a placeholder implementation
    // In production, use an off-chain indexer like The Graph or BSC Scan API
    function getAllHolders() public view returns (address[] memory) {
        // For demonstration purposes, we return a list including owner and some sample addresses
        // In production, replace this with actual holder data from off-chain sources
        address[] memory holders = new address[](1);
        holders[0] = owner();
        return holders;
    }
    

    
    // Override transfer function to support future fee implementation if needed
    function transfer(address to, uint256 amount) public override returns (bool) {
        return super.transfer(to, amount);
    }
    
    // Override transferFrom function to support future fee implementation if needed
    function transferFrom(address from, address to, uint256 amount) public override returns (bool) {
        return super.transferFrom(from, to, amount);
    }
    
    // Function to withdraw any accidentally sent tokens (including other ERC20 tokens)
    function withdrawERC20(address tokenAddress, uint256 amount) external onlyOwner {
        require(tokenAddress != address(this), "Cannot withdraw DigitalUSD from itself");
        IERC20(tokenAddress).transfer(owner(), amount);
    }
    
    // Function to withdraw native BNB if accidentally sent to contract
    function withdrawBNB() external onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "No BNB to withdraw");
        (bool success, ) = owner().call{value: balance}("");
        require(success, "BNB withdrawal failed");
    }
    
    // Receive function to accept BNB
    receive() external payable {}
}

