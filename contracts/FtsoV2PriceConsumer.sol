// SPDX-License-Identifier: MIT
pragma solidity >=0.8.25;

import {ContractRegistry} from "@flarenetwork/flare-periphery-contracts/coston2/ContractRegistry.sol";
import {FtsoV2Interface} from "@flarenetwork/flare-periphery-contracts/coston2/FtsoV2Interface.sol";

/**
 * @title FtsoV2PriceConsumer
 * @notice A price consumer contract for FTSO v2 on Flare Coston2 testnet
 * @dev This contract fetches price feeds from FTSO v2 and includes a trade function with freshness check
 */
contract FtsoV2PriceConsumer {
    // Feed IDs for price pairs
    bytes21 public constant BTC_USD_ID = 0x014254432f55534400000000000000000000000000; // BTC/USD
    bytes21 public constant XRP_USD_ID = 0x015852502f55534400000000000000000000000000; // XRP/USD

    // FTSO v2 interface instance
    FtsoV2Interface public ftsoV2;

    /**
     * @notice Constructor that initializes the FTSO v2 interface using ContractRegistry
     */
    constructor() {
        ftsoV2 = ContractRegistry.getFtsoV2();
    }

    /**
     * @notice Get the latest prices for BTC/USD and XRP/USD
     * @return btcValue The BTC/USD price value
     * @return btcDecimals The decimal precision for BTC/USD
     * @return btcTimestamp The last update timestamp for BTC/USD
     * @return xrpValue The XRP/USD price value
     * @return xrpDecimals The decimal precision for XRP/USD
     * @return xrpTimestamp The last update timestamp for XRP/USD
     */
    function getLatestPrices()
        external
        returns (
            uint256 btcValue,
            int8 btcDecimals,
            uint64 btcTimestamp,
            uint256 xrpValue,
            int8 xrpDecimals,
            uint64 xrpTimestamp
        )
    {
        (btcValue, btcDecimals, btcTimestamp) = ftsoV2.getFeedById(BTC_USD_ID);
        (xrpValue, xrpDecimals, xrpTimestamp) = ftsoV2.getFeedById(XRP_USD_ID);
    }

    /**
     * @notice Trade function placeholder that only executes if price data is fresh (less than 5 seconds old)
     * @param feedId The feed ID to check freshness for (BTC_USD_ID or XRP_USD_ID)
     * @return success Whether the trade would execute (price is fresh)
     * @return price The current price value
     * @return timestamp The price timestamp
     */
    function trade(bytes21 feedId)
        external
        returns (
            bool success,
            uint256 price,
            uint64 timestamp
        )
    {
        // Get the latest price data
        (price, , timestamp) = ftsoV2.getFeedById(feedId);

        // Check if the price data is fresh (less than 5 seconds old)
        // This ensures we only execute trades with recent price data
        if (block.timestamp - timestamp < 5) {
            success = true;
        } else {
            success = false;
        }
    }
}

