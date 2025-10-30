// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomContract {
    address public admin;
    uint256 public totalSupply;
    string public symbol;
    uint8 public decimals;

    constructor(address _admin, uint256 _totalSupply, string memory _symbol, uint8 _decimals) {
        admin = _admin;
        totalSupply = _totalSupply;
        symbol = _symbol;
        decimals = _decimals;
    }

    function getSymbol() public view returns (string memory) {
        return symbol;
    }
}