// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script, console} from "forge-std/Script.sol";
import {HelperConfig} from "./HelperConfig.s.sol";
import {FundMe} from "../src/FundMe.sol";

contract DeployFundMe is Script {
    function deployFundMe() public returns (FundMe, HelperConfig) {
        // Create helper config (handles mocks for Anvil automatically)
        HelperConfig helperConfig = new HelperConfig();

        // Use the active config instead of chainIdToConfig
        (address priceFeed) = helperConfig.activeNetworkConfig();

        vm.startBroadcast();
        FundMe fundMe = new FundMe(priceFeed);
        vm.stopBroadcast();

        // Log addresses to console so you can verify
        console.log("FundMe deployed at:", address(fundMe));
        console.log("PriceFeed used:", priceFeed);

        return (fundMe, helperConfig);
    }

    function run() external returns (FundMe, HelperConfig) {
        return deployFundMe();
    }
}
