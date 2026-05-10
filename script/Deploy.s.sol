// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console2} from "forge-std/Script.sol";
import {Brainrot} from "../src/Brainrot.sol";

/// @notice Deploys Brainrot ($ROT) and mints an initial allocation.
/// Env vars:
///   PRIVATE_KEY      - deployer key (required)
///   MINT_RECIPIENT   - address to mint initial supply to
///                      (default: 0x0C117eDb419488937676B1173862a6bF158812B1)
///   INITIAL_MINT_ROT - initial mint amount in whole ROT (default: 1_000_000)
contract Deploy is Script {
    address constant DEFAULT_RECIPIENT = 0x0C117eDb419488937676B1173862a6bF158812B1;
    uint256 constant DEFAULT_INITIAL_MINT = 1_000_000; // whole tokens

    function run() external returns (Brainrot rot) {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(pk);

        address recipient = vm.envOr("MINT_RECIPIENT", DEFAULT_RECIPIENT);
        uint256 initialMintWhole = vm.envOr("INITIAL_MINT_ROT", DEFAULT_INITIAL_MINT);
        uint256 initialMint = initialMintWhole * 1e18;

        vm.startBroadcast(pk);
        rot = new Brainrot(deployer);
        rot.mint(recipient, initialMint);
        vm.stopBroadcast();

        console2.log("Brainrot deployed at:", address(rot));
        console2.log("Owner:               ", deployer);
        console2.log("Minted to:           ", recipient);
        console2.log("Amount (whole ROT):  ", initialMintWhole);
    }
}
