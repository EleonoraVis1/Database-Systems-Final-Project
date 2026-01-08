USE noimaginationrestaurant;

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

-- Alternative 2: Use SeeMeals procedure for a specific menu ID
-- Example: View all meals from Vegan menu (MenuID 1)
-- Note: This returns only MealName and Price (simpler output than above queries)
CALL SeeMeals(1);