// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MyContract {
    address public owner;
    uint256 public value;
    string public name;
    bool public isActive;

    constructor(address _owner, uint256 _value, string memory _name, bool _isActive) {
        owner = _owner;
        value = _value;
        name = _name;
        isActive = _isActive;
    }

    // Example function to demonstrate the initialized values
    function getValues() public view returns (address, uint256, string memory, bool) {
        return (owner, value, name, isActive);
    }
}