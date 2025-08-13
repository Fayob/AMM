const { ethers } = require("hardhat")

describe("Pool", () => {
  it("Testing pool", async () => {
    const [owner, account1] = ethers.getSigners()
    const Pool = await ethers.getContractFactory("Pool")

    const initialSupply = 200
    const slope = 1

    const pool = await Pool.deploy(initialSupply, slope)
    const tokenPrice = await pool.calculateTokenPrice()
  })
})