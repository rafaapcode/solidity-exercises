// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract ScholarHistory {
    string public gradesStatus;

    constructor() {
        gradesStatus = "empty";
    }

    function updateGradeStatus(int _value) public {
        if(_value < 0 || _value > 10) {
            gradesStatus = "error";
        } else {
            if(_value >= 7){
                gradesStatus = "Approved";
            } else if(_value == 0) {
                gradesStatus = "Zero";
            } else {
                gradesStatus = "Reproved";
            }
        }
    }
}
