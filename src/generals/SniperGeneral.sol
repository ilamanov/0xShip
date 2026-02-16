// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "./IGeneral.sol";
import "../utils/Attacks.sol";

contract SniperGeneral is IGeneral {
    using Attacks for uint256;

    address private _owner;

    constructor() {
        _owner = msg.sender;
    }

    function name() external pure override returns (string memory) {
        return "sniper";
    }

    function owner() external view override returns (address) {
        return _owner;
    }

    function fire(
        uint256, /* myBoard */
        uint256 myAttacks,
        uint256, /* opponentsAttacks */
        uint256 myLastMove,
        uint256 opponentsLastMove,
        uint256 /* opponentsDiscoveredFleet */
    ) external pure override returns (uint256) {
        // Target cells in a diagonal pattern to maximize coverage
        uint256 emptyCells = myAttacks.numberOfEmptyCells();
        uint256 cellToFire;

        // Start with diagonal scan: cells where (row + col) is even
        if (emptyCells > 32) {
            cellToFire = uint256(
                keccak256(abi.encode(emptyCells, myLastMove, opponentsLastMove))
            ) % 64;

            // Snap to nearest diagonal cell
            uint256 row = cellToFire / 8;
            uint256 col = cellToFire % 8;
            if ((row + col) % 2 != 0) {
                col = (col + 1) % 8;
            }
            cellToFire = row * 8 + col;
        } else {
            // Switch to sequential scan for remaining cells
            cellToFire = uint256(
                keccak256(abi.encode(emptyCells * 7, myLastMove))
            ) % 64;
        }

        return cellToFire;
    }
}
