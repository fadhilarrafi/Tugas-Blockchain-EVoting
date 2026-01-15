// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EVoting {
    mapping(address => bool) public hasVoted;
    uint public kandidatA;
    uint public kandidatB;

    function voteA() public {
        require(!hasVoted[msg.sender], "Already voted");
        hasVoted[msg.sender] = true;
        kandidatA++;
    }

    function voteB() public {
        require(!hasVoted[msg.sender], "Already voted");
        hasVoted[msg.sender] = true;
        kandidatB++;
    }
}
