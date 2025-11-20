// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/**
 * @title AccessRegistry
 * @author ZerosAndOnes
 * @notice This contract manages role-based access control for different addresses with gas-optimized storage.
 * @dev Uses enum + mapping for efficient role management.
 */

contract AccessRegistry {

    // Errors
    error Unauthorized(address account);
    error InvalidRole();
    error ZeroAddress();

    // Events
    event RoleAssigned(address indexed account, Role indexed role);

    // Enum
    enum Role {
        None,        //0    Default
        User,        //1
        Admin,       //2
        Moderator    //3
    }
    // State Variables
    address private immutable i_owner;

    // Mappings
    mapping(address => Role) private roles;

    // Modifiers
    modifier onlyOwner() {
        if (msg.sender != i_owner) {
            revert Unauthorized(msg.sender);
        }        
        _;
    }

    modifier onlyRole(Role _role) {
        if (roles[msg.sender] != _role) {
            revert Unauthorized(msg.sender);
        }
        _;
    }

    // Constructor
    constructor() {
        i_owner = msg.sender;
        roles[msg.sender] = Role.Admin;
        emit RoleAssigned(msg.sender, Role.Admin);
    }

    // External Functions
    /**
     * @notice Assign a role to an address
     * @param account Address to assign role to
     * @param role Role to assign
     */
    function setRole(address account, Role role) external onlyOwner {
        if (account == address(0)) {
            revert ZeroAddress();
        }
        if (uint(role) > 3) {
            revert InvalidRole();
        }

        roles[account] = role;
        emit RoleAssigned(account, role);
    }

    // View Functions
    /**
     * @notice Get role of an address
     * @param account Address to query
     * @return Role of the account
     */
    function getUserRole(address account) external view returns (Role) {
        return roles[account];
    }

}