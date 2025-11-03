// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 private value;
    
    constructor() {
        value = 0;
    }
    
    // 触发ValueChanged事件的函数
    function setValue(uint256 _newValue) public {
        uint256 oldValue = value;
        value = _newValue;
        
        // 触发事件
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }
    
    // 触发Transfer事件的函数
    function transferValue(address _to, uint256 _amount) public {
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _amount);
    }
    
    // 触发LogMessage事件的函数
    function logSomething(string memory _message) public {
        // 触发LogMessage事件
        emit LogMessage(_message, block.timestamp);
    }
    
    // 获取当前值的函数
    function getValue() public view returns (uint256) {
        return value;
    }
}