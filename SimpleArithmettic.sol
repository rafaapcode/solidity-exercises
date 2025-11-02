// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract SimpleArithmetic {
   constructor() {}

    function addIntegers(int256 _value1, int256 _value2) public  pure returns(int256) {
        return _value1 + _value2;
    }

    function subIntegers(int256 _value1, int256 _value2) public  pure returns(int256) {
        return _value1 - _value2;
    }
}
