# COSMORYN NETWORK (CMR)

CMR is the fixed-supply ERC-20 token of the COSMORYN NETWORK ecosystem.

## Token facts

| Property | Value |
|---|---|
| Name | COSMORYN NETWORK |
| Symbol | CMR |
| Decimals | 18 |
| Total supply | 5,000,000,000 CMR (fixed, minted once at deployment) |
| Standard | ERC-20 |
| License | MIT |
| Solidity | 0.8.24 |

## Design principles

CMR is built to be simple, transparent, and trust-minimized:

- **Fixed supply** — the entire 5 billion CMR is minted once, in the constructor, to the initial recipient. There is no mint function after deployment; supply can never increase.
- **No owner, no admin** — the contract has no owner, no privileged roles, and no admin keys. Nobody can change its rules after deployment.
- **No pause, no blacklist, no freeze** — transfers cannot be blocked, paused, or reversed by anyone.
- **No proxy, no upgradeability** — the deployed bytecode is final. What you verify on-chain is what runs forever.
- **Free transfers** — CMR moves wallet-to-wallet like any standard ERC-20, with no transfer tax or fees taken by the contract.

## Features

Built on audited OpenZeppelin Contracts components:

- **ERC-20** — standard transfers, approvals, and allowances.
- **Burnable** — any holder may voluntarily burn their own CMR, permanently reducing total supply.
- **EIP-2612 Permit** — gasless approvals via off-chain signatures, so users can approve spending without a separate on-chain transaction.
- **ERC20Votes** — vote delegation and checkpointing, enabling governance participation based on CMR holdings.

## Supply and distribution

Total supply is capped at **5,000,000,000 CMR** by the `MAX_SUPPLY` constant in the contract. The full supply is minted to a single initial recipient address at deployment, from which ecosystem distribution (staking rewards, liquidity, treasury, and community programs) is managed by separate, publicly disclosed contracts and wallets — never by changing this token contract.

Because holders can burn, circulating supply can only stay the same or decrease over time.

## Verification

The contract source is a single, self-contained file (`CMRToken.sol`) using OpenZeppelin Contracts. Anyone can verify on a block explorer that:

1. `totalSupply()` equals 5,000,000,000 × 10¹⁸ at deployment (less any burned amount).
2. There are no owner/admin functions in the ABI.
3. There is no proxy contract in front of the token.

## Disclaimer

CMR is a utility token for use within the COSMORYN NETWORK ecosystem. This document describes the token contract's technical properties only and is not financial advice, an offer, or a solicitation to buy or sell any asset. Always verify the official contract address through COSMORYN NETWORK's official channels before interacting with any token claiming to be CMR.
