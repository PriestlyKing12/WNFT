//SPDX-License-Identifier : MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract WNFT is ERC721, Ownable {
    //Prepare storage for token increment counter for ID and for the token URI
    uint256 private _tokenId;
    string private _baseTokenURI;

    constructor (
        string memory initialName,
        string memory initialSymbol,
        string memory initialbaseURI
    )
    ERC721(initialName, initialSymbol) Ownable(msg.sender) {
        _baseTokenURI = initialbaseURI;}
    function _baseURI() internal view override returns(string memory){

        return _baseTokenURI;
        }
    

    function mintNFT (address recipient)
    public
    onlyOwner
    returns (uint256) {
        _tokenId++;
        uint256 newtokenId = _tokenId;
        _safeMint(recipient, newtokenId);

        return newtokenId;
    }


}
