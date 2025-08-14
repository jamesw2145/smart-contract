// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStorage {
    // A state variable to store an unsigned integer.
    // This value is stored on the blockchain.
    uint256 private storedData;

    // A function to set the value of storedData.
    // This is a "transaction" function, meaning it modifies the state
    // of the contract and costs gas to execute.
    function set(uint256 x) public {
        storedData = x;
    }

    // A function to retrieve the value of storedData.
    // This is a "view" function, meaning it only reads the state
    // and does not modify it. It's free to call (no gas).
    function get() public view returns (uint256) {
        return storedData;
    }
}
