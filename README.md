# ERC721 Collection

A professionally designed ERC721 NFT collection contract built with Solidity and Foundry.

## Overview

ERC721 Collection is a limited-supply NFT smart contract that enables secure minting of non-fungible tokens with configurable metadata URIs. Built on the ERC721 standard using OpenZeppelin's battle-tested implementations.

## Features

- **ERC721 Standard**: Full compliance with the ERC721 token standard
- **Limited Supply**: Configurable total supply with mint-out protection
- **IPFS Integration**: Native support for decentralized metadata storage
- **Safe Minting**: Uses OpenZeppelin's `_safeMint` to prevent token loss
- **Event Logging**: Comprehensive event emissions for blockchain indexing
- **Custom Token URIs**: Dynamic URI generation for token metadata

## Requirements

- [Foundry](https://book.getfoundry.sh/) (Forge, Cast, Anvil)
- Solidity 0.8.24 or higher
- Git

## Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd erc721-collection
```

2. Install dependencies:
```bash
forge install
```

## Project Structure

```
erc721-collection/
├── src/
│   └── ERC721Collection.sol       # Main ERC721 contract
├── script/
│   └── DeployNFTCollection.sol    # Deployment script
├── test/
│   └── ERC721CollectionTest.t.sol # Test suite
├── lib/                            # External dependencies (OpenZeppelin, Forge Std)
├── foundry.toml                    # Foundry configuration
└── README.md
```

## Contract Overview

### ERC721Collection

Core contract for creating and managing an NFT collection.

**Constructor Parameters:**
- `name_`: Token name (e.g., "Blesses NFT")
- `symbol_`: Token symbol (e.g., "BLSNFT")
- `totalSupply_`: Maximum number of tokens that can be minted
- `baseUri_`: Base URI for token metadata (e.g., IPFS gateway)

**Key Functions:**
- `mint()`: Mint a new token to the caller's address
- `tokenURI(uint256 tokenId)`: Get the full metadata URI for a token
- `_baseURI()`: Internal function returning the base URI

**Events:**
- `MintNFT(address userAddress, uint256 tokenId)`: Emitted when a token is minted

## Usage

### Build

Compile the contracts:
```bash
forge build
```

### Test

Run the test suite:
```bash
forge test
```

### Gas Analysis

Generate gas snapshots:
```bash
forge snapshot
```

### Format

Format code according to Solidity style guide:
```bash
forge fmt
```

## Deployment

### Local Deployment (Anvil)

Start a local Ethereum node:
```bash
anvil
```

In another terminal, deploy the contract:
```bash
forge script script/DeployNFTCollection.sol \
  --rpc-url http://localhost:8545 \
  --private-key <your-private-key> \
  --broadcast
```

### Mainnet/Testnet Deployment

Deploy to a live network:
```bash
forge script script/DeployNFTCollection.sol \
  --rpc-url https://your-rpc-url \
  --private-key <your-private-key> \
  --broadcast \
  --verify \
  --etherscan-api-key <your-etherscan-key>
```

**Environment Variables:**
Create a `.env` file with:
```
PRIVATE_KEY=<your-private-key>
RPC_URL=<your-rpc-url>
ETHERSCAN_API_KEY=<your-etherscan-key>
```

## Minting

After deployment, users can mint NFTs:
```bash
cast send <contract-address> "mint()" \
  --rpc-url <rpc-url> \
  --private-key <private-key>
```

Check token URI:
```bash
cast call <contract-address> "tokenURI(uint256)" 0 \
  --rpc-url <rpc-url>
```

## Dependencies

- **OpenZeppelin Contracts**: Industry-standard contract implementations
- **Forge Std**: Foundry standard library for testing and scripting

## Security Considerations

- Uses OpenZeppelin's audited ERC721 implementation
- Implements supply limits to prevent over-minting
- Validates token ownership before URI queries
- Event logging for off-chain monitoring

## License

This project is licensed under the UNLICENSED license. See individual files for details.

## Tools & Resources

- [Foundry Book](https://book.getfoundry.sh/)
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/)
- [ERC721 Standard](https://eips.ethereum.org/EIPS/eip-721)
- [IPFS Gateway](https://ipfs.io/)

## Contributing

Contributions are welcome. Please ensure:
- Code passes `forge test`
- Code is formatted with `forge fmt`
- Gas optimizations are considered
- Comments document non-obvious logic

## Author

Sergio Garcia (@sergiogarciagasco)

---

Built with ❤️ using Foundry
