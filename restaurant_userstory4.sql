USE noimaginationrestaurant;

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