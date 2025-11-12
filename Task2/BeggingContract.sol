// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

//合约地址：0x7d42D7d1eF483b6044c22B9915fB1f1302f94475 Etherscan: https://sepolia.etherscan.io/address/0x7d42d7d1ef483b6044c22b9915fb1f1302f94475
contract BeggingContract {
    // 合约所有者
    address public owner;
    
    // 记录每个捐赠者的捐赠金额
    mapping(address => uint256) public donations;
    
    // 捐赠事件
    event Donation(address indexed donor, uint256 amount, uint256 timestamp);
    
    // 提款事件
    event Withdrawal(address indexed owner, uint256 amount, uint256 timestamp);
    
    // 捐赠时间段
    uint256 public donationStartTime;
    uint256 public donationEndTime;
    
    // 捐赠者地址列表（用于排行榜）
    address[] public donors;
    
    // 修饰符：只有合约所有者可以调用
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    
    // 修饰符：检查是否在捐赠时间内
    modifier onlyDuringDonationPeriod() {
        require(block.timestamp >= donationStartTime && block.timestamp <= donationEndTime, 
                "Donations are only allowed during the specified period");
        _;
    }
    
    // 构造函数
    constructor(uint256 _donationDurationInHours) {
        owner = msg.sender;
        donationStartTime = block.timestamp;
        donationEndTime = block.timestamp + (_donationDurationInHours * 1 hours);
    }
    
    // 捐赠函数
    function donate() external payable onlyDuringDonationPeriod {
        require(msg.value > 0, "Donation amount must be greater than 0");
        
        // 如果是第一次捐赠，添加到捐赠者列表
        if (donations[msg.sender] == 0) {
            donors.push(msg.sender);
        }
        
        // 更新捐赠金额
        donations[msg.sender] += msg.value;
        
        // 触发捐赠事件
        emit Donation(msg.sender, msg.value, block.timestamp);
    }
    
    // 提款函数 - 只有所有者可以调用
    function withdraw() external payable onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "No funds to withdraw");
        
        // 转账给所有者
        payable(owner).transfer(balance);
        
        // 触发提款事件
        emit Withdrawal(owner, balance, block.timestamp);
    }
    
    // 查询捐赠金额
    function getDonation(address donor) external view returns (uint256) {
        return donations[donor];
    }
    
    // 获取捐赠排行榜前3名
    function getTopDonors() external view returns (address[3] memory topDonors, uint256[3] memory amounts) {
        // 初始化数组
        topDonors = [address(0), address(0), address(0)];
        amounts = [uint256(0), uint256(0), uint256(0)];
        
        // 遍历所有捐赠者，找出前3名
        for (uint i = 0; i < donors.length; i++) {
            address donor = donors[i];
            uint256 amount = donations[donor];
            
            // 检查是否能进入前3名
            if (amount > amounts[0]) {
                // 更新排名
                amounts[2] = amounts[1];
                amounts[1] = amounts[0];
                amounts[0] = amount;
                
                topDonors[2] = topDonors[1];
                topDonors[1] = topDonors[0];
                topDonors[0] = donor;
            } else if (amount > amounts[1]) {
                amounts[2] = amounts[1];
                amounts[1] = amount;
                
                topDonors[2] = topDonors[1];
                topDonors[1] = donor;
            } else if (amount > amounts[2]) {
                amounts[2] = amount;
                topDonors[2] = donor;
            }
        }
    }
    
    // 获取合约余额
    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
    
    // 获取捐赠时间段信息
    function getDonationPeriod() external view returns (uint256 start, uint256 end, bool isActive) {
        start = donationStartTime;
        end = donationEndTime;
        isActive = (block.timestamp >= start && block.timestamp <= end);
    }
    
    // 回退函数 - 接收以太币
    receive() external payable onlyDuringDonationPeriod {
        require(msg.value > 0, "Donation amount must be greater than 0");
        
        // 如果是第一次捐赠，添加到捐赠者列表
        if (donations[msg.sender] == 0) {
            donors.push(msg.sender);
        }
        
        // 更新捐赠金额
        donations[msg.sender] += msg.value;
        
        // 触发捐赠事件
        emit Donation(msg.sender, msg.value, block.timestamp);
    }
    
    // Fallback函数
    fallback() external payable {
        // 如果附带以太币，处理捐赠
        if (msg.value > 0) {
            require(block.timestamp >= donationStartTime && block.timestamp <= donationEndTime, 
                    "Donations are only allowed during the specified period");
            
            if (donations[msg.sender] == 0) {
                donors.push(msg.sender);
            }
            
            donations[msg.sender] += msg.value;
            emit Donation(msg.sender, msg.value, block.timestamp);
        }
    }
    
    // 获取捐赠者总数
    function getDonorCount() external view returns (uint256) {
        return donors.length;
    }
    
    // 延长捐赠时间（仅所有者）
    function extendDonationPeriod(uint256 _additionalHours) external onlyOwner {
        donationEndTime += (_additionalHours * 1 hours);
    }
}