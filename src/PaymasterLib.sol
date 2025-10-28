// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import { IERC20 } from "./interfaces/IERC20.sol";

/// @title 
/// @notice 
library PaymasterLib {
    error InsufficientUSDCBalance(uint256 required, uint256 available);
    error ApproveFailed(address token, address spender);
    error TransferFailed(address token, address to, uint256 amount);

    function approveToken(IERC20 token, address spender) internal {
        bool success = token.approve(spender, type(uint256).max);
        if (!success) revert ApproveFailed(address(token), spender);
    }

    function transferToken(IERC20 token, address to, uint256 amount) internal {
        bool success = token.transfer(to, amount);
        if (!success) revert TransferFailed(address(token), to, amount);
    }

    function checkBalance(IERC20 token, address owner, uint256 minRequired) internal view {
        uint256 balance = token.balanceOf(owner);
        if (balance < minRequired) revert InsufficientUSDCBalance(minRequired, balance);
    }
}
