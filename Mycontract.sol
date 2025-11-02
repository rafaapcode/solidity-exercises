// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "SimpleArithmettic.sol";

import "MathLib.sol";

contract MyContract {
   SimpleArithmetic sa;
   
   constructor() {
    sa = new SimpleArithmetic();
   }

    function testContract(int256 _v1, int256 _v2) public view returns(int256) {
        int256 testC = sa.addIntegers(_v1, _v2);

        return testC;
    }

    function testLibrary(int256 _v1, int256 _v2) public pure returns(int256) {
        int256 testC = MathLib.mulIntegers(_v1, _v2);

        return testC;
    }
}
