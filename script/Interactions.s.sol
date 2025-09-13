//This is to fund our project
//This is to withdraw from our project

// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script, console} from "forge-std/Script.sol";

import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";
import {FundMe} from "../src/FundMe.sol";

contract FundFundMe is Script {
    //address public owner;
    address public immutable i_owner;
    constructor() {
        i_owner = msg.sender;
    }

    receive() external payable {}
    uint256 constant SEND_VALUE = 0.01 ether;

    function fundFundMe (address mostRecentlyDeployed) public payable {
        vm.startBroadcast();
        FundMe(payable(mostRecentlyDeployed)).fund{value: SEND_VALUE}();
        vm.stopBroadcast();
        console.log ("Funded FundMe with %s", SEND_VALUE);
    }

    function run() external payable {
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment("FundMe", block.chainid);
        fundFundMe(mostRecentlyDeployed);
        //FundMe fundMe = FundMe(payable(0x5FbDB2315678afecb367f032d93F642f64180aa3));
        //fundMe.fund{value: SEND_VALUE}();
    }

    function fund() public payable {
        //require(msg.value > 1e18, "You need to spend more ETH!");
    }

   // function withdraw() public {
        //require(msg.sender == owner, "You are not the owner!");
   //     require(msg.sender == i_owner, "You are not the owner!");
     //   payable(msg.sender).transfer(address(this).balance);
   // }
}

contract WithdrawFundMe is Script {
  //  function run() external {
    //    vm.startBroadcast();
    //    FundFundMe fundMe = FundFundMe(payable(0x5FbDB2315678afecb367f032d93F642f64180aa3));
    //    fundMe.withdraw();
    //    vm.stopBroadcast();
    //}
    function withdrawFundMe(address mostRecentlyDeployed) public {
        vm.startBroadcast();
        FundMe(payable(mostRecentlyDeployed)).withdraw();
        vm.stopBroadcast();
        console.log ("Withdrew from FundMe");
    }
}