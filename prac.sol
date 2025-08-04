//SPDX-license
pragma solidity ^0.8.20;
 
contract vault{
    address public owner;
    uint256 public balance;
    uint256 public totalDeposits;
    uint256 public totalWithdrawals;

    constructor(){
        owner=msg.sender;
        balance=0;
       
    }


    function deposit(uint money) public returns(uint){
        require(owner==msg.sender,"unauthorised");
        balance+=money;
        return balance;
    }

    function withdraw(uint deduct) public returns(uint){
        balance-=deduct;
        return balance;
    }
}