// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Bank Contract that holds funds for users
contract VulnerableBank {
    // like key-value table
    // balances[msg.sender - address] --> fund in the bank
    mapping(address => uint256) public balances;

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) external {
        require(balances[msg.sender] >= amount, "Insufficient balance");

        // Vulnerable external call before state update
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");

	// disable arithmetic safety checks here
	// if not, Solidity (0.8+) internally checks for underflow (negative) and overflow.
	// underflow will interrup the attack, not prevent from reentrancy attack
        unchecked {
		balances[msg.sender] -= amount;
	}
    }

    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}