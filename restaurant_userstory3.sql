USE noimaginationrestaurant;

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