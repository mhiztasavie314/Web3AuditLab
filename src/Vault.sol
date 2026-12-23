// SPDX-License-Identifier: MIT
pragma solidity >=0.8.13;
contract VulnerableVault {
    mapping(address => uint256) public balances;
    address public owner;
    constructor() {
        owner = msg.sender;
    }
    function deposit() public payable {
        balances[msg.sender] += msg.value;  
    }
function withdraw(uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance!");
        balances[msg.sender] -= _amount;
        (bool success, ) = msg.sender.call{value: _amount}("");
        require(success, "Transfer failed");
    }
    // This is the vulnerable function
    function setOwner(address _newOwner) public {
        require(msg.sender == owner, "Not the owner");
       require(_newOwner != address(0), "Invalid owner");
        owner = _newOwner;
    }
}