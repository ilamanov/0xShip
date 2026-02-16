// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "./IGeneral.sol";
import "../utils/Attacks.sol";

contract FlankerGeneral is IGeneral {
    using Attacks for uint256;

    address private _owner;

    constructor() {
        _owner = msg.sender;
    }

    function name() external pure override returns (string memory) {
        return "flanker";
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
        // Target the edges and corners first to box in the opponent's fleet
        uint256 emptyCells = myAttacks.numberOfEmptyCells();
        uint256 cellToFire;

        // Phase 1: Sweep the perimeter (rows 0, 7 and cols 0, 7)
        if (emptyCells > 40) {
            cellToFire = uint256(
                keccak256(abi.encode(emptyCells, myLastMove, opponentsLastMove))
            ) % 28; // 28 perimeter cells on 8x8

            // Map index to perimeter cell coordinates
            uint256 row;
            uint256 col;
            if (cellToFire < 8) {
                row = 0;
                col = cellToFire;
            } else if (cellToFire < 15) {
                row = cellToFire - 7;
                col = 7;
            } else if (cellToFire < 22) {
                row = 7;
                col = 21 - cellToFire;
            } else {
                row = 28 - cellToFire;
                col = 0;
            }
            cellToFire = row * 8 + col;
        } else {
            // Phase 2: Collapse inward with hash-based targeting
            cellToFire = uint256(
                keccak256(abi.encode(emptyCells * 13, myLastMove))
            ) % 64;
        }

        return cellToFire;
    }
}
