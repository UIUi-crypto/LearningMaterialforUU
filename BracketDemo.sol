// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title BracketDemo
 * @notice 这是一个教学合约，演示 Solidity 中三种括号的使用：()、{}、[]
 */
contract BracketDemo {

    // ====== 状态变量 ======
    uint[] public numbers;                // [] 定义一个动态数组
    mapping(address => uint) public bids; // [] 用于通过键访问值

    struct Person {
        string name;
        uint age;
    }
    Person public examplePerson;

    // ====== 构造函数 (使用 ()) ======
    constructor(string memory _name, uint _age) {
        // {} 包含构造函数体
        examplePerson = Person({
            name: _name,  // {} 结构体初始化语法
            age: _age
        });
    }

    // ====== 函数定义与调用 (使用 ()) ======
    function addNumber(uint num) external {
        // () 定义参数
        numbers.push(num); // [] 在数组尾部添加一个元素
    }

    function getNumber(uint index) external view returns (uint) {
        // [] 通过索引读取数组元素
        return numbers[index];
    }

    // ====== if 语句 (使用 {}) ======
    function placeBid(uint amount) external {
        require(amount > 0, "Amount must be greater than 0");
        
        if (bids[msg.sender] == 0) {
            // {} 包含 if 语句的执行代码块
            bids[msg.sender] = amount;
        } else {
            // {} 包含 else 的执行逻辑
            bids[msg.sender] += amount;
        }
    }

    // ====== for 循环 (使用 {}) ======
    function sumNumbers() external view returns (uint total) {
        // for 循环里 {} 包含循环体
        for (uint i = 0; i < numbers.length; i++) {
            total += numbers[i]; // [] 获取每个数组元素
        }
        return total;
    }

    // ====== 类型转换 (使用 ()) ======
    function getSenderAsUint() external view returns (uint) {
        // () 做类型转换，把 address 转为 uint160
        return uint160(msg.sender);
    }
}
