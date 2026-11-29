# MintForge — Token & NFT Factory DApp

A full-stack DApp for deploying ERC-20 tokens, ERC-721 collections and token-powered NFT sales through one factory transaction.

## Stack
- Solidity 0.8.24, Foundry, OpenZeppelin Contracts 5.x
- React + Vite, ethers.js v6, MetaMask
- Sepolia-ready

## Contracts
- `MyToken.sol`: ERC-20 with initial supply and owner minting.
- `MyNFT.sol`: ERC-721 with sequential token IDs, owner-only minting and configurable base URI.
- `TokenToNFT.sol`: Safe ERC-20 payment, treasury routing, NFT minting and sale configuration.
- `Factory.sol`: deploys all three contracts, transfers NFT ownership to the sale contract, and indexes projects.

## Run the frontend
```bash
npm install
cp frontend/.env.example .env
npm run dev
```
Set `VITE_FACTORY_ADDRESS` to your deployed Factory address. Optional `VITE_RPC_URL` provides read-only access when no wallet is connected.

## Build and test contracts
Install Foundry and make OpenZeppelin Contracts available at `.deps/npm/@openzeppelin/contracts@5.6.1`, then run:
```bash
forge build
forge test -vv
```

## Deploy Factory to Sepolia

1. Install Foundry and ensure OpenZeppelin is available at the path configured in `foundry.toml`.
2. In Windows Command Prompt, from the repository root, install OpenZeppelin and create the expected dependency junction if it does not already exist:

```bat
npm install --no-save @openzeppelin/contracts@5.6.1
mkdir .deps\npm\@openzeppelin
mklink /J .deps\npm\@openzeppelin\contracts@5.6.1 node_modules\@openzeppelin\contracts
```

3. Create a local `.env` file in the repository root (it is git-ignored) with your Sepolia RPC URL and deployer private key:

```env
SEPOLIA_RPC_URL=https://ethereum-sepolia-rpc.publicnode.com
PRIVATE_KEY=YOUR_TEST_WALLET_PRIVATE_KEY
```

Use a dedicated test wallet funded only with Sepolia ETH. Never commit `.env` or share the private key.

4. Build and deploy from the repository root:

```bash
forge build
forge script script/Deploy.s.sol:DeployFactory --rpc-url "$SEPOLIA_RPC_URL" --private-key "$PRIVATE_KEY" --broadcast
```

In Windows Command Prompt, load the variables first with `set SEPOLIA_RPC_URL=...` and `set PRIVATE_KEY=...`, then run:

```bat
forge script script/Deploy.s.sol:DeployFactory --rpc-url %SEPOLIA_RPC_URL% --private-key %PRIVATE_KEY% --broadcast
```

5. Copy the newly deployed `Factory` contract address from the Forge deployment output. In MintForge, open Settings → Factory configuration, paste that address, and save. The wallet and app must be on Sepolia (chain ID 11155111).

The deploy script only deploys the Factory. Each project’s ERC-20, ERC-721 and sale contracts are deployed later when you use Create Project in the app.

## Purchase flow
The buyer approves the sale contract to spend the ERC-20 payment token, then calls `buyNFT()`. The dashboard can read project contracts and submit purchases. Never commit private keys, seed phrases, or production secrets.
