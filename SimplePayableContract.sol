// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimplePayableContract {
    address payable public owner;
    uint256 public totalBalance;

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function that allows the contract to receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        totalBalance += msg.value;
    }

    // Another payable function that sends Ether to the contract owner
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint256 amount = totalBalance;
        totalBalance = 0;
        owner.transfer(amount);
    }

    // Function to check the contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Fallback function to receive Ether
    fallback() external payable {
        totalBalance += msg.value;
    }

    // Receive function to handle direct Ether transfers
    receive() external payable {
        totalBalance += msg.value;
    }
}