// SPDX-License-Identifier: MIT
pragma solidity^0.8.0;

//反转字符串 (Reverse String)
//题目描述：反转一个字符串。输入 "abcde"，输出 "edcba"
//反转字符串需要手动实现，因为 Solidity 没有内置的字符串反转函数
contract ReverseContract{
    function Reverse(string memory input) public pure returns(string memory){
        bytes memory strBytes = bytes(input);
        uint256 middle = strBytes.length / 2;
        for (uint i = 0; i < middle; i++) {
            bytes1 temp = strBytes[i];
            strBytes[i] = strBytes[strBytes.length - 1 - i];
            strBytes[strBytes.length - 1 - i] = temp;
        }
        
        return string(strBytes);
    }
}