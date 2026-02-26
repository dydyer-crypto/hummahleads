// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract SmartMatch {
    struct AgentStats {
        uint8 conversionRate; // %
        uint256 totalLeads;
        uint256 commissions;
    }

    mapping(address => AgentStats) public agentStats;

    mapping(uint8 => address[]) public paysAgents; // paysId => agents

    event LeadMatched(address indexed bestAgent, uint8 confidence);
    event StatsUpdated(address indexed agent, uint8 conversionRate, uint256 totalLeads, uint256 commissions);

    function smartMatchLead(uint256 budget, string calldata ville, uint8 pays) external view returns (address bestAgent, uint8 confidence) {
        // mock IA matching
        address[] storage agents = paysAgents[pays];
        if (agents.length == 0) return (address(0), 0);

        // simple best by conversionRate
        bestAgent = agents[0];
        for (uint i = 1; i < agents.length; i++) {
            if (agentStats[agents[i]].conversionRate > agentStats[bestAgent].conversionRate) {
                bestAgent = agents[i];
            }
        }
        confidence = 92; // mock
    }

    function updateAgentStats(address agent, uint8 conversionRate, uint256 totalLeads, uint256 commissions) external {
        agentStats[agent] = AgentStats({
            conversionRate: conversionRate,
            totalLeads: totalLeads,
            commissions: commissions
        });
        emit StatsUpdated(agent, conversionRate, totalLeads, commissions);
    }

    function registerAgent(uint8 pays) external {
        paysAgents[pays].push(msg.sender);
    }
}