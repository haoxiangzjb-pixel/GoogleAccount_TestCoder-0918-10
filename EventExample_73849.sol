// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event NewUserRegistered(address indexed user, string name);

    // 合约状态变量
    mapping(address => uint256) public balances;
    mapping(address => bool) public registeredUsers;

    constructor() {
        balances[msg.sender] = 1000;
    }

    // 触发Transfer事件的函数
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
    }

    // 触发LogMessage事件的函数
    function logAction(string memory _message) public {
        // 触发LogMessage事件
        emit LogMessage(_message, block.timestamp);
    }

    // 触发NewUserRegistered事件的函数
    function registerUser(string memory _name) public {
        require(!registeredUsers[msg.sender], "User already registered");
        
        registeredUsers[msg.sender] = true;
        
        // 触发NewUserRegistered事件
        emit NewUserRegistered(msg.sender, _name);
    }

    // 获取当前时间戳的辅助函数
    function getCurrentTime() public view returns (uint256) {
        return block.timestamp;
    }
}