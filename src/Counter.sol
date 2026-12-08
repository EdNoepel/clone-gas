// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Clone} from "clones-with-immutable-args/Clone.sol";

contract Counter is Clone {
    uint256 public number;
    bool private initialized;

    error AlreadyInitialized();

    constructor() {
        initialized = true;
    }

    function initialize() external {
        if (initialized) revert AlreadyInitialized();
        initialized = true;
        number = initialNumber();
    }

    function initialNumber() public pure returns (uint256) {
        return _getArgUint256(0);
    }

    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }

    function increment() public {
        number++;
    }
}
