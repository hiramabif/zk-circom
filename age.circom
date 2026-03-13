pragma circom 2.2.3;

include "node_modules/circomlib/circuits/comparators.circom";

template age(n){
    signal input userAge;
    signal output isEligible;

    component ageCheck = GreaterThan(8);
    ageCheck.in[0] <== userAge;
    ageCheck.in[1] <== n;
    isEligible <== ageCheck.out;

}

component main = age(18);