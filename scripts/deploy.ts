import { ethers } from "hardhat";

async function main() {
  console.log("Deploying VeridiFiCore...");

  const VeridiFiCore = await ethers.getContractFactory("VeridiFiCore");
  const veridiFi = await VeridiFiCore.deploy();

  await veridiFi.waitForDeployment();

  console.log(`VeridiFiCore deployed to: ${await veridiFi.getAddress()}`);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});