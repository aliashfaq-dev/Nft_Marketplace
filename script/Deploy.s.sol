// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "../contracts/Factory.sol";

interface Vm {
    function startBroadcast() external;
    function stopBroadcast() external;
}

contract DeployFactory {
    Vm private constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));

    function run() external returns (Factory factory) {
        vm.startBroadcast();
        factory = new Factory();
        vm.stopBroadcast();
    }
}
