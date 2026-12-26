// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol";
import "@openzeppelin/contracts/utils/Nonces.sol";

/// @title CMRToken
/// @notice Fixed-supply ERC-20 token for COSMORYN NETWORK with holder burn, EIP-2612 permit, and ERC20Votes delegation.
/// @dev Mints the full 5,000,000,000 CMR supply once at deployment with no owner or privileged roles.
contract CMRToken is ERC20, ERC20Burnable, ERC20Permit, ERC20Votes {
    /// @notice Total fixed supply minted once in the constructor (5,000,000,000 CMR with 18 decimals).
    uint256 public constant MAX_SUPPLY = 5_000_000_000 * 10 ** 18;

    /// @notice Deploys the token and mints the entire fixed supply to `initialRecipient`.
    /// @param initialRecipient Recipient address for the initial fixed supply.
    constructor(
        address initialRecipient
    ) ERC20("COSMORYN NETWORK", "CMR") ERC20Permit("COSMORYN NETWORK") {
        require(initialRecipient != address(0), "Invalid recipient address");
        _mint(initialRecipient, MAX_SUPPLY);
    }

    /// @notice Transfers `value` tokens from `from` to `to` (or mints/burns when zero) and updates vote checkpoints.
    /// @param from Source address (`address(0)` for mint).
    /// @param to Destination address (`address(0)` for burn).
    /// @param value Token amount transferred (18 decimals).
    function _update(
        address from,
        address to,
        uint256 value
    ) internal override(ERC20, ERC20Votes) {
        super._update(from, to, value);
    }

    /// @notice Returns the current shared sequential signature nonce for `owner`, consumed by both EIP-2612 `permit` and ERC20Votes `delegateBySig` calls.
    /// @param owner Wallet address whose next shared signature nonce is queried.
    /// @dev A successful `delegateBySig` also advances this nonce, which can invalidate a `permit` signature generated from the previously observed value (and vice versa).
    /// @return Current shared sequential signature nonce for permits and delegation signatures.
    function nonces(
        address owner
    ) public view override(ERC20Permit, Nonces) returns (uint256) {
        return super.nonces(owner);
    }
}
