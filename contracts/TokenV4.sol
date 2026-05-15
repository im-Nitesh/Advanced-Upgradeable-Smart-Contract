// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import "./TokenV3.sol";

contract TokenV4 is TokenV3 {

    mapping(address => uint256)
        public stakedBalance;

    mapping(address => uint256)
        public stakingTimestamp;

    uint256 public rewardRate;

    function initializeV4()
        public
        reinitializer(4)
    {
        rewardRate = 10;
    }

    function stake(
        uint256 amount
    ) public {

        _transfer(
            msg.sender,
            address(this),
            amount
        );

        stakedBalance[msg.sender]
            += amount;

        stakingTimestamp[msg.sender] =
            block.timestamp;
    }

    function pendingReward(
        address user
    )
        public
        view
        returns(uint256)
    {
        uint256 duration =
            block.timestamp -
            stakingTimestamp[user];

        return
            (
                stakedBalance[user]
                * rewardRate
                * duration
            )
            / 365 days
            / 100;
    }

    function claimRewards()
        public
    {
        uint256 reward =
            pendingReward(msg.sender);

        stakingTimestamp[msg.sender] =
            block.timestamp;

        _mint(
            msg.sender,
            reward
        );
    }
}