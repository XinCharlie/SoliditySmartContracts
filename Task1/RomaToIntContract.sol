// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

//用 solidity 实现罗马数字转数整数
//题目描述在 https://leetcode.cn/problems/integer-to-roman/description/
contract RomanToIntContract {
    function romanToInt(string memory s) public pure returns (uint256) {
        bytes memory romanBytes = bytes(s);
        uint256 length = romanBytes.length;
        require(length > 0, "Empty string");
        
        uint256 result = 0;
        uint256 prevValue = 0;
        
        for (uint256 i = length; i > 0; i--) {
            bytes1 currentChar = romanBytes[i - 1];
            uint256 currentValue = getCharValue(currentChar);
            
            if (currentValue < prevValue) {
                result -= currentValue;
            } else {
                result += currentValue;
            }
            
            prevValue = currentValue;
        }
        
        return result;
    }
    
    function getCharValue(bytes1 char) private pure returns (uint256) {
        if (char == 'I') return 1;
        if (char == 'V') return 5;
        if (char == 'X') return 10;
        if (char == 'L') return 50;
        if (char == 'C') return 100;
        if (char == 'D') return 500;
        if (char == 'M') return 1000;
        revert("Invalid Roman character");
    }
    
}