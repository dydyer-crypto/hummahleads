// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract RentabiliteOIC {
    // ROI *10 for uint8
    uint8[57] public roiPays; // 0: KSA 80, 1: UAE 75, etc.

    string[57] public cityNames; // mock cities

    constructor() {
        roiPays[0] = 80; // KSA 8.0
        roiPays[1] = 75; // UAE 7.5
        roiPays[2] = 55; // Maroc 5.5
        roiPays[3] = 60; // Turquie 6.0
        roiPays[4] = 45; // ID 4.5
        // fill rest with 50 (5.0)
        for (uint8 i = 5; i < 57; i++) {
            roiPays[i] = 50;
        }

        cityNames[0] = "Riyad";
        cityNames[1] = "Dubai";
        cityNames[2] = "Casablanca";
        cityNames[3] = "Istanbul";
        cityNames[4] = "Jakarta";
        // rest "City"
        for (uint8 i = 5; i < 57; i++) {
            cityNames[i] = "City";
        }
    }

    function compareROI(uint8 pays1, uint8 pays2) external view returns (string memory) {
        uint256 ratio = (roiPays[pays1] * 10) / roiPays[pays2];
        uint256 intPart = ratio / 10;
        uint256 decPart = ratio % 10;
        return string(abi.encodePacked(cityNames[pays1], " +", toString(intPart), ".", toString(decPart), "x ", cityNames[pays2]));
    }

    function getLocalPrice(uint256 budgetSAR) external pure returns (uint256) {
        // mock SAR to CHF ~0.24
        return budgetSAR * 24 / 100;
    }

    function toString(uint256 value) internal pure returns (string memory) {
        if (value == 0) return "0";
        uint256 temp = value;
        uint256 digits;
        while (temp != 0) {
            digits++;
            temp /= 10;
        }
        bytes memory buffer = new bytes(digits);
        while (value != 0) {
            digits -= 1;
            buffer[digits] = bytes1(uint8(value % 10 + 48));
            value /= 10;
        }
        return string(buffer);
    }
}
