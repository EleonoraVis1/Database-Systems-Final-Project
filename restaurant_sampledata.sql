USE NoImaginationRestaurant;

-- Listing MenuIDs from 1-99
INSERT INTO Menu (Category)
	VALUES 
    ('Vegan'),
    ('Gluten-Free'),
    ('Keto'),
    ('Vegetarian'),
    ('Low-Carb'),
    ('High-Protein'),
    ('Dairy-Free'),
    ('Pescatarian');

-- Listing MealIDs from 100-199
INSERT INTO Meal (MenuID, Price, EnergyValue, MealDescription)
	VALUES
	(1, 29.99, 540, 'A hearty vegan curry with chickpeas, coconut milk, and roasted vegetables in mild spices'),
	(2, 24.99, 620, 'Gluten-free pasta tossed with grilled chicken, spinach, and creamy garlic sauce, topped with herbs.'),
    (3, 25.99, 580, 'A keto bowl featuring avocado, egg, bacon, and spinach served with olive oil and feta cheese.'),
	(4, 17.49, 495, 'Classic vegetarian stir-fry with tofu, broccoli, carrots, and soy sauce served over brown rice.'),
    (5, 22.99, 430, 'Low-carb chicken lettuce wraps with avocado, diced peppers, and a touch of spicy mayo sauce.'),
	(6, 33.99, 790, 'High-protein steak plate served with sweet potatoes, green beans, and a light garlic butter sauce.'),
	(7, 23.49, 510, 'Creamy dairy-free coconut curry with vegetables, tofu, and a touch of ginger and turmeric.'),
    (8, 28.99, 650, 'Fresh grilled salmon with lemon butter sauce and a side of steamed vegetables and wild rice.'),
    (1, 26.49, 520, 'Vegan quinoa bowl with black beans, roasted corn, tomatoes, and lime-tahini dressing.'),
    (2, 27.99, 610, 'Gluten-free chicken alfredo with rice noodles, parmesan, and steamed broccoli.'),
    (3, 31.49, 570, 'Keto garlic shrimp bowl with zucchini noodles, parmesan shavings, and basil.'),
    (4, 19.99, 480, 'Vegetarian burrito bowl with beans, rice, peppers, onions, and salsa verde.'),
    (5, 21.99, 440, 'Low-carb turkey meatballs with marinara, spinach, and roasted mushrooms.'),
    (6, 34.99, 830, 'High-protein grilled pork chop served with mashed potatoes and sautéed asparagus.'),
    (7, 24.49, 495, 'Dairy-free vegetable ramen with tofu, bok choy, mushrooms, and ginger broth.'),
    (8, 30.99, 675, 'Pescatarian tuna steak served with couscous, arugula, and lemon herb dressing.'),
    (1, 24.99, 510, 'Vegan sweet potato and kale bowl with chickpeas, tahini drizzle, and toasted pumpkin seeds.'),
    (2, 29.49, 640, 'Gluten-free beef stir-fry with bell peppers, onions, ginger sauce, and jasmine rice.'),
    (3, 32.99, 560, 'Keto chicken alfredo with cauliflower noodles, mushrooms, and parmesan.'),
    (4, 21.49, 505, 'Vegetarian paneer tikka bowl with basmati rice, peppers, onions, and yogurt sauce.'),
    (5, 23.99, 445, 'Low-carb shrimp and veggie skillet with zucchini, onions, and lemon garlic reduction.'),
    (6, 36.49, 820, 'High-protein lamb gyro plate with couscous, tzatziki, tomatoes, and cucumbers.'),
    (7, 25.99, 470, 'Dairy-free roasted butternut squash soup with coconut cream, carrots, and herbs.'),
    (8, 31.99, 685, 'Pescatarian miso-glazed cod served with steamed rice, edamame, and sesame vegetables.');

-- Listing TableIDs from 200-299
INSERT INTO SittingTable (Capacity)
	VALUES
    (8),
    (4),
    (6),
    (2),
    (2),
    (4),
    (8),
    (4),
    (6);

