// SPDX-License-Identifier: MIT
pragma solidity 0.8.33;

import "forge-std/Test.sol";
import "../src/ERC20Z.sol";

contract ERC20ZTest is Test {

    ERC20Z token;

    address owner;
    address user = makeAddr("user");

    function setUp() public {
        owner = address(this); // test contract is owner
        token = new ERC20Z("MyToken", "MTK");
    }

    // ✅ 1. Test initial supply minted to contract
    function testInitialSupply() public {
        uint256 balance = token.balanceOf(address(token));
        assertEq(balance, 10000000000);
    }

    // ✅ 2. Test owner can mint
    function testOwnerCanMint() public {
        token.mint(1000, user);

        uint256 balance = token.balanceOf(user);
        assertEq(balance, 1000);
    }

    // ✅ 3. Test non-owner cannot mint
    function testNonOwnerCannotMint() public {
        vm.prank(user);

        vm.expectRevert();
        token.mint(1000, user);
    }

    // ✅ 4. Test owner can burn from contract
    function testOwnerCanBurn() public {
        uint256 beforeBalance = token.balanceOf(address(token));

        token.burn(500);

        uint256 afterBalance = token.balanceOf(address(token));

        assertEq(afterBalance, beforeBalance - 500);
    }

    // ✅ 5. Test non-owner cannot burn
    function testNonOwnerCannotBurn() public {
        vm.prank(user);

        vm.expectRevert();
        token.burn(100);
    }

    // ✅ 6. Test transfer works
    function testTransfer() public {
        // First mint to contract owner
        token.mint(1000, address(this));

        // Transfer to user
        token.transfer(user, 500);

        assertEq(token.balanceOf(user), 500);
    }

    // ✅ 7. Test token metadata
    function testTokenDetails() public {
        assertEq(token.name(), "MyToken");
        assertEq(token.symbol(), "MTK");
    }
}