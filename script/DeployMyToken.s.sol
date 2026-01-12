// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {MyToken} from "../src/MyToken.sol";

contract DeployMyToken is Script {
    MyToken public token;

    function run() public {
        uint256 deployerPrivateKey = 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80;
        uint256 initialSupply = 1000000 * 10**18;

        vm.startBroadcast(deployerPrivateKey);

        token = new MyToken(initialSupply);

        vm.stopBroadcast();

        console.log("MyToken deployed at:", address(token));
    }
}