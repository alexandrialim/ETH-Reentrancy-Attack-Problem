# Reentrancy Attack Lab

## Objective

This lab demonstrates a classic smart contract vulnerability called a reentrancy attack.

Students will:

1. Run a vulnerable smart contract
2. Launch a reentrancy attack
3. Observe the recursive withdrawal behavior
4. Analyze balances before and after attack
5. Fix the vulnerability
6. Verify the attack no longer works

---

# Part 1 — Install Foundry

Mac/Linux:

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup