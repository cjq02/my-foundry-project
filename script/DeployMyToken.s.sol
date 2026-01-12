// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {MyToken} from "../src/MyToken.sol";

contract DeployMyToken is Script {
    MyToken public token;

    function run() public {
        // 从环境变量读取私钥，如果没有设置则使用默认的 Anvil 账户私钥（仅用于本地测试）
        uint256 deployerPrivateKey = vm.envOr("PRIVATE_KEY", uint256(0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80));
        uint256 initialSupply = 1000000 * 10**18;

        vm.startBroadcast(deployerPrivateKey);

        token = new MyToken(initialSupply);

        vm.stopBroadcast();

        console.log("MyToken deployed at:", address(token));
    }
}