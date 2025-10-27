// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MyEventExample {
    // 定义事件
    event Deposit(address indexed user, uint amount, uint timestamp);
    event Withdrawal(address indexed user, uint amount, uint timestamp);
    event UserRegistered(address indexed user, string name, uint userId);

    uint public totalDeposits;
    uint public userCount;

    constructor() {
        totalDeposits = 0;
        userCount = 0;
    }

    // 存款函数并触发事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        totalDeposits += msg.value;
        
        // 触发存款事件
        emit Deposit(msg.sender, msg.value, block.timestamp);
    }

    // 取款函数并触发事件
    function withdraw(uint amount) public {
        require(amount > 0, "Withdrawal amount must be greater than 0");
        require(address(this).balance >= amount, "Insufficient balance");
        
        // 触发取款事件
        emit Withdrawal(msg.sender, amount, block.timestamp);
        
        payable(msg.sender).transfer(amount);
    }

    // 注册用户函数并触发事件
    function registerUser(string memory name) public {
        userCount++;
        
        // 触发用户注册事件
        emit UserRegistered(msg.sender, name, userCount);
    }

    // 获取合约余额
    function getBalance() public view returns (uint) {
        return address(this).balance;
    }
}