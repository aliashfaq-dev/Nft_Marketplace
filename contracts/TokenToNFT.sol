// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
interface IMintableNFT { function mint(address to) external returns (uint256); function setBaseURI(string calldata uri_) external; }
contract TokenToNFT is Ownable {
    using SafeERC20 for IERC20;
    IERC20 public immutable paymentToken;
    IMintableNFT public immutable nft;
    uint256 public price;
    address public treasury;
    uint256 public totalSold;
    event NFTPurchased(address indexed buyer,uint256 indexed tokenId,uint256 price);
    event PriceUpdated(uint256 price);
    event TreasuryUpdated(address treasury);
    constructor(address token_,address nft_,uint256 price_,address treasury_,address owner_)
        Ownable(owner_) {
        require(token_!=address(0)&&nft_!=address(0)&&treasury_!=address(0),"Zero address");
        paymentToken=IERC20(token_); nft=IMintableNFT(nft_); price=price_; treasury=treasury_;
    }
    function buyNFT() external returns(uint256 tokenId) {
        require(price>0,"Sale inactive");
        paymentToken.safeTransferFrom(msg.sender,treasury,price);
        tokenId=nft.mint(msg.sender);
        totalSold++;
        emit NFTPurchased(msg.sender,tokenId,price);
    }
    function updatePrice(uint256 newPrice) external onlyOwner { price=newPrice; emit PriceUpdated(newPrice); }
    function updateTreasury(address newTreasury) external onlyOwner { require(newTreasury!=address(0),"Zero address"); treasury=newTreasury; emit TreasuryUpdated(newTreasury); }
    function updateTokenURI(string calldata uri_) external onlyOwner { nft.setBaseURI(uri_); }
}