-- Listing CustomerIDs from 300-399
INSERT INTO Customer (PreferredCategory, TableID)
	VALUES
    ('Vegan', 203),
    ('Keto', 203),
    ('Low-Carb', 205),
    ('Low-Carb', 205),
    ('Gluten-Free', 205),
    ('High-Protein', 204),
    ('Vegetarian', 200),
    ('Vegetarian', 200),
    ('Vegan', 200),
    ('Dairy-Free', 200),
    ('Pescatarian', 200),
    ('Gluten-Free', 200);

-- Listing OrderIDs from 400-499
INSERT INTO CustomerOrder (TableID, CustomerID, OrderDateTime)
	VALUES
    (203, 300, '2025-11-11 17:25:00'),
    (203, 301, '2025-11-11 17:25:00'),
    (205, 302, '2025-11-11 17:10:00'),
	(205, 303, '2025-11-11 17:10:00'),
    (205, 304, '2025-11-11 17:10:00'),
    (204, 305, '2025-11-11 15:59:00'),
    (200, 306, '2025-11-11 18:14:00'),
    (200, 307, '2025-11-11 18:14:00'),
    (200, 308, '2025-11-11 18:14:00'),
    (200, 309, '2025-11-11 18:14:00'),
    (200, 310, '2025-11-11 18:14:00'),
    (200, 311, '2025-11-11 18:14:00');

-- No IDs for OrderMeal
INSERT INTO OrderMeal (OrderID, MealID, Quantity)
	VALUES
    (400, 100, 1),
    (401, 102, 1),
    (402, 104, 1),
    (403, 105, 1),
    (404, 101, 1),
    (405, 105, 1),
    (406, 103, 1),
    (407, 103, 1),
    (408, 100, 1),
    (409, 106, 1),
    (410, 107, 1),
    (411, 101, 1);
    
-- Listing BillIDs from 500-599
INSERT INTO Bill (OrderID, Amount)
	VALUES
	(400, 29.99),
    (401, 25.99),
    (402, 22.99),
    (403, 33.99),
    (404, 24.99),
    (405, 33.99),
    (406, 17.49),
    (407, 17.49),
    (408, 29.99),
    (409, 23.49),
    (410, 28.99),
    (411, 24.99);

-- Listing ReviewIDs from 600-699
INSERT INTO Review (CustomerID, Rating, ReviewText, Summary)
	VALUES
    (302, 3, 'Chicken lettuce wraps were tasty, though I wish the sauce had more kick.', null),
    (305, 5, 'The steak plate was amazing! Perfectly cooked with a great balance of flavors.', null),
    (307, 4, 'The stir fry was amazing! Could use a bit more soy sauce', null),
    (308, 5, 'The vegan curry was absolutely delicious, rich flavors and perfectly spiced.', null),
    (310, 5, 'The grilled salmon was cooked to perfection, flaky and flavorful.', null),
    (311, 5, 'The gluten-free pasta was creamy and flavorful—didn’t even miss the regular noodles!', null),
    (300, 4, 'The quinoa bowl was fresh and satisfying, though I would have liked a bit more dressing.', null),
    (301, 5, 'The keto shrimp dish was perfect—light, flavorful, and cooked beautifully.', null),
    (303, 3, 'The beef stir-fry had good flavor, but the vegetables were slightly overcooked.', null),
    (304, 4, 'The gluten-free chicken alfredo tasted great and the noodles were surprisingly tender.', null),
    (306, 5, 'The paneer tikka bowl was incredible—perfect spice level and amazing texture.', null),
    (309, 2, 'The dairy-free ramen was decent, but the broth felt a little too watered down.', null);

