// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "forge-std/console.sol";
import "../src/interfaces/IERC20.sol";
import "../src/PaymasterLib.sol";

/// @title Paymaster Execution Script
/// @notice Approves and transfers USDC to simulate Circle Paymaster interaction
contract PaymasterScript is Script {
    using PaymasterLib for IERC20;

    address usdc;
    address paymaster;
    address recipient;

    function setUp() public {
        usdc = vm.envAddress("USDC");
        paymaster = vm.envAddress("PAYMASTER");
        recipient = vm.envAddress("RECIPIENT");
    }

    function run() external {
        uint256 privateKey = vm.envUint("PRIVATE_KEY");
        address sender = vm.addr(privateKey);

        vm.startBroadcast(privateKey);
        IERC20 token = IERC20(usdc);

        console.log("Sender:", sender);
        console.log("USDC Token:", usdc);
        console.log("Paymaster:", paymaster);

        token.checkBalance(sender, 1e6); // require at least 1 USDC (6 decimals)
        console.log("Balance check passed");

        token.approveToken(paymaster);
        console.log("Paymaster approved:", paymaster);

        uint256 amount = 10_000; // 0.01 USDC
        token.transferToken(recipient, amount);
        console.log("Transferred", amount, "to", recipient);

        vm.stopBroadcast();
    }
}
