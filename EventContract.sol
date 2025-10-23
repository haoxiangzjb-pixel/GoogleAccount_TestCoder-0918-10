// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    
    // Example state variables
    mapping(address => uint256) public balances;
    mapping(address => mapping(address => uint256)) public allowances;
    
    constructor() {
        balances[msg.sender] = 1000;
    }
    
    // Function that triggers Transfer event
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // Trigger the Transfer event
        emit Transfer(msg.sender, _to, _value);
    }
    
    // Function that triggers Approval event
    function approve(address _spender, uint256 _value) public {
        allowances[msg.sender][_spender] = _value;
        
        // Trigger the Approval event
        emit Approval(msg.sender, _spender, _value);
    }
    
    // Function that triggers LogMessage event
    function logSomething(string memory _message) public {
        // Trigger the LogMessage event with current timestamp
        emit LogMessage(_message, block.timestamp);
    }
    
    // Function to demonstrate multiple events in one function
    function complexOperation(address _to, uint256 _value, string memory _log) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // Trigger multiple events
        emit Transfer(msg.sender, _to, _value);
        emit LogMessage(_log, block.timestamp);
    }
}