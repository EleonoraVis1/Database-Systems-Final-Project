USE NoImaginationRestaurant;

-- User Story 6: Customer places an order with multiple meals

-- Scenario: Customer 400 (already seated, has a PreferredCategory) starts an order.
SET @customerID = 400;
SET @initialOrderID = 513;  -- choose an unused OrderID


-- Step 1: Personalize: Show meals from the customer's preferred menu using SelectMenu()
SELECT SelectMenu(@customerID) AS PreferredMenuID;  
SELECT m.MealID, m.MealName, m.Price, m.EnergyValue
FROM Meal m
WHERE m.MenuID = SelectMenu(@customerID)
ORDER BY m.Price;

-- Step 2: Create/open a new order for the customer
CALL OpenOrder(@initialOrderID, @customerID);

-- Verify order
SELECT OrderID, TableID, CustomerID, OrderDateTime
FROM CustomerOrder
WHERE OrderID = @initialOrderID;

-- Step 3: Customer selects first set of meals with quantities
-- Add 1 Vegan Curry (MealID 100) and 2 Vegetarian Stir-Fry (MealID 103)
CALL AddMealToOrder(@initialOrderID, 100, 1);
CALL AddMealToOrder(@initialOrderID, 103, 2);


-- Step 4: Customer adds more variety before submitting (add 1 Gluten-Free Pasta - MealID 101)
CALL AddMealToOrder(@initialOrderID, 101, 1);


-- Step 5: Final order summary with total
SELECT om.OrderID, om.MealID, m.MealName, om.Quantity, m.Price, (om.Quantity * m.Price) AS Subtotal
FROM OrderMeal om
JOIN Meal m ON om.MealID = m.MealID
WHERE om.OrderID = @initialOrderID
ORDER BY om.MealID;


SELECT @initialOrderID AS OrderID,
			 SUM(om.Quantity * m.Price) AS TotalAmount
FROM OrderMeal om
JOIN Meal m ON om.MealID = m.MealID
WHERE om.OrderID = @initialOrderID;


