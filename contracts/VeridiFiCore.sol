// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

import {FtsoV2Interface} from "@flarenetwork/flare-periphery-contracts/coston2/FtsoV2Interface.sol";
import {ContractRegistry} from "@flarenetwork/flare-periphery-contracts/coston2/ContractRegistry.sol";

contract VeridiFiCore {
    FtsoV2Interface public ftsoV2;
    IContractRegistry public contractRegistry;

    // Official 2026 Coston2 Feed IDs
    bytes21 public constant BTC_USD = 0x014254432f55534400000000000000000000000000;
    bytes21 public constant XRP_USD = 0x015852502f55534400000000000000000000000000;

    constructor() {
        // Enshrined Registry Address for all Flare Networks
        contractRegistry = IContractRegistry(0xaD67FE66660Fb8dFE9d6b1b4240d8650e30F6019);
        // Dynamically fetch FTSO v2 address
        ftsoV2 = IFtsoV2(contractRegistry.getContractAddressByName("FtsoV2"));
    }

    function getLatestPrices() external view returns (
        uint256 btcPrice, 
        int8 btcDecimals, 
        uint256 xrpPrice, 
        int8 xrpDecimals, 
        uint64 timestamp
    ) {
        bytes21[] memory ids = new bytes21[](2);
        ids[0] = BTC_USD;
        ids[1] = XRP_USD;

        (uint256[] memory prices, int8[] memory decimals, uint64 ts) = ftsoV2.getFeedsById(ids);
        return (prices[0], decimals[0], prices[1], decimals[1], ts);
    }
}