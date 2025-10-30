// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(
        address indexed sender,
        uint256 oldValue,
        uint256 newValue,
        string message
    );
    
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );
    
    uint256 public value;
    string public message;
    
    constructor(uint256 initialValue, string memory initialMessage) {
        value = initialValue;
        message = initialMessage;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue, string(abi.encodePacked("Initial value set to ", toString(initialValue))));
    }
    
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue, "Value updated");
    }
    
    function transferValue(address to, uint256 amount) public {
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount);
    }
    
    function setMessage(string memory newMessage) public {
        string memory oldMessage = message;
        message = newMessage;
        
        // 触发ValueChanged事件（用于消息更新）
        emit ValueChanged(msg.sender, 0, 0, string(abi.encodePacked("Message updated from '", oldMessage, "' to '", newMessage, "'")));
    }
    
    // 辅助函数：将uint转换为字符串
    function toString(uint256 value) internal pure returns(string memory) {
        if (value == 0) {
            return "0";
        }
        uint256 temp = value;
        uint256 digits;
        while (temp != 0) {
            digits++;
            temp /= 10;
        }
        bytes memory buffer = new bytes(digits);
        while (value != 0) {
            digits -= 1;
            buffer[digits] = bytes1(uint8(48 + uint256(value % 10)));
            value /= 10;
        }
        return string(buffer);
    }
}