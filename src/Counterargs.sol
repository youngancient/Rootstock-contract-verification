// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract CounterArgs {
    uint256 public number;
    string public name;
    uint256 public multiplier;

    constructor(string memory _name, uint256 _multiplier){
        name = _name;
        multiplier = _multiplier;
    }
    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }

    function increment() public {
        number++;
    }

    function increment_by_multiplier() public{
        number *= multiplier;
    }
}
