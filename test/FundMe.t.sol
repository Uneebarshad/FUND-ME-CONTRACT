// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";

contract FundMeTest is Test {
    FundMe fundMe;

    address owner = makeAddr("owner");
    address user = makeAddr("user");

    function setUp() public {
        vm.prank(owner);
        fundMe = new FundMe();
        vm.deal(user, 10 ether);
    }

    function testOwnerIsCorrect() public view {
        assertEq(fundMe.owner(), owner);
    }

    function testFundWithHalfEther() public {
        vm.prank(user);
        fundMe.fund{value: 0.5 ether}();

        assertEq(fundMe.amountFunded(user), 0.5 ether);
        assertEq(fundMe.funders(0), user);
    }

    function testFundFailsWithLessThanHalfEther() public {
        vm.prank(user);
        vm.expectRevert("Minimum 0.5 ETH");
        fundMe.fund{value: 0.1 ether}();
    }

    function testOnlyOwnerCanWithdraw() public {
        vm.prank(user);
        fundMe.fund{value: 0.5 ether}();

        vm.prank(user);
        vm.expectRevert("Only owner can withdraw");
        fundMe.withdraw();
    }

    function testOwnerCanWithdraw() public {
        vm.prank(user);
        fundMe.fund{value: 0.5 ether}();

        uint256 ownerBalanceBefore = owner.balance;

        vm.prank(owner);
        fundMe.withdraw();

        assertEq(address(fundMe).balance, 0);
        assertEq(owner.balance, ownerBalanceBefore + 0.5 ether);
    }
}
