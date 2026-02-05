// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/math/SafeMath.sol";

contract SuperPool {
    using SafeMath for uint256;

    uint256 public totalAssets;
    uint256 public totalShares;

    function convertToShares(uint256 depositAmount) external view returns (uint256 shares) {
        require(totalAssets != 0, "Total assets must be greater than zero");
        shares = depositAmount.mul(totalShares).div(totalAssets);
    }
}
