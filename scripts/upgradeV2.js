const { ethers, upgrades } =
    require("hardhat");

async function main() {

    const proxy =
      "0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512";

    const TokenV2 =
        await ethers.getContractFactory(
            "TokenV2"
        );

    const upgraded =
        await upgrades.upgradeProxy(
            proxy,
            TokenV2
        );

    await upgraded.initializeV2();

    console.log(
        "V2 Upgraded"
    );
}

main();