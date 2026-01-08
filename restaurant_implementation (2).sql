DROP DATABASE IF EXISTS NoImaginationRestaurant;
CREATE DATABASE NoImaginationRestaurant;

USE NoImaginationRestaurant;

CREATE TABLE Menu
(
  MenuID 	INT UNSIGNED	PRIMARY KEY 	AUTO_INCREMENT,
  Category 	VARCHAR(30) 	NOT NULL UNIQUE
);

CREATE TABLE Meal
(
  MealID INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  MenuID INT UNSIGNED NOT NULL,
  Price DECIMAL(9,2) NOT NULL,
  EnergyValue INT UNSIGNED NOT NULL,
  MealDescription VARCHAR(300) NOT NULL,
  CONSTRAINT fkMenuID
    FOREIGN KEY (MenuID) REFERENCES Menu (MenuID)
);

ALTER TABLE Meal AUTO_INCREMENT = 100;

CREATE TABLE SittingTable
(
  TableID INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  Capacity SMALLINT UNSIGNED NOT NULL
);

ALTER TABLE SittingTable AUTO_INCREMENT = 200;

CREATE TABLE Customer
(
  CustomerID INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  PreferredCategory VARCHAR(30) NOT NULL,
  TableID INT UNSIGNED NOT NULL,
  CONSTRAINT fkCustomerPreferredCategory
    FOREIGN KEY (PreferredCategory) REFERENCES Menu(Category),
  CONSTRAINT fkCustomerTableID
    FOREIGN KEY (TableID) REFERENCES SittingTable(TableID)
);

ALTER TABLE Customer AUTO_INCREMENT = 300;

CREATE TABLE CustomerOrder
(
  OrderID INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  TableID INT UNSIGNED NOT NULL,
  CustomerID INT UNSIGNED NOT NULL,
  OrderDateTime DATETIME NOT NULL, 
  CONSTRAINT fkTableID
    FOREIGN KEY (TableID) REFERENCES SittingTable(TableID),
  CONSTRAINT fkCustomerID
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

ALTER TABLE CustomerOrder AUTO_INCREMENT = 400;

CREATE TABLE OrderMeal
(
  OrderID INT UNSIGNED,
  MealID INT UNSIGNED NOT NULL,
  Quantity SMALLINT UNSIGNED NOT NULL,   
  CONSTRAINT fkOrderID
    FOREIGN KEY (OrderID) REFERENCES CustomerOrder(OrderID),
  CONSTRAINT fkOrderMealID
    FOREIGN KEY (MealID) REFERENCES Meal(MealID),
  PRIMARY KEY (OrderID, MealID)
);

-- 
CREATE TABLE Bill
(
  BillID INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  OrderID INT UNSIGNED NOT NULL,
  Amount DECIMAL(9,2) NOT NULL,
  CONSTRAINT fkBillOrderID
    FOREIGN KEY (OrderID) REFERENCES CustomerOrder(OrderID)
);

ALTER TABLE Bill AUTO_INCREMENT =  500;

CREATE TABLE Review
(
  ReviewID INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  CustomerID INT UNSIGNED NOT NULL,
  Rating SMALLINT UNSIGNED NOT NULL,
  ReviewText VARCHAR(300) NOT NULL,
  Summary Varchar(15),
  CONSTRAINT fkReviewCustomerID
    FOREIGN KEY (CustomerID) REFERENCES Customer (CustomerID)
);

ALTER TABLE Review AUTO_INCREMENT = 600;

CREATE TABLE Ingredient
(
  IngredientID INT UNSIGNED PRIMARY KEY,
  MealID INT UNSIGNED NOT NULL,
  IngredientName VARCHAR(30) NOT NULL,
  CONSTRAINT fkMealID
    FOREIGN KEY (MealID) REFERENCES Meal (MealID)
);

CREATE TABLE Allergy
(
  IngredientID INT UNSIGNED NOT NULL,
  CustomerID INT UNSIGNED NOT NULL,
  PRIMARY KEY (IngredientID, CustomerID),
  CONSTRAINT fkIngredientID
    FOREIGN KEY (IngredientID) REFERENCES Ingredient (IngredientID),
  CONSTRAINT fkAllergyCustomerID
    FOREIGN KEY (CustomerID) REFERENCES Customer (CustomerID)  
);

DELIMITER $$



CREATE PROCEDURE OpenOrder(IN orderID INT, IN customerID INT)
BEGIN
    DECLARE orderDateTime DATETIME DEFAULT NOW();
    DECLARE tableID INT;

    SELECT c.TableID
    INTO tableID
    FROM Customer c
    WHERE c.CustomerID = customerID;

    IF tableID IS NULL THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Customer does not exist or is not assigned a table.';
    END IF;

    INSERT INTO CustomerOrder (OrderID, TableID, CustomerID, OrderDateTime)
    VALUES (orderID, tableID, customerID, orderDateTime);

END$$

CREATE PROCEDURE AddMealToOrder(IN orderID INT, IN mealID INT, IN quantity INT)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM CustomerOrder WHERE OrderID = orderID) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Order does not exist. Create order first.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM Meal WHERE MealID = mealID) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Meal does not exist.';
    END IF;

    IF quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Quantity must be greater than 0.';
    END IF;

    INSERT INTO OrderMeal (OrderID, MealID, Quantity)
    VALUES (orderID, mealID, quantity)
    ON DUPLICATE KEY UPDATE Quantity = Quantity + quantity;

