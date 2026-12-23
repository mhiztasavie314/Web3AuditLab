// SPDX-License-Identifier: MIT
pragma solidity >=0.8.13 <0.10.0;
import "forge-std/Test.sol";
import "../src/Vault.sol";
contract AccessControlTest is Test {
    VulnerableVault vault;
    function setUp() public {
        vault = new VulnerableVault();
    }
    function testNonOwnerCannotChangeOwnership() public {
        address attacker = address(0xDEAD);
        vm.prank(attacker);
        vm.expectRevert("Not the owner");
        vault.setOwner(attacker);
    }
    function testOwnerCanChangeOwnership() public {
        address newOwner = address(0xBEEF);
        vault.setOwner(newOwner);
        assertEq(vault.owner(), newOwner);  
    }
    }