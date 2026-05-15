const { ethers, upgrades } =
    require("hardhat");

async function main() {

    const proxy =
      "0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512";

    const [owner] =
      await ethers.getSigners();

    const TokenV3 =
      await ethers.getContractFactory(
          "TokenV3"
      );

    const upgraded =
      await upgrades.upgradeProxy(
          proxy,
          TokenV3
      );

    await upgraded.initializeV3(
        owner.address
    );

    console.log(
        "V3 Upgraded"
    );
}

main();