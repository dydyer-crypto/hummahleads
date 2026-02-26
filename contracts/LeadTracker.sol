// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol";
import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";

contract LeadTracker is Initializable, UUPSUpgradeable, AccessControlUpgradeable {
    enum Role { Agent, Architect, Owner }

    struct Lead {
        address agent;
        address architect;
        string nom;
        string email;
        string ville;
        uint256 budgetSAR;
        uint8 paysId;
        uint8 score;
        uint8 status;
    }

    uint256 public constant MAX_LEADS = 10_000_000;

    Lead[] public leads;
    mapping(uint256 => bool) public leadExists;

    bytes32 public constant AGENT_ROLE = keccak256("AGENT_ROLE");
    bytes32 public constant ARCHITECT_ROLE = keccak256("ARCHITECT_ROLE");

    event LeadAdded(uint256 indexed id, address indexed agent, uint8 score);
    event LeadAddedWithArchitect(uint256 indexed id, address indexed agent, address indexed architect, uint8 score);
    event StatusUpdated(uint256 indexed id, uint8 status);
    event CommissionCascade(uint256 indexed id, uint256 agentCommission, uint256 architectCommission);

    function initialize(address owner) initializer external {
        __AccessControl_init();
        __UUPSUpgradeable_init();

        _grantRole(DEFAULT_ADMIN_ROLE, owner);
    }

    function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}

    function addLead(
        string calldata nom,
        string calldata email,
        string calldata ville,
        uint256 budgetSAR,
        uint8 paysId,
        uint8 urgence
    ) external onlyRole(AGENT_ROLE) {
        require(leads.length < MAX_LEADS, "Max leads reached");

        uint8 score = _calculateScore(budgetSAR, paysId, urgence);

        leads.push(Lead({
            agent: msg.sender,
            architect: address(0),
            nom: nom,
            email: email,
            ville: ville,
            budgetSAR: budgetSAR,
            paysId: paysId,
            score: score,
            status: 0
        }));

        uint256 leadId = leads.length - 1;
        leadExists[leadId] = true;

        emit LeadAdded(leadId, msg.sender, score);
    }

    function addLeadWithArchitect(
        string calldata nom,
        string calldata email,
        string calldata ville,
        uint256 budgetSAR,
        uint8 paysId,
        uint8 urgence,
        address architectIntegrator
    ) external onlyRole(AGENT_ROLE) {
        require(hasRole(ARCHITECT_ROLE, architectIntegrator), "Invalid architect");
        require(leads.length < MAX_LEADS, "Max leads reached");

        uint8 score = _calculateScore(budgetSAR, paysId, urgence);

        leads.push(Lead({
            agent: msg.sender,
            architect: architectIntegrator,
            nom: nom,
            email: email,
            ville: ville,
            budgetSAR: budgetSAR,
            paysId: paysId,
            score: score,
            status: 0
        }));

        uint256 leadId = leads.length - 1;
        leadExists[leadId] = true;

        uint256 agentComm = budgetSAR * 125 / 10000;
        uint256 archComm = budgetSAR * 50 / 10000;

        emit LeadAddedWithArchitect(leadId, msg.sender, architectIntegrator, score);
        emit CommissionCascade(leadId, agentComm, archComm);
    }

    function updateStatus(uint256 leadId, uint8 status) external {
        require(leadExists[leadId], "Lead does not exist");
        Lead storage lead = leads[leadId];
        require(msg.sender == lead.agent || msg.sender == lead.architect || hasRole(DEFAULT_ADMIN_ROLE, msg.sender), "Unauthorized");

        lead.status = status;
        emit StatusUpdated(leadId, status);
    }

    function _calculateScore(uint256 budgetSAR, uint8 paysId, uint8 urgence) internal pure returns (uint8) {
        uint8 budgetScore = uint8(budgetSAR / 1e15);
        uint8 total = budgetScore + paysId + urgence;
        return total > 100 ? 100 : total;
    }

    function getLead(uint256 id) external view returns (Lead memory) {
        require(leadExists[id], "Lead does not exist");
        return leads[id];
    }

    function getLeadsCount() external view returns (uint256) {
        return leads.length;
    }
}
