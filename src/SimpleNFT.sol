// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract SimpleNFT is ERC721, Ownable {
    uint256 public constant MAX_SUPPLY = 999;
    uint256 public currentTokenId;
    string public baseTokenURI;

    constructor() ERC721("SimpleNFT", "SNFT") Ownable(msg.sender) {
        baseTokenURI = "ipfs://bafkreid7msiyufvgilrlkt6244psudmaycbbzika2aq57kou3xha5u36pe";
    }

    function mint() public {
        require(currentTokenId < MAX_SUPPLY, "Max supply reached");

        currentTokenId++;
        _safeMint(msg.sender, currentTokenId);
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        _requireOwned(tokenId);
        return baseTokenURI;
    }

    function setBaseURI(string memory _newBaseURI) public onlyOwner {
        baseTokenURI = _newBaseURI;
    }

    function totalSupply() public view returns (uint256) {
        return currentTokenId;
    }
}
