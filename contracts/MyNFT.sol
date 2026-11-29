// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
contract MyNFT is ERC721, Ownable {
    uint256 private _nextTokenId = 1;
    string private _baseTokenURI;
    constructor(string memory name_, string memory symbol_, string memory initialURI_, address creator_)
        ERC721(name_, symbol_) Ownable(creator_) { _baseTokenURI = initialURI_; }
    function mint(address to) external onlyOwner returns (uint256 tokenId) {
        tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
    }
    function setBaseURI(string calldata uri_) external onlyOwner { _baseTokenURI = uri_; }
    function _baseURI() internal view override returns (string memory) { return _baseTokenURI; }
}