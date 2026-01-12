// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {MyToken} from "../src/MyToken.sol";

contract MyTokenTest is Test {
    MyToken public token;
    address public owner;
    address public user;

    function setUp() public {
        owner = address(this);
        user = address(0x1);
        
        // 初始发行 1000 代币
        token = new MyToken(1000 * 10**18);
    }

    function test_InitialSupply() public {
        assertEq(token.totalSupply(), 1000 * 10**18);
        assertEq(token.balanceOf(owner), 1000 * 10**18);
    }

    function test_Transfer() public {
        uint256 amount = 100 * 10**18;
        token.transfer(user, amount);
        
        assertEq(token.balanceOf(owner), 900 * 10**18);
        assertEq(token.balanceOf(user), amount);
    }

    function testFuzz_Transfer(uint256 amount) public {
        vm.assume(amount <= token.balanceOf(owner));
        token.transfer(user, amount);
        
        assertEq(token.balanceOf(owner), 1000 * 10**18 - amount);
        assertEq(token.balanceOf(user), amount);
    }
}