// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;
import "forge-std/Test.sol";
import "../src/Vault.sol";
contract ReentrancyAttacker {
    VulnerableVault public vault;
    uint256 public attackAmount;
    bool public reentrySucceeded;
    constructor(VulnerableVault _vault) {
        vault = _vault;
    }
    function attack() external payable {
        attackAmount = msg.value;
        vault.deposit{value: msg.value}();
        vault.withdraw(msg.value);
    }
    receive() external payable {
        (bool success, ) = address(vault).call(
            abi.encodeWithSignature(
                "withdraw(uint256)",
                attackAmount
            )
        );
        reentrySucceeded = success;
    }
}
contract ReentrancyTest is Test {
    function testReentrancyBlockedByCEI() public {
        VulnerableVault vault = new VulnerableVault();

        ReentrancyAttacker attacker =
            new ReentrancyAttacker(vault);
        vm.deal(address(this), 1 ether);
        attacker.attack{value: 1 ether}();
        assertEq(vault.balances(address(attacker)), 0);
        assertEq(address(vault).balance, 0);
        assertEq(address(attacker).balance, 1 ether);
        assertEq(attacker.reentrySucceeded(), false);
    }
}