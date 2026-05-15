const { ethers } =
    require("hardhat");

async function main() {

    const proxy =
      "0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512";

    const token =
      await ethers.getContractAt(
          "TokenV1",
          proxy
      );

    console.log(
        "Name:",
        await token.name()
    );

    console.log(
        "Supply:",
        ethers.formatEther(
            await token.totalSupply()
        )
    );

    await token.mint(
        "0x000000000000000000000000000000000000dead",
        ethers.parseEther("100")
    );

    console.log(
        "Minted"
    );
}

main();