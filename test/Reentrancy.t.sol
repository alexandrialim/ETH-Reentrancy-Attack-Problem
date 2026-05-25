// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Foundry testing Structure
// setup() before every test
// then discover and execute test* (start with test)
//Report PASS/FAIL
import "forge-std/Test.sol";
import "../src/VulnerableBank.sol";
import "../src/Attacker.sol";

contract ReentrancyTest is Test {
    VulnerableBank public bank;
    Attacker public attacker;

    address public victimUser = address(1);
    address public attackerUser = address(2);

    function setUp() public {
        // Deploy vulnerable bank
        bank = new VulnerableBank();

        // Give users ETH
	// Foundry teting cheatcode: give ETH to these accounts
        vm.deal(victimUser, 10 ether);
        vm.deal(attackerUser, 5 ether);

        // Victim deposits 10 ETH
	// Foundry cheatcode: pretend the NEXT transaction comes from victimUser
        vm.prank(victimUser);
        bank.deposit{value: 10 ether}();

        // Deploy attacker contract
        vm.prank(attackerUser);
        attacker = new Attacker(address(bank));
    }

    function testReentrancyAttack() public {
        console.log("================ BEFORE ATTACK ================");
        console.log("Bank balance:", address(bank).balance / 1 ether, "ETH");
        console.log("Attacker contract balance:", address(attacker).balance / 1 ether, "ETH");

        // Launch attack
        vm.prank(attackerUser);
        attacker.attack{value: 1 ether}();

        console.log("================ AFTER ATTACK ================");
        console.log("Bank balance:", address(bank).balance / 1 ether, "ETH");
        console.log("Attacker contract balance:", address(attacker).balance / 1 ether, "ETH");

        // Verify victim drained
        assertEq(address(bank).balance, 0);

        // Verify attacker stole funds
        assertGt(address(attacker).balance, 10 ether);
    }
}