// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;
import {Script} from "forge-std/Script.sol";
import {ZeroSevenAlToken} from "../src/ZeroSevenAl.sol";

contract DeployToken is Script{
    uint256 public constant INITAL_SUPPLY = 1000 ether;
    function run() external returns (ZeroSevenAlToken){
        vm.startBroadcast();
        ZeroSevenAlToken zst= new ZeroSevenAlToken(INITAL_SUPPLY);
        vm.stopBroadcast();
        return zst;
    }

}