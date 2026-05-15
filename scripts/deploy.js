const { ethers, upgrades } =
    require("hardhat");

async function main() {

    const Token =
        await ethers.getContractFactory(
            "TokenV1"
        );

    const token =
        await upgrades.deployProxy(
            Token,
            [],
            {
                initializer:
                    "initialize",
                kind: "uups"
            }
        );

    await token.waitForDeployment();

    console.log(
        "Proxy:",
        await token.getAddress()
    );
}

main();
