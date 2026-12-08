// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {ClonesWithImmutableArgs} from "clones-with-immutable-args/ClonesWithImmutableArgs.sol";
import {Counter} from "./Counter.sol";

contract CounterFactory {
    Counter public immutable implementation;

    constructor() {
        implementation = new Counter();
    }

    function createCounter(uint256 initialNumber) public returns (Counter counter) {
        counter = Counter(ClonesWithImmutableArgs.clone(address(implementation), abi.encodePacked(initialNumber)));
        counter.initialize();
    }
}
