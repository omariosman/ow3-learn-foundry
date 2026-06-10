# Learn Foundry Course with [Omar Web3](https://omar-web3.com)

This repository houses code snippets and resources for the Foundry course presented by [Omar Web3](https://omar-web3.com)

Please contact us at:

- [Website](https://omar-web3.com) - Join Omar Web3 and enjoy blockchain development courses.
- [LinkedIn](https://www.linkedin.com/in/omariosman/) - Connect with me on LinkedIn
- [Customer Support](https://wa.me/+201038890189) - Contact our customer support team for any concerns.

---

## What is Foundry?

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

## Installation

Install Foundry using the official installer:

```shell
$ curl -L https://foundry.paradigm.xyz | bash
```

Then run the following to install the latest version:

```shell
$ foundryup
```

Verify the installation:

```shell
$ forge --version
$ cast --version
$ anvil --version
```

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil (Local Node)

```shell
$ anvil
```

### Deploy

```shell
$ forge script script/Vault.s.sol:VaultScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```
