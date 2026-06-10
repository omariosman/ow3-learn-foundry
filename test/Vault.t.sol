// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

import {Test} from "forge-std/Test.sol";
import {Vault} from "../src/Vault.sol";

contract VaultTest is Test {
    Vault public vault;

    address user = makeAddr("user");

    // executes before each test function
    function setUp() public {
        vault = new Vault();
        vm.deal(user, 10 ether);
    }

    function test_Deposit() public {
        // Arrange

        // Act
        vm.prank(user);
        vault.deposit{value: 1 ether}();

        // Assert
        assertEq(vault.balances(user), 1 ether);
    }

    function test_Deposit_Revert_If_Zero_Amount() public {
        vm.expectRevert("Insufficient amount");
        vault.deposit();
    }

    function test_Withdraw() public {
        // deposit 2 ether
        uint256 depositAmount = 2 ether;
        uint256 withdrawAmount = 1 ether;

        vm.startPrank(user);
        vault.deposit{value: depositAmount}();

        uint256 balanceBefore = user.balance;
        vault.withdraw(withdrawAmount);
        uint256 balanceAfter = user.balance;

        vm.stopPrank();
        
        // check balance
        assertEq(vault.balances(user), depositAmount - withdrawAmount);

        // check user balance
        assertEq(balanceAfter, balanceBefore + withdrawAmount);
    }

    function test_Withdraw_Revert_If_Insufficient_Balance() public {
        // Deposit 1 ether
        vm.prank(user);
        vault.deposit{value: 1 ether}();

        vm.expectRevert("Insufficient balance");

        // Withdraw 2 ether
        vm.prank(user);
        vault.withdraw(2 ether);
    }
}
