//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Script} from "forge-std/Script.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";

contract DeployBox is Script {
    function run() external returns (address) {
        address proxy = deployBox();
        return proxy;
    }

    function deployBox() public returns (address) {
        vm.startBroadcast();
        BoxV1 box = new BoxV1();
        bytes memory initData = abi.encodeCall(BoxV1.initialize, ()); // this line is the data for the proxy.
        ERC1967Proxy proxy = new ERC1967Proxy(address(box), initData);
        //BoxV1(address(proxy)).initialize(); // new line added from github repo
        vm.stopBroadcast();
        return address(proxy);
    }
}
