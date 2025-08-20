// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/SimpleNFT.sol";

contract SimpleNFTTest is Test {
    SimpleNFT public nft;
    address public user1 = address(0x1);
    address public user2 = address(0x2);
    address public owner = address(this);

    function setUp() public {
        nft = new SimpleNFT();
    }

    function test_InitialState() public {
        assertEq(nft.name(), "SimpleNFT");
        assertEq(nft.symbol(), "SNFT");
        assertEq(nft.MAX_SUPPLY(), 999);
        assertEq(nft.totalSupply(), 0);
        assertEq(nft.owner(), owner);
        assertTrue(bytes(nft.baseTokenURI()).length > 0);
    }

    function test_Mint() public {
        vm.prank(user1);
        nft.mint();
        
        assertEq(nft.totalSupply(), 1);
        assertEq(nft.ownerOf(1), user1);
        assertEq(nft.balanceOf(user1), 1);
    }

    function test_MultipleMints() public {
        vm.prank(user1);
        nft.mint();
        
        vm.prank(user2);
        nft.mint();
        
        assertEq(nft.totalSupply(), 2);
        assertEq(nft.ownerOf(1), user1);
        assertEq(nft.ownerOf(2), user2);
    }

    function test_TokenURI() public {
        vm.prank(user1);
        nft.mint();
        
        string memory expectedURI = "ipfs://bafkreid7msiyufvgilrlkt6244psudmaycbbzika2aq57kou3xha5u36pe";
        assertEq(nft.tokenURI(1), expectedURI);
    }

    function test_MaxSupplyReached() public {
        // Mint 999 tokens (max supply)
        for (uint i = 0; i < 999; i++) {
            vm.prank(address(uint160(i + 1)));
            nft.mint();
        }
        
        assertEq(nft.totalSupply(), 999);
        
        // Try to mint one more - should fail
        vm.prank(user1);
        vm.expectRevert("Max supply reached");
        nft.mint();
    }

    function test_SetBaseURI() public {
        string memory newURI = "ipfs://newHash";
        
        nft.setBaseURI(newURI);
        assertEq(nft.baseTokenURI(), newURI);
        
        // Mint a token to test new URI
        vm.prank(user1);
        nft.mint();
        assertEq(nft.tokenURI(1), newURI);
    }

    function test_SetBaseURIOnlyOwner() public {
        vm.prank(user1);
        vm.expectRevert();
        nft.setBaseURI("ipfs://newHash");
    }

    function test_FreeMint() public {
        uint256 balanceBefore = user1.balance;
        
        vm.prank(user1);
        nft.mint();
        
        uint256 balanceAfter = user1.balance;
        assertEq(balanceBefore, balanceAfter); // No ETH spent
    }
}