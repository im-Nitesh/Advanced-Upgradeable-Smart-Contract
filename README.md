# 🔄 Advanced Upgradeable Token Protocol

A hands-on demo of how real-world blockchain protocols evolve safely using the **UUPS proxy pattern** — four token upgrades, one permanent address.

---

## Versions at a Glance

| Version | What's Added |
|---------|-------------|
| **V1** | ERC20 token, minting, access control, UUPS upgrade auth |
| **V2** | Pause/unpause, blacklisting, max wallet limit |
| **V3** | Transfer tax, treasury wallet, tax exemptions |
| **V4** | Token staking, reward calculation, claim rewards |

---

## Quick Start

```bash
# 1. Clone & install
git clone <repo-url>
cd advanced-upgradeable
npm install

# 2. Start local node
npx hardhat node

# 3. Deploy V1
npx hardhat run scripts/deploy.js --network localhost

# 4. Upgrade (copy proxy address from step 3 into each script first)
npx hardhat run scripts/upgradeV2.js --network localhost
npx hardhat run scripts/upgradeV3.js --network localhost
npx hardhat run scripts/upgradeV4.js --network localhost
```

---

## Project Structure

```
contracts/
├── TokenV1.sol       # Base ERC20 + UUPS
├── TokenV2.sol       # + Pause + Blacklist
├── TokenV3.sol       # + Tax + Treasury
└── TokenV4.sol       # + Staking + Rewards

scripts/
├── deploy.js         # Deploy proxy with V1
├── upgradeV2.js      # Upgrade to V2
├── upgradeV3.js      # Upgrade to V3
├── upgradeV4.js      # Upgrade to V4
└── interact.js       # Common interactions

test/
└── Token.test.js
```

---

## How It Works

```
Your App  →  [ Proxy (same address always) ]  →  delegatecall  →  [ Implementation V1/V2/V3/V4 ]
                    ↑ stores all state                                    ↑ holds logic only
```

Upgrading only swaps the implementation. Balances, staking state, and all user data stay untouched in the proxy.

---

## Roles

| Role | Purpose |
|------|---------|
| `DEFAULT_ADMIN_ROLE` | Full admin control |
| `MINTER_ROLE` | Mint new tokens |
| `PAUSER_ROLE` | Pause the protocol |
| `UPGRADER_ROLE` | Authorize upgrades |

---

## Golden Rules

** Always append new storage variables — never reorder:**
```solidity
uint256 public existingVar;
uint256 public newVar;      // safe — added at the end
```

** Reordering corrupts storage and breaks the protocol:**
```solidity
uint256 public newVar;      // inserted before existing — UNSAFE
uint256 public existingVar;
```

**Always call `reinitializer(n)` when adding new modules in an upgrade, and always interact with the proxy address — never the implementation directly.**

---

## Tech Stack

`Solidity 0.8.22` · `Hardhat` · `OpenZeppelin Upgradeable` · `UUPS Proxy`

---

## License

MIT