-- Listing IngredientIDs from 700-999	
INSERT INTO Ingredient (IngredientID, MealID, IngredientName)
    VALUES
	-- MealID 100: A hearty vegan curry with chickpeas, coconut milk, and roasted vegetables in mild spices
    (700, 100, 'Chickpeas'),
    (701, 100, 'Coconut Milk'),
    (702, 100, 'Roasted Vegetables'),
    (703, 100, 'Mild Curry Spices'),

    -- MealID 101: Gluten-free pasta tossed with grilled chicken, spinach, and creamy garlic sauce, topped with herbs
    (704, 101, 'Gluten-Free Pasta'),
    (705, 101, 'Grilled Chicken'),
    (706, 101, 'Spinach'),
    (707, 101, 'Creamy Garlic Sauce'),
    (708, 101, 'Herbs'),

    -- MealID 102: Keto bowl featuring avocado, egg, bacon, and spinach served with olive oil and feta cheese
    (709, 102, 'Avocado'),
    (710, 102, 'Egg'),
    (711, 102, 'Bacon'),
    (712, 102, 'Spinach'),
    (713, 102, 'Olive Oil'),
    (714, 102, 'Feta Cheese'),

    -- MealID 103: Classic vegetarian stir-fry with tofu, broccoli, carrots, and soy sauce served over brown rice
    (715, 103, 'Tofu'),
    (716, 103, 'Broccoli'),
    (717, 103, 'Carrots'),
    (718, 103, 'Soy Sauce'),
    (719, 103, 'Brown Rice'),

    -- MealID 104: Low-carb chicken lettuce wraps with avocado, diced peppers, and a touch of spicy mayo sauce
    (720, 104, 'Lettuce'),
    (721, 104, 'Grilled Chicken'),
    (722, 104, 'Avocado'),
    (723, 104, 'Diced Peppers'),
    (724, 104, 'Spicy Mayo Sauce'),

    -- MealID 105: High-protein steak plate served with sweet potatoes, green beans, and a light garlic butter sauce
    (725, 105, 'Steak'),
    (726, 105, 'Sweet Potatoes'),
    (727, 105, 'Green Beans'),
    (728, 105, 'Garlic Butter Sauce'),

    -- MealID 106: Creamy dairy-free coconut curry with vegetables, tofu, and a touch of ginger and turmeric
    (729, 106, 'Coconut Milk'),
    (730, 106, 'Tofu'),
    (731, 106, 'Mixed Vegetables'),
    (732, 106, 'Ginger'),
    (733, 106, 'Turmeric'),

    -- MealID 107: Fresh grilled salmon with lemon butter sauce and a side of steamed vegetables and wild rice
    (734, 107, 'Salmon'),
    (735, 107, 'Lemon Butter Sauce'),
    (736, 107, 'Steamed Vegetables'),
    (737, 107, 'Wild Rice'),

    -- MealID 108: Vegan quinoa bowl with black beans, roasted corn, tomatoes, and lime-tahini dressing
    (738, 108, 'Quinoa'),
    (739, 108, 'Black Beans'),
    (740, 108, 'Roasted Corn'),
    (741, 108, 'Tomatoes'),
    (742, 108, 'Lime-Tahini Dressing'),
    
    -- MealID 109: Gluten-free chicken alfredo with rice noodles, parmesan, and steamed broccoli
    (743, 109, 'Rice Noodles'),
    (744, 109, 'Grilled Chicken'),
    (745, 109, 'Parmesan'),
    (746, 109, 'Alfredo Sauce'),
    (747, 109, 'Broccoli'),

    -- MealID 110: Keto garlic shrimp bowl with zucchini noodles, parmesan shavings, and basil
    (748, 110, 'Shrimp'),
    (749, 110, 'Zucchini Noodles'),
    (750, 110, 'Parmesan Shavings'),
    (751, 110, 'Basil'),
    (752, 110, 'Garlic Oil'),
    
    -- MealID 111: Vegetarian burrito bowl with beans, rice, peppers, onions, and salsa verde
    (753, 111, 'Beans'),
    (754, 111, 'Rice'),
    (755, 111, 'Peppers'),
    (756, 111, 'Onions'),
    (757, 111, 'Salsa Verde'),

    -- MealID 112: Low-carb turkey meatballs with marinara, spinach, and roasted mushrooms
    (758, 112, 'Turkey Meatballs'),
    (759, 112, 'Marinara Sauce'),
    (760, 112, 'Spinach'),
    (761, 112, 'Roasted Mushrooms'),

    -- MealID 113: High-protein grilled pork chop served with mashed potatoes and sautéed asparagus
    (762, 113, 'Pork Chop'),
    (763, 113, 'Mashed Potatoes'),
    (764, 113, 'Asparagus'),
    (765, 113, 'Herb Butter'),

    -- MealID 114: Dairy-free vegetable ramen with tofu, bok choy, mushrooms, and ginger broth
    (766, 114, 'Ramen Noodles'),
    (767, 114, 'Tofu'),
    (768, 114, 'Bok Choy'),
    (769, 114, 'Mushrooms'),
    (770, 114, 'Ginger Broth'),

    -- MealID 115: Pescatarian tuna steak served with couscous, arugula, and lemon herb dressing
    (771, 115, 'Tuna Steak'),
    (772, 115, 'Couscous'),
    (773, 115, 'Arugula'),
    (774, 115, 'Lemon Herb Dressing'),
    
    -- MealID 116: Vegan sweet potato and kale bowl with chickpeas, tahini drizzle, and toasted pumpkin seeds
    (775, 116, 'Roasted Sweet Potatoes'),
    (776, 116, 'Kale'),
    (777, 116, 'Chickpeas'),
    (778, 116, 'Tahini Dressing'),
    (779, 116, 'Toasted Pumpkin Seeds'),

    -- MealID 117: Gluten-free beef stir-fry with bell peppers, onions, ginger sauce, and jasmine rice
    (780, 117, 'Beef'),
    (781, 117, 'Bell Peppers'),
    (782, 117, 'Onions'),
    (783, 117, 'Ginger Sauce'),
    (784, 117, 'Jasmine Rice'),

    -- MealID 118: Keto chicken alfredo with cauliflower noodles, mushrooms, and parmesan
    (785, 118, 'Chicken'),
    (786, 118, 'Cauliflower Noodles'),
    (787, 118, 'Mushrooms'),
    (788, 118, 'Parmesan'),
    (789, 118, 'Alfredo Sauce'),

    -- MealID 119: Vegetarian paneer tikka bowl with basmati rice, peppers, onions, and yogurt sauce
    (790, 119, 'Paneer'),
    (791, 119, 'Basmati Rice'),
    (792, 119, 'Peppers'),
    (793, 119, 'Onions'),
    (794, 119, 'Yogurt Sauce'),

    -- MealID 120: Low-carb shrimp and veggie skillet with zucchini, onions, and lemon garlic reduction
    (795, 120, 'Shrimp'),
    (796, 120, 'Zucchini'),
    (797, 120, 'Onions'),
    (798, 120, 'Lemon Garlic Reduction'),

    -- MealID 121: High-protein lamb gyro plate with couscous, tzatziki, tomatoes, and cucumbers
    (799, 121, 'Lamb'),
    (800, 121, 'Couscous'),
    (801, 121, 'Tzatziki'),
    (802, 121, 'Tomatoes'),
    (803, 121, 'Cucumbers'),

    -- MealID 122: Dairy-free roasted butternut squash soup with coconut cream, carrots, and herbs
    (804, 122, 'Butternut Squash'),
    (805, 122, 'Coconut Cream'),
    (806, 122, 'Carrots'),
    (807, 122, 'Herbs'),

    -- MealID 123: Pescatarian miso-glazed cod served with steamed rice, edamame, and sesame vegetables
    (808, 123, 'Cod'),
    (809, 123, 'Miso Glaze'),
    (810, 123, 'Steamed Rice'),
    (811, 123, 'Edamame'),
    (812, 123, 'Sesame Vegetables');

-- No IDS from Allergy
INSERT INTO Allergy (IngredientID, CustomerID)
	VALUES
    (701, 300),  -- Vegan allergic to Coconut Milk
    (711, 301),  -- Keto allergic to Bacon
    (718, 302),  -- Low-Carb allergic to Soy Sauce
    (728, 305),  -- High-Protein allergic to Garlic Butter Sauce
    (717, 306),  -- Vegetarian allergic to Carrots
    (714, 308),  -- Vegan allergic to Feta Cheese
    (734, 310);  -- Pescatarian allergic to Salmon
