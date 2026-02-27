// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentAge {
   int public age;
   string public institution;
 
    constructor() {
        age = 10;
        institution = "sagar";
    }

    function setMessage(int newAge) public {
        age = newAge;
    }
    function setName(string memory newName) public {
        institution = newName;
    }
    

    function getMessage() public view returns (int newAge) {
        return age;
    }
     function getName() public view returns (string memory newName) {
        return institution;
    }
}