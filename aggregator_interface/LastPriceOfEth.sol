// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;



// 0x694AA1769357215DE4FAC081bf1f309aDC325306 - Adrress Sepolia Eth/usd

import "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract PriceFeedOracle {

    address private oracleAddr = 0x694AA1769357215DE4FAC081bf1f309aDC325306;

    int256 public latestprice;


    function getLatestPriceEthUsd() public returns(int256) {
        AggregatorV3Interface pricefeed = AggregatorV3Interface(oracleAddr);

        (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound) = pricefeed.latestRoundData();


        latestprice = answer / 100000000;

        return latestprice;

    }

}