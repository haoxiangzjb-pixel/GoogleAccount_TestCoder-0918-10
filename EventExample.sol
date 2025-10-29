// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 public value;
    string public message;

    constructor(uint256 _initialValue) {
        value = _initialValue;
        message = "Contract initialized";
        
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, _initialValue);
        emit LogMessage("Contract deployed", block.timestamp);
    }

    // 修改值的函数，会触发事件
    function setValue(uint256 _newValue) public {
        uint256 oldValue = value;
        value = _newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }

    // 模拟转账的函数
    function transferTo(address _to, uint256 _value) public {
        require(_to != address(0), "Invalid address");
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
    }

    // 记录消息的函数
    function logMessage(string memory _message) public {
        message = _message;
        
        // 触发LogMessage事件
        emit LogMessage(_message, block.timestamp);
    }
}