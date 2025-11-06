// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.0 <0.9.0;

contract Lottery {
    address payable[] public players;
    address public manager;

    constructor() {
        manager = msg.sender;
    }

    receive() external payable {
        require(msg.value == 0.1 ether, "You must send exactly 0.1 ETH");
        players.push(payable(msg.sender));
    }

    function getBalance() public view returns (uint) {
        require(msg.sender == manager, "You are not the manager");
        return address(this).balance;
    }

    function random() internal view returns (uint) {
        // Updated for Solidity 0.8.28
        return uint(keccak256(abi.encodePacked(block.prevrandao, block.timestamp, players.length)));
    }

    function pickWinner() public {
    require(msg.sender == manager, "Only manager can call this");
    require(players.length >= 3, "Need at least 3 players");

    uint r = random();
    uint index = r % players.length;
    address payable winner = players[index];

    winner.transfer(getBalance());

    // ✅ Clears the array properly
    delete players;
    }
}