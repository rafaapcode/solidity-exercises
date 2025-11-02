// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Crowdfunding {

    address public owner;

    address[] public funders_addr;

    mapping(address => uint256) public funders;

    event NewFunding(address _from, uint256 _value);

    constructor() {
        owner = msg.sender;
    }

    modifier  onlyOwner() {
        require(msg.sender == owner, "Withdrawal only by the contract owner");
        _; // Invoke the function that is using the modifier
    }

    function fund() public payable {
        uint256 value_funded = msg.value / 1000000000000000000;
        
        funders_addr.push(msg.sender);

        funders[msg.sender] += value_funded;

        emit NewFunding(msg.sender, value_funded);
    }

    function withdrawal() public payable onlyOwner {
        for(uint256 i = 0; i < funders_addr.length; i++) {
            funders[funders_addr[i]] = 0;
        }

        funders_addr = new address[](0);

        payable(msg.sender).transfer(address(this).balance);
    }
}