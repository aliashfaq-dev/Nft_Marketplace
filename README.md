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

## Deploy
Deploy `Factory.sol` to Sepolia, configure its address in the app Settings or `.env`, and connect MetaMask to Sepolia (chain ID 11155111). Verify deployed contracts on Etherscan.

## Purchase flow
The buyer approves the sale contract to spend the ERC-20 payment token, then calls `buyNFT()`. The dashboard can read project contracts and submit purchases. Never commit private keys, seed phrases, or production secrets.
