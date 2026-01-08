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







-- User Story 2: Customer wants to see dishes by dietary category


-- Scenario: A Vegan customer enters and wants to see all Vegan dishes in one place

-- Step 1: Customer identifies their preferred category (Vegan in this example)
SET @preferredCategory = 'Vegan';
-- Could be any category, which includes dairy-free,

-- Step 2: View all dishes from the Vegan menu category
SELECT 
    m.MealID,
    m.MealDescription AS 'Dish',
    m.Price AS 'Price ($)',
    m.EnergyValue AS 'Calories',
    mn.Category AS 'Category'
FROM Meal m
JOIN Menu mn ON m.MenuID = mn.MenuID
WHERE mn.Category = @preferredCategory
ORDER BY m.Price;

-- Alternative: Personalized menu for a registered customer using SelectMenu function
-- Example: Customer 400 views their preferred category menu
SELECT 
    m.MealID,
    m.MealDescription AS 'Dish',
    m.Price AS 'Price ($)',
    m.EnergyValue AS 'Calories'
FROM Meal m
WHERE m.MenuID = SelectMenu(400)
ORDER BY m.Price;







-- User Story 3: Customer with allergy wants to filter meals

-- Scenario: Customer with Coconut Milk allergy uses digital menu to filter safe meals

-- Step 1: Customer specifies their allergen (Coconut Milk in this example)
-- Need to implement peanut allergy still
SET @allergenName = 'Coconut Milk';

-- Step 2: View all meals that do NOT contain the specified allergen
SELECT 
    m.MealID,
    m.MealDescription AS 'Dish',
    m.Price AS 'Price ($)',
    m.EnergyValue AS 'Calories',
    mn.Category AS 'Category'
FROM Meal m
JOIN Menu mn ON m.MenuID = mn.MenuID
WHERE m.MealID NOT IN (
    SELECT DISTINCT i.MealID
    FROM Ingredient i
    WHERE i.IngredientName = @allergenName
)
ORDER BY mn.Category, m.Price;

-- Alternative: For a registered customer with known allergies in the system
-- Example: Customer 400 (allergic to Coconut Milk per Allergy table) sees safe meals
CALL GetSafeMealsForCustomer(400);




-- User Story 4: Customer reviews (read and write)

-- Scenario A: Customer wants to read reviews before going
-- Read all reviews (highest rated first) using existing view
SELECT ReviewID, Rating, ReviewText, Summary
FROM AllReviews;



-- Customer wants to read reviews related to a specific meal before ordering
-- Example: Show reviews from customers who have ordered MealID 101 (Gluten-Free Pasta)
-- Note: Reviews are general; this filters reviews by customers who ordered the meal.
SELECT 
    r.ReviewID,
    r.Rating,
    r.ReviewText,
    r.Summary,
    om.MealID
FROM Review r
JOIN CustomerOrder co ON r.CustomerID = co.CustomerID
JOIN OrderMeal om ON co.OrderID = om.OrderID
WHERE om.MealID = 101
ORDER BY r.ReviewID DESC;

-- quick context for the meal being checked
SELECT SeeMealDescription(101) AS 'Meal Description', SeeMealPrice(101) AS 'Price ($)';

-- SCustomer leaves a review using existing procedure and trigger
-- Example: Customer 400 leaves a 5-star review about their experience
CALL WriteAReview(400, 5, 'Fantastic service and delicious food!');

-- Verify the new review appears
SELECT ReviewID, Rating, ReviewText, Summary
FROM AllReviews;






-- User Story 5: Assign a table and a single waiter to a new arriving customer

-- Scenario: New customer arrives preferring Pescatarian dishes and is seated with one waiter
SET @newCustomerID = 412; -- unused ID after existing 411
SET @preferredCategory = 'Pescatarian';

-- Step 1: Assign available table and waiter (procedure picks first free table and first free waiter)
CALL AssignTableAndWaiterToCustomer(@newCustomerID, @preferredCategory);

-- Step 2: Verify the assignment (exactly one table and one waiter)
SELECT c.CustomerID, c.PreferredCategory, c.TableID, c.WaiterID, w.WaiterName
FROM Customer c
JOIN Waiter w ON c.WaiterID = w.WaiterID
WHERE c.CustomerID = @newCustomerID;

-- Step 3: Show that only this waiter serves this new customer record
SELECT DISTINCT c.WaiterID, w.WaiterName
FROM Customer c
JOIN Waiter w ON c.WaiterID = w.WaiterID
WHERE c.CustomerID = @newCustomerID;



-- Step 4: Customer places an order after being seated
SET @newOrderID = 512;
CALL CreateNewOrder(@newOrderID, @newCustomerID);

-- Step 5: Verify the order was created with correct table and waiter
SELECT co.OrderID, co.CustomerID, co.TableID, co.WaiterID, co.OrderDateTime, w.WaiterName
FROM CustomerOrder co
JOIN Waiter w ON co.WaiterID = w.WaiterID
WHERE co.OrderID = @newOrderID;
