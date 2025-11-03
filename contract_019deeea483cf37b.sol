// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomContract {
    uint256 public myNumber;
    string public myString;
    address public admin;
    mapping(address => bool) public authorizedUsers;

    constructor(uint256 initialNumber, string memory initialString, address initialAdmin) {
        myNumber = initialNumber;
        myString = initialString;
        admin = initialAdmin;
        authorizedUsers[initialAdmin] = true;
    }

    function addAuthorizedUser(address user) public {
        require(msg.sender == admin, "Only admin can authorize users");
        authorizedUsers[user] = true;
    }

    function getContractInfo() public view returns (uint256, string memory, address) {
        return (myNumber, myString, admin);
    }
}