USE noimaginationrestaurant;

-- User Story 1: Customer wants detailed dish information


-- Scenario: Customer enters restaurant and asks about dish MealID 100 (Vegan Curry)(Could be any dish)

-- Step 1: Customer asks for the dish description

SELECT SeeMealDescription(100) AS 'Description';

-- Step 2: Customer asks for the price
SELECT SeeMealPrice(100) AS 'Price ($)';

-- Step 3: Customer asks for the energy/calorie content
SELECT SeeMealEnergyValue(100) AS 'Energy Value (calories)';

-- Step 4: Customer asks what ingredients are in the dish
SELECT IngredientName AS 'Ingredients'
FROM Ingredient
WHERE MealID = 100;

-- Step 5: Customer wants to know how popular/often ordered this dish is
SELECT COUNT(*) AS 'Times Ordered'
FROM OrderMeal
WHERE MealID = 100;