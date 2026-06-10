// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract Vault is ERC20 {
    // balances mapping
    mapping(address => uint256) public balances;

    // function deposit
    function deposit() external payable {
        // check value > 0
        require(msg.value > 0, "Insufficient amount");

        // increment user balance in mapping
        balances[msg.sender] += msg.value;
    }

    // function withdraw
    function withdraw(uint256 amount) external {
        // check balance > amount
        require(balances[msg.sender] >= amount, "Insufficient balance");

        // decrement amount from balance
        balances[msg.sender] -= amount;

        // send money to user
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Withdraw failed");
    }

    function getBalance() external view returns(uint256) {
        return balances[msg.sender];
    }
}