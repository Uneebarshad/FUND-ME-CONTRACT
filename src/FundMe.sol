// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FundMe {
    address public owner;
    uint256 public constant MINIMUM_ETH = 0.5 ether;

    mapping(address => uint256) public amountFunded;
    address[] public funders;

    constructor() {
        owner = msg.sender;
    }

    function fund() public payable {
        require(msg.value >= MINIMUM_ETH, "Minimum 0.5 ETH");
        funders.push(msg.sender);
        amountFunded[msg.sender] += msg.value;
    }

    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");

        for (uint256 i = 0; i < funders.length; i++) {
            amountFunded[funders[i]] = 0;
        }
        funders = new address[](0);

        (bool success, ) = payable(owner).call{value: address(this).balance}("");
        require(success, "Withdraw failed");
    }

    receive() external payable {
        fund();
    }
}
