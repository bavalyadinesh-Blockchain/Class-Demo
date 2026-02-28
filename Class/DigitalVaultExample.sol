*Final Assignment 2 – Digital Vault Contract*
🎯 Contract Name: DigitalVault
You are building a small blockchain-based secure vault system.
🔹 1️⃣ User Section (String + Comparison)
string public ownerName
Function setOwnerName(string memory _name)
Function verifyOwner(string memory _name)
→ Return true if name matches (use keccak256)

🔹 2️⃣ Vault Balance (uint)
uint public vaultBalance
Function deposit(uint amount)
→ Increase vault balance
Function withdraw(uint amount)
→ Reduce balance (check balance before withdrawing using require())

🔹 3️⃣ Vault Status (bool)
bool public isVaultOpen
Constructor sets vault to true
Function openVault()
Function closeVault()

⚠ Condition:

Deposit & Withdraw should only work if vault is open.
Use require(isVaultOpen, "Vault is closed");

🔹 4️⃣ Transaction Tracking (int)

int public netTransaction
Rules:
Deposit → add positive value
Withdraw → subtract value
This can go negative if withdrawals exceed deposits.

🔹 5️⃣ Secret Data Storage (bytes)
bytes public secretCode
Function setSecret(string memory _code)
Function getSecretLength()
Function getSecretByte(uint index)
→ Validate index before returning


// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DigitalVault {

    // User Section
    string public ownerName;

    function setOwnerName(string memory _name) public {
        ownerName = _name;
    }

    function verifyOwner(string memory _name) public view returns (bool) {
        return keccak256(bytes(ownerName)) == keccak256(bytes(_name));
    }

    // Vault Balance (uint)
    uint public vaultBalance;

    function deposit(uint amount) public {
        require(isVaultOpen, "Vault is closed");
        vaultBalance += amount;
        netTransaction += int(amount);
    }

    function withdraw(uint amount) public {
        require(isVaultOpen, "Vault is closed");
        require(amount <= vaultBalance, "Insufficient balance");
        vaultBalance -= amount;
        netTransaction -= int(amount);
    }

    // Vault Status (bool)
    bool public isVaultOpen;

    constructor() {
        isVaultOpen = true;
    }

    function openVault() public {
        isVaultOpen = true;
    }

    function closeVault() public {
        isVaultOpen = false;
    }

    // Transaction Tracking (int)
    int public netTransaction;

    //  Secret Data Storage (bytes)
    bytes public secretCode;

    function setSecret(string memory _code) public {
        secretCode = bytes(_code);
    }

    function getSecretLength() public view returns (uint) {
        return secretCode.length;
    }

    function getSecretByte(uint index) public view returns (bytes1) {
        require(index < secretCode.length, "Index out of range");
        return secretCode[index];
    }

    // Final Summary Function
    function getVaultDetails() public view returns (string memory, uint, int, bool) 
    {
        return (ownerName, vaultBalance, netTransaction, isVaultOpen);
    }

}
