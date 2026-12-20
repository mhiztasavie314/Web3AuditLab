// SPDX-License-Identifier: MIT
pragma solidity ^0.9.0;
import "forge-std/Test.sol";
import "./Vault.sol";
contract AccessControlTest is Test {
    VulnerableVault vault;
    function setUp() public {
        vault = new VulnerableVault();
    }
    function testChangeOwnership() public {
        address attacker = address(0xDEAD);
        // Switch the caller to the attacker
        vm.prank(attacker);
        // The attacker calls the function they shouldn't have access to
        vault.setOwner(attacker);
        // Assert that the ownership was stolen
        assertEq(vault.owner(), attacker);
    }
}
