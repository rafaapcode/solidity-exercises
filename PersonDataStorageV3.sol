// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract PersonDataStorageV3 {
    enum GradeStatus {
        Approved,
        Reproved,
        Zero,
        Undefined
    }

    struct Person {
        string name;
        uint256 age;
        bool brazilian;
        GradeStatus gradeStatus;
    }

    Person public p;

    constructor() {
        p.name = "Jeremias";
        p.age = 10;
        p.brazilian = true;
        p.gradeStatus = GradeStatus.Undefined;
    }

    function setName(string memory _name) public  {
        p.name = _name;
    }

    function setAge(uint256 _age) public  {
        p.age = _age;
    }

    function setBrazilian() public  {
        p.brazilian = !p.brazilian;
    }

    function updateGradeStatus(uint256 _value) public  {
        if(_value <= 10 && _value >=0) {
            if(_value >= 7) {
                p.gradeStatus = GradeStatus.Approved;
            } else if(_value < 7 && _value > 0) {
                p.gradeStatus = GradeStatus.Reproved;
            } else {
                p.gradeStatus = GradeStatus.Zero;
            }
        } else {
            p.gradeStatus = GradeStatus.Undefined;
        }
        
    }
}