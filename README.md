# Liquid Staking Derivative Core

An expert-grade smart contract suite for building Liquid Staking solutions. This protocol unbinds the liquidity of staked assets, allowing users to participate in DeFi (lending, providing liquidity) while their underlying tokens continue to earn PoS (Proof of Stake) rewards.

## Overview
When a user deposits the base token, the contract mints an equivalent amount of "staked tokens" (stTokens). These tokens represent the user's share of the total staking pool, which grows over time as validator rewards are socialized across all holders.

### Key Features
* **Elastic Supply (Rebase) or Exchange Rate:** Configurable logic to reflect rewards either through increasing token balance or increasing share value.
* **Validator Delegation:** Logic to route deposited funds to whitelisted node operators.
* **Unstaking Queue:** A professional withdrawal flow that respects the underlying network's unbonding period.
* **Fee Management:** Automated protocol fee collection on earned rewards.

## Technical Stack
* **Language:** Solidity ^0.8.20
* **Standards:** ERC-20, Ownable2Step
* **License:** MIT

## Workflow
1. **Deposit:** User sends ETH/Native token to the contract.
2. **Mint:** Contract issues `stToken` to the user.
3. **Stake:** The protocol delegates accumulated funds to active validators.
4. **Reward:** Rewards are periodically added to the pool, increasing the value/amount of `stToken`.
5. **Withdraw:** User requests a withdrawal, enters a queue, and claims funds after the unbonding period.
