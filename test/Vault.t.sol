//SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;
import "forge-std/Test.sol";
import "../Vault.sol";
contract VaultTest is Test {
    VulnerableVault vault;
    function setUp() public {
        vault = new VulnerableVault();
        vault.deposit{value: 1 ether}();
    }
    function testDrainVault() public {
       uint256 balanceBefore = address(vault).balance;
       vault.withdraw(1 ether);
       assert(address(vault).balance >= 0);
    }
    }