// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import "./MyToken.sol";
import "./MyNFT.sol";
import "./TokenToNFT.sol";
contract Factory {
    struct Project { address creator; address token; address nft; address sale; uint256 createdAt; }
    uint256 public projectCount;
    mapping(uint256=>Project) private _projects;
    mapping(address=>uint256[]) private _creatorProjects;
    event ProjectCreated(uint256 indexed projectId,address indexed creator,address token,address nft,address sale);
    function createProject(string calldata tokenName,string calldata tokenSymbol,uint256 initialSupply,
        string calldata collectionName,string calldata collectionSymbol,string calldata initialTokenURI,
        uint256 price,address treasury) external returns(uint256 projectId) {
        require(treasury!=address(0),"Invalid treasury");
        MyToken token=new MyToken(tokenName,tokenSymbol,initialSupply,msg.sender);
        MyNFT nft=new MyNFT(collectionName,collectionSymbol,initialTokenURI,msg.sender);
        TokenToNFT sale=new TokenToNFT(address(token),address(nft),price,treasury,msg.sender);
        nft.transferOwnership(address(sale));
        projectId=projectCount++;
        _projects[projectId]=Project(msg.sender,address(token),address(nft),address(sale),block.timestamp);
        _creatorProjects[msg.sender].push(projectId);
        emit ProjectCreated(projectId,msg.sender,address(token),address(nft),address(sale));
    }
    function getProject(uint256 id) external view returns(address creator,address token,address nft,address sale,uint256 createdAt) {
        require(id<projectCount,"Project not found"); Project memory p=_projects[id];
        return(p.creator,p.token,p.nft,p.sale,p.createdAt);
    }
    function getAllProjects() external view returns(Project[] memory result) {
        result=new Project[](projectCount);
        for(uint256 i;i<projectCount;i++) result[i]=_projects[i];
    }
    function getProjectsByCreator(address creator) external view returns(uint256[] memory) { return _creatorProjects[creator]; }
    function allNFTs() external view returns(address[] memory result) {
        result=new address[](projectCount);
        for(uint256 i;i<projectCount;i++) result[i]=_projects[i].nft;
    }
}