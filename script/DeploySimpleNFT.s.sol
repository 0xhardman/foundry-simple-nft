// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/SimpleNFT.sol";

contract DeploySimpleNFT is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        vm.startBroadcast(deployerPrivateKey);
        
        SimpleNFT nft = new SimpleNFT();
        
        console.log("SimpleNFT deployed to:", address(nft));
        console.log("Contract owner:", nft.owner());
        console.log("Max supply:", nft.MAX_SUPPLY());
        console.log("Initial base URI:", nft.baseTokenURI());
        
        vm.stopBroadcast();
    }
}