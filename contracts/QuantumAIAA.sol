// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol";
import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";

contract QuantumAIAA is Initializable, UUPSUpgradeable, AccessControlUpgradeable {
    bytes32 public constant CERTIFIER_ROLE = keccak256("CERTIFIER_ROLE");

    uint256 public commissionPool;

    event AgentCertified(address indexed agent, uint256 leads);
    event ArchitectCertified(address indexed architect, uint256 leads);
    event CommissionWithdrawn(address indexed to, uint256 amount);

    function initialize(address initialOwner) initializer external {
        __AccessControl_init();
        __UUPSUpgradeable_init();

        _grantRole(DEFAULT_ADMIN_ROLE, initialOwner);
        _grantRole(CERTIFIER_ROLE, initialOwner);

        commissionPool = 10_000_000 * 1e18; // 10M SAR mock
    }

    function _authorizeUpgrade(address) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}

    function certifyAgent(address agent, uint256 leads) external onlyRole(CERTIFIER_ROLE) {
        require(leads >= 250, "Insufficient leads for agent");
        _grantRole(keccak256("AGENT_ROLE"), agent); // shared with LeadTracker?
        emit AgentCertified(agent, leads);
    }

    function certifyArchitect(address architect, uint256 leads) external onlyRole(CERTIFIER_ROLE) {
        require(leads >= 500, "Insufficient leads for architect");
        _grantRole(keccak256("ARCHITECT_ROLE"), architect);
        emit ArchitectCertified(architect, leads);
    }

    function withdrawCommission(address to, uint256 amount) external onlyRole(DEFAULT_ADMIN_ROLE) {
        require(commissionPool >= amount, "Insufficient pool");
        commissionPool -= amount;
        // assume payable token transfer, mock
        emit CommissionWithdrawn(to, amount);
    }
}