// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable2Step.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

/**
 * @title LiquidStaking
 * @dev Professional Liquid Staking Derivative (LSD) contract.
 */
contract LiquidStaking is ERC20, Ownable2Step, ReentrancyGuard {
    
    uint256 public totalPooledEther;
    
    event Submitted(address indexed sender, uint256 amount, uint256 shares);
    event RewardsMinted(uint256 amount);

    constructor() ERC20("Staked Ether", "stETH") Ownable(msg.sender) {}

    /**
     * @dev Users deposit native tokens to receive liquid stTokens.
     * Logic based on an exchange rate of (Total Assets / Total Supply).
     */
    function deposit() external payable nonReentrant {
        require(msg.value > 0, "Cannot deposit 0");

        uint256 sharesToMint;
        if (totalSupply() == 0) {
            sharesToMint = msg.value;
        } else {
            sharesToMint = (msg.value * totalSupply()) / totalPooledEther;
        }

        totalPooledEther += msg.value;
        _mint(msg.sender, sharesToMint);

        emit Submitted(msg.sender, msg.value, sharesToMint);
    }

    /**
     * @dev Simulates the addition of rewards from validator operations.
     * In production, this would be called by an Oracle or specialized bridge.
     */
    function distributeRewards(uint256 _rewardAmount) external onlyOwner {
        require(_rewardAmount > 0, "Rewards must be > 0");
        totalPooledEther += _rewardAmount;
        
        emit RewardsMinted(_rewardAmount);
    }

    /**
     * @dev Returns the amount of underlying assets for a given amount of shares.
     */
    function getPooledEthByShares(uint256 _shares) public view returns (uint256) {
        if (totalSupply() == 0) return 0;
        return (_shares * totalPooledEther) / totalSupply();
    }

    // Additional logic for withdrawal queues and validator delegation would go here.
    
    receive() external payable {
        this.deposit();
    }
}
