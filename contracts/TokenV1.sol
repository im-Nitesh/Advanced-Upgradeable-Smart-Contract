// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol";

import "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol";

import "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";

import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";

contract TokenV1 is
    Initializable,
    ERC20Upgradeable,
    AccessControlUpgradeable,
    UUPSUpgradeable
{
    bytes32 public constant
        MINTER_ROLE =
        keccak256("MINTER_ROLE");

    bytes32 public constant
        UPGRADER_ROLE =
        keccak256("UPGRADER_ROLE");

    uint256 public taxPercentage;

    // constructor() {
    //     _disableInitializers();
    // }

    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();
    }

    function initialize()
        public
        initializer
    {
        __ERC20_init(
            "Advanced Token",
            "ATK"
        );

        __AccessControl_init();

        _grantRole(
            DEFAULT_ADMIN_ROLE,
            msg.sender
        );

        _grantRole(
            MINTER_ROLE,
            msg.sender
        );

        _grantRole(
            UPGRADER_ROLE,
            msg.sender
        );

        _mint(
            msg.sender,
            1000 ether
        );

        taxPercentage = 2;
    }

    function mint(
        address to,
        uint256 amount
    )
        public
        onlyRole(MINTER_ROLE)
    {
        _mint(to, amount);
    }

    function _authorizeUpgrade(
        address newImplementation
    )
        internal
        override
        onlyRole(UPGRADER_ROLE)
    {}

    uint256[50] private __gap;
}