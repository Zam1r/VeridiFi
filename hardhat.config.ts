import { HardhatUserConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-toolbox";
import * as dotenv from "dotenv";

dotenv.config();

// Helper function to validate and format private key
function getPrivateKey(): string[] {
  const privateKey = process.env.PRIVATE_KEY;
  
  if (!privateKey) {
    console.warn("⚠️  PRIVATE_KEY not found in .env file. Deployments will fail without it.");
    return [];
  }
  
  // Remove 0x prefix if present
  const cleanKey = privateKey.startsWith("0x") ? privateKey.slice(2) : privateKey;
  
  // Validate length (should be 64 hex characters = 32 bytes)
  if (cleanKey.length !== 64) {
    throw new Error(
      `Invalid PRIVATE_KEY length: expected 64 hex characters (32 bytes), got ${cleanKey.length}. ` +
      `Make sure your .env file has: PRIVATE_KEY=your_64_character_hex_key`
    );
  }
  
  // Return with 0x prefix (Hardhat expects this format)
  return [`0x${cleanKey}`];
}

const config: HardhatUserConfig = {
  solidity: "0.8.20",
  networks: {
    coston2: {
      url: "https://coston2-api.flare.network/ext/C/rpc",
      accounts: getPrivateKey(),
      chainId: 114,
    },
  },
};

export default config;