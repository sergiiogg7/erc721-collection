// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {ERC721Collection} from "../src/ERC721Collection.sol";
import {ERC721Holder} from "../lib/openzeppelin-contracts/contracts/token/ERC721/utils/ERC721Holder.sol";

contract ERC721CollectionTest is Test, ERC721Holder {
    ERC721Collection collection;
    address user;

    function setUp() public {
        collection = new ERC721Collection(
            "Test Collection",
            "TEST",
            5,
            "ipfs://test/"
        );
        user = address(0x1);
    }

    function testMint() public {
        vm.prank(user);
        collection.mint();
        assertEq(collection.balanceOf(user), 1);
    }

    function testTokenURI() public {
        vm.prank(user);
        collection.mint();
        string memory uri = collection.tokenURI(0);
        assertEq(uri, "ipfs://test/0.json");
    }

    function testMintExhaustsSupply() public {
        for (uint256 i = 0; i < 5; i++) {
            vm.prank(address(uint160(i + 1)));
            collection.mint();
        }

        vm.prank(address(0x99));
        vm.expectRevert("Sold out");
        collection.mint();
    }
}
