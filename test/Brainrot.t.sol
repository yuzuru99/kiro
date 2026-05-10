// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Brainrot} from "../src/Brainrot.sol";

contract BrainrotTest is Test {
    Brainrot internal rot;
    address internal owner = address(0xBEEF);
    address internal recipient = 0x0C117eDb419488937676B1173862a6bF158812B1;
    address internal stranger = address(0xBAD);

    function setUp() public {
        rot = new Brainrot(owner);
    }

    function test_Metadata() public view {
        assertEq(rot.name(), "Brainrot");
        assertEq(rot.symbol(), "ROT");
        assertEq(rot.decimals(), 18);
        assertEq(rot.totalSupply(), 0);
        assertEq(rot.owner(), owner);
    }

    function test_OwnerCanMint() public {
        vm.prank(owner);
        rot.mint(recipient, 1_000_000 ether);
        assertEq(rot.balanceOf(recipient), 1_000_000 ether);
        assertEq(rot.totalSupply(), 1_000_000 ether);
    }

    function test_NonOwnerCannotMint() public {
        vm.prank(stranger);
        vm.expectRevert();
        rot.mint(recipient, 1 ether);
    }

    function test_CannotExceedMaxSupply() public {
        uint256 cap = rot.MAX_SUPPLY();
        vm.prank(owner);
        vm.expectRevert();
        rot.mint(recipient, cap + 1);
    }

    function test_CanMintUpToMaxSupply() public {
        uint256 cap = rot.MAX_SUPPLY();
        vm.prank(owner);
        rot.mint(recipient, cap);
        assertEq(rot.totalSupply(), cap);
    }
}
