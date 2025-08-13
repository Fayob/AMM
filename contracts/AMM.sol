// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.0;

import "@openzeppekin/contract/token/ERC20/IERC20.sol";


contract AMM {
  IERC20 public token0;
  IERC20 public token1;
  uint256 public reserve0;
  uint256 public reserve1;
  uint256 public totalSupply;

  mapping(address => uint256) public balanceOf;

  constructor(address _token0, address _token1) {
    token0 = IERC20(_token0);
    token1 = IERC20(_token1);
  }

  function _mint(address _to, uint256 amount) private {
    balanceOf[_to] += amount;
    totalSupply += amount;
  }

  function _burn(address _to, uint256 amount) private {
    balanceOf[_to] -= amount;
    totalSupply -= amount;
  }

  function _update(uint _reserve0, uint _reserve1) private {
    reserve0 = _reserve0;
    reserve1 = _reserve1;
  }

  function swap(address _tokenIn, uint256 amountIn) external returns(uint256 amountOut) {
    require(_tokenIn == address(token0) || _tokenIn == address(token1), "Invalid token provided");
    require(amountIn > 0, "Amount in must be greater than zero");

    bool isToken0 = _tokenIn == address(token0);
    (IERC20 tokenIn, IERC20 tokenOut, uint reserveIn, uint reserveOut) = isToken0 ? 
    (token0, token1, reserve0, reserve1) : (token1, token0, reserve1, reserve0);

    require(tokenIn.transferFrom(msg.sender, address(this), amountIn), "Transfer failed");

    // Calculate amount of token going out
    // ydx / (x + dx) = dy
    uint amountInAfterDeductingFee = (amountIn * 997) / 1000;
    amountOut = (reserveOut * amountInAfterDeductingFee) / (reserveIn + amountInAfterDeductingFee);

    tokenOut.transfer(msg.sender, amountOut);

    _update(
      token0.balanceOf(address(this)),
      token1.balanceOf(address(this))
    );
  }

  function addLiquidity() external {

  }

  function removeLiquidity() external {

  }
}
