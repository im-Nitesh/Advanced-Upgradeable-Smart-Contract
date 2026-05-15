const { ethers, upgrades } =
    require("hardhat");

async function main() {

    const proxy =
      "0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512";

    const TokenV4 =
        await ethers.getContractFactory(
            "TokenV4"
        );

    const upgraded =
        await upgrades.upgradeProxy(
            proxy,
            TokenV4
        );

    await upgraded.initializeV4();

    console.log(
        "V4 Upgraded"
    );
}

main();