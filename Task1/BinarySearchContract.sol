// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

//二分查找 (Binary Search)
//题目描述：在一个有序数组中查找目标值。
contract BinarySearchContract {
    function binarySearch(uint256[] memory arr, uint256 target) public pure returns (uint256) {
        uint256 left = 0;
        uint256 right = arr.length;
        
        while (left < right) {
            uint256 mid = left + (right - left) / 2;
            
            if (arr[mid] == target) {
                return mid;
            } else if (arr[mid] < target) {
                left = mid + 1;
            } else {
                right = mid;
            }
        }
        
        return type(uint256).max; // 未找到
    }
}