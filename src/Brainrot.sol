// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "openzeppelin-contracts/contracts/access/Ownable.sol";

/// @title Brainrot ($ROT)
/// @notice Owner-mintable ERC-20 with a fixed max supply cap.
/// @dev Uses OpenZeppelin ERC20 + Ownable. Max supply enforced in mint().
contract Brainrot is ERC20, Ownable {
    /// @notice Hard cap on total supply (1,000,000,000 $ROT with 18 decimals).
    uint256 public constant MAX_SUPPLY = 1_000_000_000 * 1e18;

    error ExceedsMaxSupply(uint256 attempted, uint256 cap);

    constructor(address initialOwner) ERC20("Brainrot", "ROT") Ownable(initialOwner) {}

    /// @notice Mint $ROT to `to`. Only the owner may call this.
    /// @param to recipient of the minted tokens
    /// @param amount amount in wei (18-decimal units)
    function mint(address to, uint256 amount) external onlyOwner {
        uint256 newSupply = totalSupply() + amount;
        if (newSupply > MAX_SUPPLY) {
            revert ExceedsMaxSupply(newSupply, MAX_SUPPLY);
        }
        _mint(to, amount);
    }
}