END$$





 CREATE PROCEDURE SeeMeals(IN sMenuID INT)
 BEGIN
	 SELECT MealName, Price FROM Meal
     JOIN Menu ON Meal.MenuId = sMenuID;
 END $$ 

 CREATE PROCEDURE ChooseAllergy(IN ingredientID INT, IN customerID INT)
 BEGIN
	 INSERT INTO Allergy
     VALUES (ingredientID, customerID);
 END $$ 

 CREATE PROCEDURE DeleteAllergy(IN sIngredientID INT, IN sCustomerID INT)
 BEGIN
	 DELETE FROM Allergy WHERE Allergy.IngredientID = sIngredientID AND Allergy.CustomerID = sCustomerID;
 END $$ 


CREATE PROCEDURE WriteAReview(IN scustomerID INT, IN srating INT, IN sreviewText VARCHAR(300))
BEGIN

  INSERT INTO Review (CustomerID, Rating, reviewText)
  VALUES (scustomerID, srating, sreviewText);
END$$



CREATE FUNCTION SeeMealDescription(smealID INT UNSIGNED)
RETURNS VARCHAR(300)
READS SQL DATA
BEGIN
    DECLARE smealDescription VARCHAR(300) DEFAULT 'Meal not found';

    SELECT MealDescription
    INTO smealDescription
    FROM Meal
    WHERE MealID = smealID
    LIMIT 1;

    RETURN smealDescription;
END$$






CREATE FUNCTION SeeMealPrice(mealID INT)
RETURNS DECIMAL(9, 2)
    READS SQL DATA
BEGIN
  DECLARE mealPrice DECIMAL(9, 2);
  
  SELECT Price
  INTO mealPrice
  FROM Meal m
  WHERE m.MealID = mealID;
  
  RETURN mealPrice;
  
END$$

CREATE FUNCTION SeeMealEnergyValue(mealID INT)
RETURNS INT UNSIGNED
    READS SQL DATA
BEGIN
  DECLARE mealEnergyValue INT UNSIGNED;
  
  SELECT EnergyValue
  INTO mealEnergyValue
  FROM Meal m
  WHERE m.MealID = mealID;
  
  RETURN mealEnergyValue;
  
END$$

CREATE FUNCTION SelectMenu(scustomerID INT)
RETURNS INT
DETERMINISTIC
BEGIN
  DECLARE smenuID INT;

  SELECT MenuID
    INTO smenuID
    FROM Menu
    WHERE Category = (
        SELECT PreferredCategory
        FROM Customer
        WHERE CustomerID = scustomerID
        LIMIT 1
    )
    LIMIT 1;

  RETURN smenuID;
END$$





CREATE FUNCTION CheckMealForAllergies(scustomerID INT, selectedMealID INT)
RETURNS tinyint(1)
    READS SQL DATA
