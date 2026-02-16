// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ResourceBooking {
    address public contractOwner;

    enum BookingStatus { Active, Cancelled }

    struct Resource {
        uint id;
        string name;
        address owner;
        bool isActive;
    }

    struct Booking {
        uint id;
        uint resourceId;
        address user;
        uint startDate;
        uint endDate;
        BookingStatus status;
    }

    Resource[] public resources;
    Booking[] public bookings;

    constructor() {
        contractOwner = msg.sender;
    }

    
    modifier onlyContractOwner() {
        require(msg.sender == contractOwner, "Not an owner");
        _;
    }

 
    function addResource(string memory _name) external onlyContractOwner {
        resources.push(Resource(resources.length, _name, msg.sender, true));
    }

  
    function toggleResourceStatus(uint _id) external onlyContractOwner {
        resources[_id].isActive = !resources[_id].isActive;
    }


    function bookResource(uint _resourceId, uint _start, uint _end) external {
        require(resources[_resourceId].isActive, "Resource is not active");
        require(_start < _end, "Invalid time range");
        
        bookings.push(Booking(bookings.length, _resourceId, msg.sender, _start, _end, BookingStatus.Active));
    }

    //===
    function cancelBooking(uint _bookingId) external {
        require(bookings[_bookingId].user == msg.sender, "Not your booking");
        bookings[_bookingId].status = BookingStatus.Cancelled;
    }
    function getResourcesCount() external view returns (uint) {
        return resources.length;
    }
    function secondsToDays(uint _seconds) public pure returns (uint) {
        return _seconds / 86400;
    }
}