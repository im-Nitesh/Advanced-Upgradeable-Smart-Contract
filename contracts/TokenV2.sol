// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import "./TokenV1.sol";

import "@openzeppelin/contracts-upgradeable/utils/PausableUpgradeable.sol";

contract TokenV2 is
    TokenV1,
    PausableUpgradeable
{
    bytes32 public constant
        PAUSER_ROLE =
        keccak256("PAUSER_ROLE");

    mapping(address => bool)
        public blacklisted;

    bool public emergencyMode;

    uint256 public maxWallet;

    function initializeV2()
        public
        reinitializer(2)
    {
        __Pausable_init();

        _grantRole(
            PAUSER_ROLE,
            msg.sender
        );

        maxWallet = 5000 ether;
    }

    function blacklist(
        address user,
        bool status
    )
        public
        onlyRole(DEFAULT_ADMIN_ROLE)
    {
        blacklisted[user] =
            status;
    }

    function pause()
        public
        onlyRole(PAUSER_ROLE)
    {
        _pause();
    }

    function unpause()
        public
        onlyRole(PAUSER_ROLE)
    {
        _unpause();
    }

    function enableEmergency()
        public
        onlyRole(DEFAULT_ADMIN_ROLE)
    {
        emergencyMode = true;
    }

    function disableEmergency()
        public
        onlyRole(DEFAULT_ADMIN_ROLE)
    {
        emergencyMode = false;
    }

    function _update(
        address from,
        address to,
        uint256 amount
    )
        internal
        virtual
        override
    {
        require(
            !paused(),
            "Paused"
        );

        require(
            !emergencyMode,
            "Emergency"
        );

        require(
            !blacklisted[from],
            "Blacklisted"
        );

        super._update(
            from,
            to,
            amount
        );
    }
}