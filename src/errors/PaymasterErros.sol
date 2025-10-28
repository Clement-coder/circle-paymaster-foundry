// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

library PaymasterErrors {
    error InvalidSender(address sender);
    error InvalidAmount(uint256 amount);
    error OperationFailed(string reason);
}
