const hre = require("hardhat");

async function main() {
    // Update with deployed LeadTracker address
    const leadTrackerAddress = "0x..."; // from deploy.js
    const [deployer] = await hre.ethers.getSigners();
    const leadTracker = await hre.ethers.getContractAt("LeadTracker", leadTrackerAddress);

    console.log("Starting load test - adding 100k leads...");
    let count = 0;
    for (let i = 0; i < 100000; i++) {
        try {
            const tx = await leadTracker.addLead(
                `Nom${i}`,
                `email${i}@test.com`,
                "Riyad",
                BigInt(1000 * 10 ** 18), // budget
                0, // pays
                5 // urgence
            );
            await tx.wait();
            count++;
            if (i % 1000 === 0) {
                console.log(`Progress: ${i}/100k leads added`);
            }
        } catch (error) {
            console.log(`Error at lead ${i}:`, error.message);
        }
    }
    console.log(`Load test complete: ${count} leads added successfully.`);
}

main().catch((error) => {
    console.error(error);
    process.exitCode = 1;
});