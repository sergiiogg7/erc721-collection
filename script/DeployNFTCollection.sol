// SPDX-License-Identifier: UNLICENSED

pragma solidity 0.8.24;

import {Script} from "forge-std/Script.sol";
import {ERC721Collection} from "../src/ERC721Collection.sol";

contract DeployNFTCollection is Script {
    function run() external returns (ERC721Collection) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        string memory name_ = "Blesses NFT";
        string memory symbol_ = "BLSNFT";
        uint256 totalSupply_ = 1;
        string memory baseUri_ = "ipfs://bafybeibidvjbmcx4dtbl4fxfihn2tudr6fhbxx2hgabzj54fesu6h7wwkm/";

        ERC721Collection nftCollection = new ERC721Collection(
            name_,
            symbol_,
            totalSupply_,
            baseUri_
        );

        return nftCollection;
    }
}