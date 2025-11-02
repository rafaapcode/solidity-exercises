// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;


// 0x7EF2e0048f5bAeDe046f6BF797943daF4ED8CB47
interface IFatorial {
    function fat(uint256 _n) external pure returns(uint256);
}

contract MyContract1 {
    function test(address _addr, uint256 _value) public  pure returns(uint256) {
        return IFatorial(_addr).fat(_value);
    }
}
