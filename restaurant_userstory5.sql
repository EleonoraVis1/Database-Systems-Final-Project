USE NoImaginationRestaurant;

-- User Story 5: Customer requests a table and checks availability

-- Scenario: A new customer arrives preferring the 'Pescatarian' category and asks for a table.
SET @newCustomerID = 412; -- choose an unused CustomerID
SET @preferredCategory = 'Pescatarian';

-- Step 1: Assign available table (procedure picks first free table)
CALL AssignTableToCustomer(@newCustomerID, @preferredCategory);

-- Step 2: Verify customer seated and table chosen
SELECT CustomerID, PreferredCategory, TableID
FROM Customer
WHERE CustomerID = @newCustomerID;

-- Step 3: Show updated occupancy for the assigned table only
SELECT 
	st.TableID,
	st.Capacity,
	COUNT(c.CustomerID) AS OccupiedSeats,
	(st.Capacity - COUNT(c.CustomerID)) AS RemainingSeats
FROM SittingTable st
LEFT JOIN Customer c ON st.TableID = c.TableID
WHERE st.TableID = (SELECT TableID FROM Customer WHERE CustomerID = @newCustomerID)
GROUP BY st.TableID, st.Capacity;

-- Step 4 (Optional): List all customers at the same table (context)
SELECT CustomerID, PreferredCategory
FROM Customer
WHERE TableID = (SELECT TableID FROM Customer WHERE CustomerID = @newCustomerID)
ORDER BY CustomerID;



