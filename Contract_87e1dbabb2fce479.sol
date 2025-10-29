// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义多个事件
    event ValueChanged(address indexed author, uint256 oldValue, uint256 newValue);
    event NewUserRegistered(address indexed user, string name, uint256 registrationTime);
    event FundsDeposited(address indexed depositor, uint256 amount, uint256 totalBalance);
    event TransactionOccurred(address indexed from, address indexed to, uint256 value, string note);

    // 合约状态变量
    uint256 public currentValue;
    mapping(address => uint256) public userBalances;
    mapping(address => string) public userNames;

    constructor() {
        currentValue = 0;
    }

    // 更改值并触发ValueChanged事件
    function updateValue(uint256 _newValue) public {
        uint256 oldValue = currentValue;
        currentValue = _newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }

    // 注册新用户并触发NewUserRegistered事件
    function registerUser(string memory _name) public {
        userNames[msg.sender] = _name;
        
        // 触发NewUserRegistered事件
        emit NewUserRegistered(msg.sender, _name, block.timestamp);
    }

    // 存款并触发FundsDeposited事件
    function deposit(uint256 _amount) public {
        userBalances[msg.sender] += _amount;
        uint256 totalBalance = userBalances[msg.sender];
        
        // 触发FundsDeposited事件
        emit FundsDeposited(msg.sender, _amount, totalBalance);
    }

    // 执行交易并触发TransactionOccurred事件
    function makeTransaction(address _to, uint256 _value, string memory _note) public {
        require(userBalances[msg.sender] >= _value, "Insufficient balance");
        
        userBalances[msg.sender] -= _value;
        userBalances[_to] += _value;
        
        // 触发TransactionOccurred事件
        emit TransactionOccurred(msg.sender, _to, _value, _note);
    }

    // 获取当前值
    function getValue() public view returns (uint256) {
        return currentValue;
    }
}