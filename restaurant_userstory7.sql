USE NoImaginationRestaurant;

-- User Story 7: Bill a customer when finished eating

-- As a customer, I want to be billed once for my order.
-- The bill should show all meals, quantities, individual prices, and total.

-- Scenario A: Single customer pays for their own order

-- Customer at table has finished eating and clicks "Pay" on tablet

SET @orderID = 500;  -- Example: existing order from sample data

-- Step 1: Customer reviews their order before paying
SELECT 
    om.OrderID,
    om.MealID,
    m.MealName,
    om.Quantity,
    m.Price AS UnitPrice,
    (om.Quantity * m.Price) AS Subtotal
FROM OrderMeal om
JOIN Meal m ON om.MealID = m.MealID
WHERE om.OrderID = @orderID
ORDER BY om.MealID;

-- Step 2: Show order total before billing
SELECT 
    @orderID AS OrderID,
    SUM(om.Quantity * m.Price) AS TotalAmount
FROM OrderMeal om
JOIN Meal m ON om.MealID = m.MealID
WHERE om.OrderID = @orderID;

-- Step 3: Customer clicks "Pay" - generate bill using BillAnOrder procedure
CALL BillAnOrder(@orderID);

-- Step 4: Display the generated bill
SELECT b.BillID, b.OrderID, b.Amount AS TotalAmount
FROM Bill b
WHERE b.OrderID = @orderID;

-- Step 5: Show complete bill details with line items
SELECT 
    b.BillID,
    b.OrderID,
    om.MealID,
    m.MealName,
    om.Quantity,
    m.Price AS UnitPrice,
    (om.Quantity * m.Price) AS Subtotal,
    b.Amount AS TotalBillAmount
FROM Bill b
JOIN OrderMeal om ON b.OrderID = om.OrderID
JOIN Meal m ON om.MealID = m.MealID
WHERE b.OrderID = @orderID
ORDER BY om.MealID;


-- Scenario B: Multiple customers at same table, each pay separately

-- Table 200 has multiple customers who each created their own orders

SET @tableID = 200;

-- Step 1: View all orders at this table
SELECT 
    co.OrderID,
    co.CustomerID,
    co.OrderDateTime,
    COUNT(om.MealID) AS NumberOfMeals,
    SUM(om.Quantity * m.Price) AS OrderTotal
FROM CustomerOrder co
JOIN OrderMeal om ON co.OrderID = om.OrderID
JOIN Meal m ON om.MealID = m.MealID
WHERE co.TableID = @tableID
GROUP BY co.OrderID, co.CustomerID, co.OrderDateTime
ORDER BY co.OrderID;

-- Step 2: Each customer at the table pays for their order separately
-- Bill first order at table
SET @firstOrderAtTable = (SELECT MIN(OrderID) FROM CustomerOrder WHERE TableID = @tableID);
CALL BillAnOrder(@firstOrderAtTable);

-- Step 3: Show all bills generated for this table
SELECT 
    b.BillID,
    b.OrderID,
    co.CustomerID,
    co.TableID,
    b.Amount
FROM Bill b
JOIN CustomerOrder co ON b.OrderID = co.OrderID
WHERE co.TableID = @tableID
ORDER BY b.BillID;

-- Scenario C: Shared table order - one customer pays for everyone

-- If customers chose to create ONE shared order for the table

SET @sharedOrderID = 506;  -- Example: order shared by multiple customers at table

-- Step 1: Review complete shared order with all meals
SELECT 
    om.OrderID,
    om.MealID,
    m.MealName,
    om.Quantity,
    m.Price AS UnitPrice,
    (om.Quantity * m.Price) AS Subtotal
FROM OrderMeal om
JOIN Meal m ON om.MealID = m.MealID
WHERE om.OrderID = @sharedOrderID
ORDER BY om.MealID;

-- Step 2: Calculate total for shared order
SELECT 
    @sharedOrderID AS OrderID,
    SUM(om.Quantity * m.Price) AS TotalAmount
FROM OrderMeal om
JOIN Meal m ON om.MealID = m.MealID
WHERE om.OrderID = @sharedOrderID;

-- Step 3: Generate single bill for entire table
CALL BillAnOrder(@sharedOrderID);

-- Step 4: Display final bill for shared order
SELECT 
    b.BillID,
    b.OrderID,
    om.MealID,
    m.MealName,
    om.Quantity,
    m.Price AS UnitPrice,
    (om.Quantity * m.Price) AS Subtotal,
    b.Amount AS TotalBillAmount
FROM Bill b
JOIN OrderMeal om ON b.OrderID = om.OrderID
JOIN Meal m ON om.MealID = m.MealID
WHERE b.OrderID = @sharedOrderID
ORDER BY om.MealID;