BEGIN
  RETURN EXISTS(
    SELECT 1
    FROM Ingredient i
    JOIN Allergy a ON i.IngredientID = a.IngredientID
    WHERE i.MealID = selectedMealID
      AND a.CustomerID = scustomerID
  );
END$$

CREATE PROCEDURE GetSafeMealsForCustomer(IN scustomerID INT)
BEGIN
    DECLARE spreferredCategory VARCHAR(30);

    SELECT PreferredCategory INTO spreferredCategory
    FROM Customer
    WHERE CustomerID = scustomerID;


    SELECT 
        m.MealID,
        m.MealDescription,
        m.Price,
        m.EnergyValue
    FROM Meal m
    JOIN Menu mn ON m.MenuID = mn.MenuID
    WHERE mn.Category = spreferredCategory
      AND CheckMealForAllergies(scustomerID, m.MealID) = 0
    ORDER BY m.Price;
END$$










CREATE PROCEDURE AssignTableToCustomer(IN customerID INT, IN preferredCategory VARCHAR(30))
BEGIN
  DECLARE freeTableID INT DEFAULT NULL;

  SELECT st.TableID
    INTO freeTableID
  FROM SittingTable st
  LEFT JOIN Customer c ON st.TableID = c.TableID
  GROUP BY st.TableID, st.Capacity
  HAVING COUNT(c.CustomerID) < st.Capacity
  ORDER BY st.TableID
  LIMIT 1;

  IF freeTableID IS NULL THEN
     SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No available tables based on capacity.';
  END IF;

  INSERT INTO Customer (CustomerID, PreferredCategory, TableID)
  VALUES (customerID, preferredCategory, freeTableID);

END$$

CREATE PROCEDURE BillAnOrder(IN sOrderID INT)
BEGIN
    DECLARE totalAmount DECIMAL(9,2);
    DECLARE newBillID INT;

    IF NOT EXISTS (SELECT 1 FROM CustomerOrder WHERE OrderID = sOrderID) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Order does not exist.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM OrderMeal WHERE OrderID = sOrderID) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Order contains no meals and cannot be billed.';
    END IF;

    SELECT SUM(om.Quantity * m.Price)
        INTO totalAmount
    FROM OrderMeal om
    JOIN Meal m ON om.MealID = m.MealID
    WHERE om.OrderID = sOrderID;

    SELECT COALESCE(MAX(BillID), 0) + 1
        INTO newBillID
    FROM Bill;

    INSERT INTO Bill (BillID, OrderID, Amount)
    VALUES (newBillID, sOrderID, totalAmount);

    SELECT 
        newBillID AS BillID, 
        sOrderID AS OrderID,
        totalAmount AS Amount;

END$$



CREATE TRIGGER review_BEFORE_INSERT BEFORE INSERT ON Review
FOR EACH ROW
BEGIN
  IF NEW.Rating = 0 THEN
    SET NEW.Summary = 'Terrible';
  ELSEIF NEW.Rating = 1 THEN
    SET NEW.Summary = 'Bad';
  ELSEIF NEW.Rating = 2 THEN
    SET NEW.Summary = 'Not Satisfied';
  ELSEIF NEW.Rating = 3 THEN
    SET NEW.Summary = 'Satisfactory';
  ELSEIF NEW.Rating = 4 THEN
    SET NEW.Summary = 'Good';
  ELSE 
    SET NEW.Summary = 'Awesome';
  END IF;
END$$

DELIMITER ;

CREATE VIEW AllReviews AS
SELECT ReviewID, Rating, ReviewText, Summary
FROM
    Review
ORDER BY 
    Rating DESC;

CREATE VIEW CustomerPreferences AS
SELECT 
    c.CustomerID AS CustomerID,
    c.PreferredCategory AS PreferredCategory,
    COUNT(r.ReviewID) AS NumberOfReviews,
    ROUND(AVG(r.Rating), 2) AS AverageRating,
    GROUP_CONCAT(DISTINCT r.ReviewText SEPARATOR ' | ') AS AllReviews
FROM
    Customer AS c
LEFT JOIN 
    Review AS r 
    ON c.CustomerID = r.CustomerID
GROUP BY 
    c.CustomerID, c.PreferredCategory
ORDER BY 
    NumberOfReviews DESC;
    
    
