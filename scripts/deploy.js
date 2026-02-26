const { ethers, upgrades } = require("hardhat");

async function main() {
    const [deployer] = await ethers.getSigners();

    console.log("Deploying contracts with the account:", deployer.address);

    console.log("Account balance:", (await ethers.provider.getBalance(deployer.address)).toString());

    // LeadTracker UUPS
    const LeadTracker = await ethers.getContractFactory("LeadTracker");
    const leadTracker = await upgrades.deployProxy(LeadTracker, [deployer.address]);
    await leadTracker.waitForDeployment();
    console.log("LeadTracker:", await leadTracker.getAddress());

    const UmmahMerchantSecret = await ethers.getContractFactory("UmmahMerchantSecret");
    const ummahMerchantSecret = await UmmahMerchantSecret.deploy(deployer.address);
    await ummahMerchantSecret.waitForDeployment();
    console.log("UmmahMerchantSecret:", await ummahMerchantSecret.getAddress());

    const RentabiliteOIC = await ethers.getContractFactory("RentabiliteOIC");
    const rentabiliteOIC = await RentabiliteOIC.deploy();
    await rentabiliteOIC.waitForDeployment();
    console.log("RentabiliteOIC:", await rentabiliteOIC.getAddress());

    const QuantumAIAA = await ethers.getContractFactory("QuantumAIAA");
    const quantumAIAA = await upgrades.deployProxy(QuantumAIAA, [deployer.address]);
    await quantumAIAA.waitForDeployment();
    console.log("QuantumAIAA:", await quantumAIAA.getAddress());

    const LEADtoken = await ethers.getContractFactory("LEADtoken");
    const leadtoken = await upgrades.deployProxy(LEADtoken, [deployer.address]);
    await leadtoken.waitForDeployment();
    console.log("LEADtoken:", await leadtoken.getAddress());

    const SmartMatch = await ethers.getContractFactory("SmartMatch");
    const smartMatch = await SmartMatch.deploy();
    await smartMatch.waitForDeployment();
    console.log("SmartMatch:", await smartMatch.getAddress());
}

main()
    .then(() => process.exit(0))
    .catch((error) => {
        console.error(error);
        process.exit(1);
    });
}
