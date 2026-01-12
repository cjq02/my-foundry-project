// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {Counter} from "../src/Counter.sol";

contract DeployCounter is Script {
    function run() public {
        vm.startBroadcast();

        Counter counter = new Counter();

        vm.stopBroadcast();

        console.log("Counter deployed at:", address(counter));
    }
}
