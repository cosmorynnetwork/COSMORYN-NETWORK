# CMRToken — COSMORYN NETWORK (CMR)

## Deployed — Ethereum mainnet ✅

| Item | Value |
|---|---|
| Token contract | `0xCe6d10aFb5fE85143BD14bFC0622dc19CD02b93c` |
| Etherscan (verified) | https://etherscan.io/address/0xCe6d10aFb5fE85143BD14bFC0622dc19CD02b93c#code |
| Deploy transaction | `0xd486bd22897169673b0f11504e83e7572e8d3115a0d44ca979e51ae09f38f473` |
| Network | Ethereum mainnet (chainId 1) |
| Deployed | 2026-12-27 |
| Source verified | Yes — Etherscan |
| Initial recipient (TREASURY) | `0xab1958C51875E951899B74d4f7d01554e9b2c499` |
| Treasury after distribution | 0 CMR — full supply sent to the tokenomics wallets below |

## Token details

| Item | Value |
|---|---|
| Name | COSMORYN NETWORK |
| Symbol | CMR |
| Decimals | 18 |
| Total supply | 5,000,000,000 CMR (fixed, minted once in the constructor) |
| Standard | ERC-20 (OpenZeppelin), Solidity 0.8.24, MIT |
| Extras | ERC20Burnable (holder burn), EIP-2612 Permit (gasless approval), ERC20Votes (delegation + checkpoints) |
| Owner / admin | **None** — no owner, no privileged roles, no pause, no blacklist, no tax, no proxy |
| Minting after deploy | Impossible — supply can only go down (burn) |

Notes:
- The full 5B CMR is minted once to the constructor's `initialRecipient`
  (TREASURY). After distribution the treasury holds 0 and neither DEPLOYER
  nor TREASURY has any power over the token — there is no admin.
- `nonces(owner)` is one shared sequential signature nonce used by both
  EIP-2612 `permit` and ERC20Votes `delegateBySig`; using one advances the
  nonce and can invalidate a signature made for the other.
- Contract source: `CMRToken.sol`.

## Tokenomics distribution — 5,000,000,000 CMR

All 7 wallets are Safe multisigs on Ethereum mainnet (2-of-3, checked
2026-12-27). Distribution is complete — every wallet received its exact
allocation from TREASURY.

| Wallet | Multisig address | % | Amount (CMR) |
|---|---|---:|---:|
| Game Player Reward Pool | `0x995a87d7B3DeEabC881Cc295a5dF32355f545e20` | 30% | 1,500,000,000 |
| Staking Reward Pool | `0xFbA4502BF8C93FB011F5BB78f0458cc907d14e47` | 30% | 1,500,000,000 |
| Game Power | `0xa9391815C93E3dB43cC4844e45BB00F7A1B9f383` | 15% | 750,000,000 |
| Community Growth | `0x4165aeCD44063925666eF9F06D5d5981cc61cc5b` | 10% | 500,000,000 |
| Investors & Liquidity Provider | `0x1a35f311028Efa9DB06E823a0b52c8143749CDeD` | 8% | 400,000,000 |
| Developer Ecosystem & DAO | `0x9Aa6FB0cd2d4e78e2877adE41803E988809524C5` | 5% | 250,000,000 |
| Team & Advisors | `0x192d43a5448bD1BfA41Bb4209671b84FCd0B32bF` | 2% | 100,000,000 |
| **Total** |  | **100%** | **5,000,000,000** |
