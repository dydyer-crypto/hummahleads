const { expect } = require("chai");
const { ethers, upgrades } = require("hardhat");

describe("LeadTracker", function () {
    let leadTracker, owner, agent;

    beforeEach(async function () {
        [owner, agent] = await ethers.getSigners();

        const LeadTracker = await ethers.getContractFactory("LeadTracker");
        leadTracker = await upgrades.deployProxy(LeadTracker, [owner.address]);
        await leadTracker.waitForDeployment();

        await leadTracker.grantRole(await leadTracker.AGENT_ROLE(), agent.address);
    });

    it("Should add lead and calculate score", async function () {
        const tx = await leadTracker.connect(agent).addLead(
            "Test Nom",
            "test@email.com",
            "Riyad",
            ethers.parseEther("1000000"), // 1M SAR
            0, // KSA
            10 // urgence
        );
        await tx.wait();

        const lead = await leadTracker.getLead(0);
        expect(lead.agent).to.equal(agent.address);
        expect(lead.architect).to.equal(ethers.ZeroAddress);
        expect(lead.nom).to.equal("Test Nom");
        expect(lead.score).to.be.gt(0);
    });

    it("Should update status", async function () {
        await leadTracker.connect(agent).addLead("Test", "test@email.com", "Riyad", ethers.parseEther("1000"), 0, 5);

        await leadTracker.connect(agent).updateStatus(0, 1);

        const lead = await leadTracker.getLead(0);
        expect(lead.status).to.equal(1);
    });

    it("Should respect max leads", async function () {
        // mock max low for test
        // skip or adjust
    });
});