# Brainrot ($ROT)

Owner-mintable ERC-20 with a fixed 1,000,000,000 max supply cap.

## Layout

- `src/Brainrot.sol` - the token (ERC20 + Ownable + max-supply cap)
- `test/Brainrot.t.sol` - unit tests
- `script/Deploy.s.sol` - deploys and mints initial supply

## Setup

Install Foundry, then install dependencies:

```bash
forge install foundry-rs/forge-std --no-git
forge install OpenZeppelin/openzeppelin-contracts --no-git
```

## Build & test

```bash
forge build
forge test -vv
```

## Deploy

1. Copy `.env.example` to `.env` and fill in `PRIVATE_KEY` and an RPC URL.
2. Pick a network configured in `foundry.toml` (`base_sepolia`, `sepolia`, `base`).
3. Run:

```bash
source .env
forge script script/Deploy.s.sol:Deploy \
  --rpc-url base_sepolia \
  --broadcast \
  --verify
```

By default this mints **1,000,000 $ROT** to
`0x0C117eDb419488937676B1173862a6bF158812B1`.

Override with env vars:

```bash
MINT_RECIPIENT=0x... INITIAL_MINT_ROT=5000000 forge script ...
```

## Minting after deploy

From the owner wallet:

```bash
cast send <ROT_ADDRESS> \
  "mint(address,uint256)" \
  0x0C117eDb419488937676B1173862a6bF158812B1 \
  1000000000000000000000000 \
  --rpc-url base_sepolia \
  --private-key $PRIVATE_KEY
```

(`1000000000000000000000000` = 1,000,000 * 1e18)
