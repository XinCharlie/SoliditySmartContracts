// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

//合并两个有序数组 (Merge Sorted Array)
//题目描述：将两个有序数组合并为一个有序数组。
contract MergeSortedContract {
    function mergeSortedArrays(uint256[] memory nums1, uint256[] memory nums2) public pure returns (uint256[] memory) {
        uint256 m = nums1.length;
        uint256 n = nums2.length;
        
        // 创建结果数组
        uint256[] memory merged = new uint256[](m + n);
        
        // 三个指针：i 用于 nums1，j 用于 nums2，k 用于 merged
        uint256 i = 0;
        uint256 j = 0;
        uint256 k = 0;
        
        // 合并两个数组，直到其中一个被完全遍历
        while (i < m && j < n) {
            if (nums1[i] <= nums2[j]) {
                merged[k] = nums1[i];
                i++;
            } else {
                merged[k] = nums2[j];
                j++;
            }
            k++;
        }
        
        // 将 nums1 剩余元素添加到结果中
        while (i < m) {
            merged[k] = nums1[i];
            i++;
            k++;
        }
        
        // 将 nums2 剩余元素添加到结果中
        while (j < n) {
            merged[k] = nums2[j];
            j++;
            k++;
        }
        
        return merged;
    }
}