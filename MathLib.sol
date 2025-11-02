// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

library MathLib {
    function mulIntegers(int256 _v1, int256 _v2) public pure  returns(int256) {
        return _v1 * _v2;
    }

    function divIntegers(int256 _v1, int256 _v2) public pure  returns(int256) {
        return _v1 / _v2;
    }
}