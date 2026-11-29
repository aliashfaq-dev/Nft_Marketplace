// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "../contracts/Factory.sol";
import "../contracts/MyToken.sol";
import "../contracts/MyNFT.sol";
import "../contracts/TokenToNFT.sol";

contract FactoryTest {
    Factory private factory;
    function setUp() public { factory = new Factory(); }

    function testCreateProjectDeploysAllContracts() public {
        factory.createProject("Test Token","TST",1_000 ether,"Test NFT","TNFT","ipfs://metadata/",2 ether,address(this));
        require(factory.projectCount()==1,"project count");
        (address creator,address token,address nft,address sale,uint256 createdAt)=factory.getProject(0);
        require(creator==address(this),"creator");
        require(token.code.length>0 && nft.code.length>0 && sale.code.length>0,"contracts deployed");
        require(createdAt>0,"timestamp");
        require(MyToken(token).balanceOf(address(this))==1_000 ether,"initial token supply");
        require(MyNFT(nft).owner()==sale,"sale owns NFT minter role");
    }

    function testBuyerCanApproveAndBuyNFT() public {
        factory.createProject("Pay Token","PAY",1_000 ether,"Paid NFT","PNFT","ipfs://metadata/",5 ether,address(0xBEEF));
        (,address tokenAddress,address nftAddress,address saleAddress,)=factory.getProject(0);
        MyToken token=MyToken(tokenAddress);
        TokenToNFT sale=TokenToNFT(saleAddress);
        token.approve(saleAddress,5 ether);
        uint256 mintedId=sale.buyNFT();
        require(mintedId==1,"first token id");
        require(MyNFT(nftAddress).ownerOf(mintedId)==address(this),"buyer owns NFT");
        require(sale.totalSold()==1,"sold counter");
        require(token.balanceOf(address(this))==995 ether,"buyer balance");
        require(token.balanceOf(address(0xBEEF))==5 ether,"treasury received payment");
    }

    function testCreatorIndexIsRecorded() public {
        factory.createProject("Index Token","IDX",10 ether,"Index NFT","INFT","ipfs://x",1 ether,address(this));
        uint256[] memory ids=factory.getProjectsByCreator(address(this));
        require(ids.length==1 && ids[0]==0,"creator index");
    }
}