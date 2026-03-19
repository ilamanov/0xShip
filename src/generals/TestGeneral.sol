// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "./IGeneral.sol";

/// @title TestGeneral - A simple general for testing purposes
contract TestGeneral is IGeneral {
    address private _owner;
    uint256 private _moveCounter;

    constructor() {
        _owner = msg.sender;
    }

    function name() external pure override returns (string memory) {
        return "TestGeneral";
    }

    function owner() external view override returns (address) {
        return _owner;
    }

    function fire(
        uint256,
        uint256 myAttacks,
        uint256,
        uint256,
        uint256,
        uint256
    ) external override returns (uint256) {
        // Simple sequential strategy: fire at each cell in order, skipping already-attacked cells
        for (uint256 i = _moveCounter; i < 64; i++) {
            if ((myAttacks >> i) & 1 == 0) {
                _moveCounter = i + 1;
                return i;
            }
        }
        // Fallback: wrap around
        _moveCounter = 0;
        return 0;
    }
}
