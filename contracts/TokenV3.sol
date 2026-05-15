// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import "./TokenV2.sol";

contract TokenV3 is TokenV2 {

    address public treasury;

    bool public taxEnabled;

    mapping(address => bool)
        public isTaxExempt;

    function initializeV3(
        address _treasury
    )
        public
        reinitializer(3)
    {
        treasury = _treasury;

        taxEnabled = true;
    }

    function setTaxExempt(
        address user,
        bool status
    )
        public
        onlyRole(DEFAULT_ADMIN_ROLE)
    {
        isTaxExempt[user] =
            status;
    }

    function _update(
        address from,
        address to,
        uint256 amount
    )
        internal
        override
    {
        uint256 tax = 0;

        if (
            taxEnabled &&
            !isTaxExempt[from] &&
            from != address(0) &&
            to != treasury
        ) {
            tax =
                (amount * taxPercentage)
                / 100;
        }

        uint256 finalAmount =
            amount - tax;

        if (tax > 0) {

            super._update(
                from,
                treasury,
                tax
            );
        }

        super._update(
            from,
            to,
            finalAmount
        );
    }
}