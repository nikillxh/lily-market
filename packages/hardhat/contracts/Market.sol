// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "prb-math/contracts/PRBMathSD59x18.sol";

contract Market {
// Resolution variables
    uint256 public deadline;
    bool public marketResolved;
    uint256 internal winT;
    uint256 internal losingShares;

// Variables
    using PRBMathSD59x18 for int256;
    int256 public constant B = 1e18;

// Construction
    address public proposer;
    string public source;

// Trader definition
    mapping (address => uint256) public traderCapital;
    mapping (address => mapping(uint256 trackID => uint256)) public traderTotalVolume;
    mapping (address => mapping(uint256 trackID => uint256)) public traderShare;

// Market info
    string public marketName;
    Track[] public tracks;
    uint256 public totalVolume;
    uint256 public totalStaked;

// Market definition
    struct Track {
        uint256 id;
        uint256 volume;
        uint256 shares;
        string marketTrack;
    }

// Construction
    function createDefaultMarket(string memory _marketTrack, uint256 _id) public pure 
    returns (Track memory) {
    return Track({
        id: _id,
        volume: 0,
        shares: 0,
        marketTrack: _marketTrack
    });
    }

    constructor (string memory _marketName, string[] memory _marketTracks, address _proposer, uint256 _deadline, string memory _source) {
        tracks.push(createDefaultMarket("", 0));
        for (uint256 i = 1; i <= _marketTracks.length; i++) {
            tracks.push(createDefaultMarket(_marketTracks[i-1], i));
        }
        proposer = _proposer;
        deadline = block.timestamp + _deadline;
        marketName = _marketName;
        source = _source;
    }

// Market & Tracks Info
    function timeLeft() public view returns (uint256) {
        if (deadline >= block.timestamp) { return (deadline - block.timestamp);}
        else {return 0;}
    }

    function trackVolume(uint256 trackID) public view returns (uint256) {
        require(trackID > 0 && trackID < tracks.length, "Not a valid track!");
        return (tracks[trackID].volume);
    }

// Market status modifiers
    modifier marketOnline() {
        require(!marketResolved, "Market Resolved!");
        require(block.timestamp < deadline, "Resolve Market!");
        _;
    }

    modifier marketEnded() {
        require(marketResolved, "Market Resolved!");
        _;
    }

// User staking credits
    function investVolume() public payable {
        require (msg.value > 0, "Send some credits");
        traderCapital[msg.sender] += msg.value;
    }

// User voting
    function buy(uint256 trackID, uint256 amount) public marketOnline returns (bool) {
        uint256 price = buyCalculate(trackID);
        require(amount >= price, "Insufficient funds!");
        require(traderTotalVolume[msg.sender][trackID] >= amount, "Not enuf shares");
        traderCapital[msg.sender] -= price;
        traderShare[msg.sender][trackID] += 1;
        traderShare[msg.sender][trackID] += 1;
        tracks[trackID].shares += 1;
        tracks[trackID].volume += price;
        totalVolume += price;
        
        return true;
    }

    function buyCalculate(uint256 trackID) public view marketOnline 
    returns (uint256) {
        uint256 shares = tracks[trackID].shares;
        if (shares > 30) {return 1000;}
        uint256 price = (shares * shares) + 100;
        return price;
    }

// Resolve
    function resolveMarket(uint256 _trackID) public marketOnline {
        require(block.timestamp >= deadline, "Deadline not hit");
        marketResolved = true;

        losingShares = totalVolume - tracks[_trackID].volume;
        winT = _trackID;
    }

// Withdraw
    function withDraw() public marketEnded returns (bool) {
        uint256 shares = traderShare[msg.sender][winT];
        uint256 payout = (shares * losingShares) / tracks[winT].shares;

        traderShare[msg.sender][winT] = 0;

        uint256 amount = shares + payout;
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Failed to withdraw");
        return success;
    }
}