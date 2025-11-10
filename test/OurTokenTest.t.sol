// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;
import {Test} from "forge-std/Test.sol";
import {DeployToken} from "../script/DeployToken.s.sol";
import {ZeroSevenAlToken} from "../src/ZeroSevenAl.sol";

contract OurTokenTest is Test{
    ZeroSevenAlToken public token;
    DeployToken public deployer;

    address jerry = makeAddr("jerry");
    address mariah = makeAddr("mariah");

    uint256 public constant STARTING_BALANCE = 100 ether;
    function setUp() public {
     deployer = new DeployToken();
     token = deployer.run();


     vm.prank(msg.sender);
     token.transfer(jerry, STARTING_BALANCE);
    }

    function testJerryBalance() public view{
        assertEq(STARTING_BALANCE, token.balanceOf(jerry));
    }
    
    function testAllowanceWorks() public {
        uint256 initialAllowance = 1000;

        // Jerry approves Mariah to spend tokens on his behalf
        vm.prank(jerry);
        token.approve(mariah, initialAllowance);

        uint256 transferAmount = 500;

        vm.prank(mariah);
        token.transferFrom(jerry, mariah, transferAmount);

        assertEq(token.balanceOf(mariah), transferAmount);
        assertEq(token.balanceOf(jerry), STARTING_BALANCE - transferAmount);
    }
}