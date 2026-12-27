# CMRToken — COSMORYN NETWORK (CMR)

Main contract only. This folder (`cmr-deploy`) is separate from the rest of
the project: it holds only `contracts/CMRToken.sol`, the deploy/verify
scripts, and its own `.env`. All wallets and keys the scripts need live in
that `.env` only — no wallet address or key is hardcoded in any script.

## Deployed — Ethereum mainnet ✅

| Item | Value |
|---|---|
| Token contract | `0xCe6d10aFb5fE85143BD14bFC0622dc19CD02b93c` |
| Etherscan (verified) | https://etherscan.io/address/0xCe6d10aFb5fE85143BD14bFC0622dc19CD02b93c#code |
| Deploy transaction | `0xd486bd22897169673b0f11504e83e7572e8d3115a0d44ca979e51ae09f38f473` |
| Network | Ethereum mainnet (chainId 1) |
| Deployed | 2026-12-27 |
| Source verified | Yes — Etherscan, retry after first request failed (indexing delay) |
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
- Contract source: `contracts/CMRToken.sol` (copied from the main project's
  `contracts/contracts/CMRToken.sol`).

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

## Scripts

```
npm install
npm run deploy          # asks mainnet or testnet first, then step by step
npm run verify:mainnet  # verify-only on Etherscan; never deploys or sends
```

`npm run deploy` flow — conditional, nothing happens without a `y`:
1. **First question: mainnet or testnet?** `1` = Ethereum mainnet
   (chainId 1, real ETH, etherscan.io; extra guard: type `MAINNET`),
   `2` = Sepolia testnet (chainId 11155111, sepolia.etherscan.io).
2. **Multisig check + balances before:** proves every tokenomics wallet is a
   real Safe on the chosen chain (contract code present, `getOwners()` /
   `getThreshold()` answer, threshold ≥ 2), prints owners, threshold,
   %/amount per wallet, and live ETH + CMR balances for DEPLOYER, TREASURY
   and all 7 wallets. On Sepolia the mainnet Safes have no code, so the
   script cross-checks them on mainnet (read-only) and asks before
   continuing the rehearsal; on mainnet any failure is a hard stop.
3. **Ask: deploy?** → deploys CMRToken (5B CMR to TREASURY), verifies
   source on Etherscan with `ETHERSCAN_API_KEY`, checks total supply = 5B,
   shows balances after deploy / before distribution.
4. **Ask: send tokenomics?** (lists exactly what is still pending) → sends
   the exact allocations above from TREASURY, shows final balances and
   expected-vs-actual per wallet. TREASURY ends at 0 CMR.

Resumable per network via `deployment-mainnet.json` /
`deployment-sepolia.json` — re-running never re-deploys or double-sends.
If Etherscan verification fails (e.g. sent before Etherscan indexed the
contract), just re-run or use `npm run verify:mainnet`.

## Env (`.env` in this folder only)

Copy `.env.example` to `.env` and fill the empty values. `.env` is
gitignored — never commit or share it. Keys are never printed.

- `ETH_MAINNET_RPC_URL` / `SEPOLIA_RPC_URL` — RPC for the chosen network.
- `ETHERSCAN_API_KEY` — Etherscan V2 key; verifies on both etherscan.io
  and sepolia.etherscan.io. (No separate BscScan key — this is Ethereum.)
- `DEPLOYER_PRIVATE_KEY` / `TREASURY_PRIVATE_KEY` — signing wallets.
  TREASURY is a normal wallet (the script sends from it instantly);
  neither has any use or power after distribution.
- 7 tokenomics multisig addresses: `GAME_PLAYER_REWARD_POOL_WALLET`,
  `STAKING_REWARD_POOL_WALLET`, `GAME_POWER_WALLET`,
  `COMMUNITY_GROWTH_WALLET`, `INVESTORS_LIQUIDITY_PROVIDER_WALLET`,
  `DEVELOPER_ECOSYSTEM_DAO_WALLET`, `TEAM_ADVISORS_WALLET`.
  The script reads addresses from `.env` only and stops if any is missing,
  invalid, or duplicated.

## Gas

DEPLOYER (deploy) and TREASURY (7 distribution transfers) both need ETH on
the chosen network: real ETH on mainnet, Sepolia ETH from a faucet on
testnet. The script prints live balances first and stops if either is 0.
