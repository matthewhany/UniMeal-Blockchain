# UniMeal | University Meal Trading System

## Project Overview

UniMeal is a blockchain-based university meal trading system developed using Solidity and Ethereum. It enables students to purchase and transfer meal credits through a smart contract.

## Features

- Purchase university meal credits.
- Transfer meal credits between students.
- Track student meal balances.
- Manage cafeteria meal inventory.
- Update meal prices.
- Validate transactions and payments.
- Record purchase and transfer events.

## Technologies Used

- Solidity 0.8.20
- Ethereum Blockchain
- Remix IDE
- Smart Contracts
- Remix Virtual Machine

## Project Files

| File | Description |
| --- | --- |
| UniMeal.sol | Smart contract source code |
| START_HERE.html | Execution guide |
| UniMeal_Project_Guide.pdf | Project documentation |

## Smart Contract Functions

- buyMeals(): Purchase meal credits.
- transferMeals(): Transfer meal credits.
- restockMeals(): Increase meal inventory.
- updatePriceInEth(): Update the meal price.
- mealBalance(): Check student meal balance.
- mealInventory(): Check available meals.
- totalMealsSold(): Check total meals sold.

## How to Run

1. Open [Remix IDE](https://app.remix.live/).
2. Upload the UniMeal.sol file.
3. Compile using Solidity 0.8.20.
4. Select Remix VM (Cancun).
5. Deploy the smart contract.
6. Test purchasing and transferring meals using simulated ETH.

## Demonstration Scenario

- Cafeteria: BUA University Cafeteria
- Initial Inventory: 100 meals
- Meal Price: 1 ETH (simulated)
- Purchased Meals: 2
- Transferred Meals: 1

### Expected Results

| Operation | Result |
| --- | --- |
| Remaining Inventory | 98 |
| Total Meals Sold | 2 |
| Account 2 Balance | 1 |
| Account 3 Balance | 1 |

## Project Documentation

[View Project Guide (PDF)](UniMeal_Project_Guide.pdf)

[View Smart Contract](UniMeal.sol)

## Course

DSC4103 - Blockchain Technology

## Project Purpose

Academic demonstration of blockchain technology and smart contract applications in university services.
