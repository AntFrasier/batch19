
//SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;
import "@openzeppelin/contracts/access/Ownable.sol";
import "./BatchRegistry.sol";
contract CheckIn is Ownable {

    BatchRegistry public batchRegistry;
   address payable public  batchAddress = payable(0xbf049d6383C8EB433C2DC79512A1E7a8925692AB);
    constructor(address initialOwner) Ownable(initialOwner) {
        batchRegistry = BatchRegistry(batchAddress);
    }

    function checkIn() public onlyOwner {
        batchRegistry.checkIn();
    }
}