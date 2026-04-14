// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimplePayable {
    address public owner;
    uint256 public balance;

    constructor() {
        owner = msg.sender;
    }

    /// @notice Payable function to receive Ether
    receive() external payable {
        balance += msg.value;
    }

    /// @notice Fallback function that is also payable
    fallback() external payable {
        balance += msg.value;
    }

    /// @notice Explicit payable function to deposit funds
    function deposit() external payable {
        require(msg.value > 0, "Must send some Ether");
        balance += msg.value;
    }

    /// @notice Withdraw all funds (only owner)
    function withdraw() external {
        require(msg.sender == owner, "Only owner can withdraw");
        require(balance > 0, "No funds to withdraw");

        uint256 amount = balance;
        balance = 0;

        (bool success, ) = payable(owner).call{value: amount}("");
        require(success, "Withdraw failed");
    }

    /// @notice Get contract balance
    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
