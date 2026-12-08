// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {Counter} from "../src/Counter.sol";
import {CounterFactory} from "../src/CounterFactory.sol";

contract CounterScript is Script {
    CounterFactory public factory;
    Counter public counter;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        factory = new CounterFactory();
        counter = factory.createCounter(0);

        vm.stopBroadcast();
    }
}
