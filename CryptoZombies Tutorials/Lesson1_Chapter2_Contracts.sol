// SPDX-License-Identifier: UNLICENSED 
// CryptoZombies Tutorials - Chapter 1: Lesson Overview
pragma solidity >=0.8.33; //1. Enter solidity version here

//2. Create contract here - Chapter 2: Contracts
contract ZombieFactory {

    // 1. Declare your event here - Chapter 13: Events
    event NewZombie(uint zombieId, string name, uint dna);

    //start here - Chapter 3: State Variables & Integers
    uint dnaDigits = 16;

    //start here - Chapter 4: Math Operations
    uint dnaModulus = 10 ** dnaDigits;

    // start here - Chapter 5: Structs
    struct Zombie {
        string name;
        uint dna;
    }

    // start here - Chapter 6: Arrays
    Zombie[] public zombies;

    /** // start here - Chapter 7: Function Declarations
    function createZombie(string memory _name, uint _dna) public {
        // start here - Chapter 8: Working With Structs and Arrays
        zombies.push(Zombie(_name, _dna));

    } 

    // Chapter 9: Private / Public Functions
    function _createZombie(string memory _name, uint _dna) private {
        zombies.push(Zombie(_name, _dna));
    }  **/

    // Modify the first line of the _createZombie function - Chapter 13: Events
    function _createZombie(string memory _name, uint _dna) private {
        uint id = zombies.push(Zombie(_name, _dna)) - 1; // 2. Store the result of `zombies.push(...) - 1` in a `uint` called `id`
        
	    // 3. Fire the new event
        emit NewZombie(id, _name, _dna);
    }


    // start here - Chapter 10: More on Functions
    function _generateRandomDna(string memory _str) private view returns (uint){

        // start here - Chapter 11: Keccak256 and Typecasting
        uint rand = uint(keccak256(abi.encodePacked(_str)));

        return rand % dnaModulus;
    }

    // start here - Chapter 12: Putting It Together
    function createRandomZombie(string memory _name) public {
        uint randDna = _generateRandomDna(_name);
        _createZombie(_name, randDna);
    }

}