# FundMe Contract

A simple Solidity contract where anyone can fund at least 0.5 ETH,
and only the owner can withdraw the funds.

## How it works

- `fund()` — send at least 0.5 ETH to fund the contract
- `withdraw()` — only the owner can withdraw all the ETH
- `amountFunded` — record of how much each address funded
- `funders` — list of all funders
- `receive()` — sending ETH directly to the contract also calls `fund()`

## Built with

Foundry (Forge) for compiling and testing.

## Run the tests

```bash
forge install foundry-rs/forge-std
forge test
```
