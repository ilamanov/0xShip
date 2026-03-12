// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "./IGeneral.sol";
import "../utils/Board.sol";
import "../utils/Fleet.sol";
import "../utils/Attacks.sol";

/// @title TestGeneral - A simple test general for PR testing
contract TestGeneral is IGeneral {
    function placeShips() external pure override returns (Fleet memory) {
        Fleet memory fleet;
        fleet.points = new uint256[](17);
        uint256 idx = 0;

        // Carrier (5 cells) - row 0
        for (uint256 i = 0; i < 5; i++) {
            fleet.points[idx++] = Board.getPoint(i, 0);
        }
        // Battleship (4 cells) - row 2
        for (uint256 i = 0; i < 4; i++) {
            fleet.points[idx++] = Board.getPoint(i, 2);
        }
        // Cruiser (3 cells) - row 4
        for (uint256 i = 0; i < 3; i++) {
            fleet.points[idx++] = Board.getPoint(i, 4);
        }
        // Submarine (3 cells) - row 6
        for (uint256 i = 0; i < 3; i++) {
            fleet.points[idx++] = Board.getPoint(i, 6);
        }
        // Destroyer (2 cells) - row 8
        for (uint256 i = 0; i < 2; i++) {
            fleet.points[idx++] = Board.getPoint(i, 8);
        }

        return fleet;
    }

    function attack(uint256 board) external pure override returns (uint256) {
        // Simple sequential attack: find the first cell not yet attacked
        for (uint256 y = 0; y < 10; y++) {
            for (uint256 x = 0; x < 10; x++) {
                uint256 point = Board.getPoint(x, y);
                if (!Attacks.isAttacked(board, point)) {
                    return point;
                }
            }
        }
        return Board.getPoint(0, 0);
    }
}
