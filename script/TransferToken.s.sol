
// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {IERC20} from "../lib/openzeppelin-contracts/contracts/token/ERC20/IERC20.sol";


contract TransferTokenScript is Script {

    address[] public receivers = [0x334A3083B47B1D645dc29EA9C69999C4b4f587f3, 0xfb0e6a816365ea0D5c2249DF3c6B5d71eCF79Cb6,  0xdE9cc527643a2Cf5CD81894431aE90a0cf6A510a];
    address[] public tokens = [0x9fE46736679d2D9a65F0992F2272dE9f3c7fa6e0, 0xCf7Ed3AccA5a467e9e704C703E8D87F634fB0Fc9];
    
    function run() public {
        vm.startBroadcast();
        
        for (uint i = 0; i < tokens.length; i++) {
            address tokenAddress = tokens[i];
            IERC20 token = IERC20(tokenAddress);
            for (uint j= 0; j < receivers.length; j++) {
                token.transfer(receivers[j], 1);
            }
        }
        vm.stopBroadcast();
    }
}