// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";
import {CounterFactory} from "../src/CounterFactory.sol";

contract CounterTest is Test {
    CounterFactory public factory;
    Counter public counter;

    function setUp() public {
        factory = new CounterFactory();
        counter = factory.createCounter(0);
    }

    function test_Increment() public {
        counter.increment();
        assertEq(counter.number(), 1);
    }

    function testFuzz_SetNumber(uint256 x) public {
        counter.setNumber(x);
        assertEq(counter.number(), x);
    }

    // NOTE: If uncommented, the initialize method will appear in the gas report
    /*function test_ImplementationCannotBeInitialized() public {
        Counter implementation = factory.implementation();
        vm.expectRevert(Counter.AlreadyInitialized.selector);
        implementation.initialize();
    }*/
}
