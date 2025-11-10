// SPDX-License-Identifier: MIT 
pragma solidity ^0.8.19;
import { ERC20 } from"@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract ZeroSevenAlToken is ERC20 {
    constructor(uint256 _initialSupply) ERC20("ZeroSevenAlToken", "Z7AL") {
        _mint(msg.sender, _initialSupply);
    }
}