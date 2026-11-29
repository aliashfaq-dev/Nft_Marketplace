export const FACTORY_ABI=[
"function createProject(string tokenName,string tokenSymbol,uint256 initialSupply,string collectionName,string collectionSymbol,string initialTokenURI,uint256 price,address treasury) returns(uint256)",
"function projectCount() view returns(uint256)",
"function getProject(uint256) view returns(address creator,address token,address nft,address sale,uint256 createdAt)",
"function getAllProjects() view returns(tuple(address creator,address token,address nft,address sale,uint256 createdAt)[])",
"function getProjectsByCreator(address) view returns(uint256[])",
"event ProjectCreated(uint256 indexed projectId,address indexed creator,address token,address nft,address sale)"
];
export const TOKEN_ABI=["function name() view returns(string)","function symbol() view returns(string)","function totalSupply() view returns(uint256)","function balanceOf(address) view returns(uint256)","function mint(address,uint256)","function owner() view returns(address)"];
export const NFT_ABI=["function name() view returns(string)","function symbol() view returns(string)","function totalSupply() view returns(uint256)","function balanceOf(address) view returns(uint256)","function tokenURI(uint256) view returns(string)","function ownerOf(uint256) view returns(address)"];
export const SALE_ABI=["function paymentToken() view returns(address)","function price() view returns(uint256)","function treasury() view returns(address)","function totalSold() view returns(uint256)","function buyNFT()","function updatePrice(uint256)","function updateTreasury(address)","function updateTokenURI(string)"];