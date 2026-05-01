// SPDX-License-Identifier: MIT
pragma solidity 0.8.33;

contract ERC20 {

    // name
    string private Name;
    string private Symbol;
    uint256 private TotalSupply;
    // ADEWALE // ADE // 1 e 18

    mapping (address => uint256) public balanceOf;
    constructor(string memory _name, string memory _symbol, uint256 _totalSupply) {
        Name = _name;
        Symbol = _symbol;
        TotalSupply = _totalSupply;

        mint(_totalSupply, 18);
    }
    function name() public view returns (string memory ) {
        return Name;
    }

    function symbol() public view returns (string memory) {
        return Symbol;
    }

    function totalSupply() public view returns (uint256) {
        return TotalSupply;
    }

    function transfer(address _to, uint256 _value) public returns (bool success) {
        // transfering value from this contract to _to 
        balanceOf[address(this)] = balanceOf[address(this)] - _value;
        balanceOf[_to] = balanceOf[_to] + _value;

        return true;
    }
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        // transfering value from _from to _to
        balanceOf[_from] = balanceOf[_from] - _value;
        balanceOf[_to] = balanceOf[_to] + _value;

        return true;
    }

    function mint(uint256 value, uint8 decimal) public { // remeber decimal is either 18 or 6
        // 500k
        uint256 amountToMint = value * (10 ** decimal);
        balanceOf[address(this)] += amountToMint;
        TotalSupply += amountToMint;
    }
}