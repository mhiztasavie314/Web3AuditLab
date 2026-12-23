// SPDX-License-Identifier: MIT
pragma solidity >=0.8.13 <0.10.0;
import "forge-std/Test.sol";
import "../src/Vault.sol";
contract VaultTest is Test {
    VulnerableVault vault;
    receive() external payable {}

    function setUp() public {
        vault = new VulnerableVault();
        vm.deal(address(this), 1 ether);
        vault.deposit{value: 1 ether}();
    }

    function testWithdraw() public {
        uint256 balanceBefore = address(this).balance;
        vault.withdraw(1 ether);
        assertEq(address(vault).balance, 0);
        assertEq(address(this).balance, balanceBefore + 1 ether);
        assertEq(vault.balances(address(this)), 0);
    }
}