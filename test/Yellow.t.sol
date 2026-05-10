// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Yellow} from "../src/Yellow.sol";

contract YellowTest is Test {
    Yellow public yellow;

    function setUp() public {
        yellow = new Yellow(address(this));
    }

    function testMint() public {
        uint256 initialBalance = yellow.balanceOf(address(this));
        yellow.mint(address(this), 1000000);

        assertEq(yellow.balanceOf(address(this)), initialBalance + 1000000);
    }

    function testBurn() public {
        uint256 initialBalance = yellow.balanceOf(address(this));
        yellow.burn(4000000);

        assertEq(yellow.balanceOf(address(this)), initialBalance - 4000000);
    }

    function testPause() public {
        yellow.pause();
        vm.expectRevert();
        yellow.transfer(address(vm.addr(1)), 1000000);
    }

    function testUnpause() public {
        yellow.pause();
        yellow.unpause();
        yellow.transfer(address(vm.addr(2)), 1000000);
        assertEq(yellow.balanceOf(address(vm.addr(2))), 1000000);
    }

    function testOnlyOwner() public {
        vm.prank(address(vm.addr(1)));
        vm.expectRevert();
        yellow.pause();

        vm.prank(address(vm.addr(1)));
        vm.expectRevert();
        yellow.unpause();

        vm.prank(address(vm.addr(1)));
        vm.expectRevert();
        yellow.mint(address(vm.addr(1)), 1000000);
    }

    function testPermit() public {
        uint256 ownerPk = 1;

        address owner = vm.addr(ownerPk);
        address spender = vm.addr(2);

        uint256 value = 1_000_000;
        uint256 nonce = yellow.nonces(owner);
        uint256 deadline = block.timestamp + 1 hours;

        bytes32 structHash = keccak256(
            abi.encode(
                keccak256(
                    "Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline)"
                ),
                owner,
                spender,
                value,
                nonce,
                deadline
            )
        );

        bytes32 hash = keccak256(
            abi.encodePacked("\x19\x01", yellow.DOMAIN_SEPARATOR(), structHash)
        );

        (uint8 v, bytes32 r, bytes32 s) = vm.sign(ownerPk, hash);

        yellow.permit(owner, spender, value, deadline, v, r, s);

        assertEq(yellow.allowance(owner, spender), value);
    }
}
