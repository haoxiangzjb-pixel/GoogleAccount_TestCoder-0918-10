// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint value);
    event LogMessage(string message, uint timestamp);

    uint public value;

    constructor(uint initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    // 函数用于更改值并触发事件
    function setValue(uint newValue) public {
        uint oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    // 函数用于模拟转账并触发事件
    function transfer(address to, uint amount) public {
        // 这里只是模拟，实际转账逻辑会更复杂
        emit Transfer(msg.sender, to, amount);
    }

    // 函数用于记录日志事件
    function logMessage(string memory message) public {
        emit LogMessage(message, block.timestamp);
    }
}