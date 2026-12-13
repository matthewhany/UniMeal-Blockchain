// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract UniMeal {
    address payable public immutable cafeteriaOwner;
    string public cafeteriaName;
    uint256 public mealInventory;
    uint256 public pricePerMeal; // Wei per whole meal credit
    uint256 public totalMealsSold;
    mapping(address => uint256) public mealBalance;

    event MealsPurchased(address indexed buyer, uint256 quantity, uint256 paidWei);
    event MealsTransferred(address indexed from, address indexed to, uint256 quantity);

    constructor(string memory _name, uint256 _initialMeals, uint256 _priceInEth) {
        require(_initialMeals > 0, "Initial inventory must be positive");
        require(_priceInEth > 0, "Price must be positive");
        cafeteriaOwner = payable(msg.sender);
        cafeteriaName = _name;
        mealInventory = _initialMeals;
        pricePerMeal = _priceInEth * 1 ether;
    }

    function restockMeals(uint256 _quantity) public {
        require(msg.sender == cafeteriaOwner, "Only cafeteria owner");
        require(_quantity > 0, "Quantity must be positive");
        mealInventory += _quantity;
    }

    function updatePriceInEth(uint256 _newPriceInEth) public {
        require(msg.sender == cafeteriaOwner, "Only cafeteria owner");
        require(_newPriceInEth > 0, "Price must be positive");
        pricePerMeal = _newPriceInEth * 1 ether;
    }

    function buyMeals(uint256 _quantity) public payable {
        require(msg.sender != cafeteriaOwner, "Owner cannot buy meals");
        require(_quantity > 0, "Quantity must be positive");
        require(mealInventory >= _quantity, "Insufficient meal inventory");
        require(msg.value == _quantity * pricePerMeal, "Send exact payment");

        mealInventory -= _quantity;
        mealBalance[msg.sender] += _quantity;
        totalMealsSold += _quantity;

        // A failed payment rolls back all three ledger updates.
        (bool paid, ) = cafeteriaOwner.call{value: msg.value}("");
        require(paid, "Cafeteria payment failed");
        emit MealsPurchased(msg.sender, _quantity, msg.value);
    }

    function transferMeals(address _to, uint256 _quantity) public {
        require(_to != address(0), "Zero address");
        require(_to != msg.sender, "Cannot transfer to self");
        require(_quantity > 0, "Quantity must be positive");
        require(mealBalance[msg.sender] >= _quantity, "Insufficient meal credits");

        // Transfer existing credits between addresses without charging ETH.
        mealBalance[msg.sender] -= _quantity;
        mealBalance[_to] += _quantity;
        emit MealsTransferred(msg.sender, _to, _quantity);
    }
}
