// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PaymentContract_8a3b7c9 {
    address payable public owner;
    uint256 public totalBalance;

    event PaymentReceived(address indexed sender, uint256 amount);
    event FundsWithdrawn(address indexed recipient, uint256 amount);

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function to receive Ether
    function pay() public payable {
        require(msg.value > 0, "Payment must be greater than 0");
        
        totalBalance += msg.value;
        
        emit PaymentReceived(msg.sender, msg.value);
    }

    // Alternative payable function with the more common name
    receive() external payable {
        pay();
    }

    // Fallback function in case someone sends money to the contract directly
    fallback() external payable {
        pay();
    }

    // Function to withdraw funds - only owner can do this
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw funds");
        require(totalBalance > 0, "No funds available to withdraw");
        
        uint256 amount = totalBalance;
        totalBalance = 0;
        
        (bool success, ) = owner.call{value: amount}("");
        require(success, "Transfer failed");
        
        emit FundsWithdrawn(owner, amount);
    }

    // Function to check contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}