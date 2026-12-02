-- =========================================================
-- Recipe Portal - Example queries
-- =========================================================
USE recipe_db;

-- Q1: List all cuisines alphabetically
SELECT CuisineID, CuisineName
FROM Cuisine
ORDER BY CuisineName;

-- Q2: All recipes with their cuisine and times
SELECT r.RecipeID, r.Title, c.CuisineName, r.PrepTime, r.CookTime
FROM Recipe r
JOIN Cuisine c ON c.CuisineID = r.CuisineID
ORDER BY c.CuisineName, r.Title;

-- Q3: Number of recipes per cuisine (LEFT JOIN keeps cuisines with 0 recipes)
SELECT c.CuisineName, COUNT(r.RecipeID) AS RecipeCount
FROM Cuisine c
LEFT JOIN Recipe r ON r.CuisineID = c.CuisineID
GROUP BY c.CuisineID, c.CuisineName
ORDER BY c.CuisineName;

-- Q4: All Italian recipes
SELECT r.Title, r.Description
FROM Recipe r
JOIN Cuisine c ON c.CuisineID = r.CuisineID
WHERE c.CuisineName = 'Italian';

-- Q5: Ingredients with quantity and unit for Pad Thai (M:N through RecipeIngredient)
SELECT i.IngredientName, ri.Quantity, ri.Unit
FROM RecipeIngredient ri
JOIN Recipe r     ON r.RecipeID = ri.RecipeID
JOIN Ingredient i ON i.IngredientID = ri.IngredientID
WHERE r.Title = 'Pad Thai';

-- Q6: Step-by-step instructions for Butter Chicken
SELECT ins.StepNumber, ins.StepDescription
FROM Instruction ins
JOIN Recipe r ON r.RecipeID = ins.RecipeID
WHERE r.Title = 'Butter Chicken'
ORDER BY ins.StepNumber;

-- Q7: Total time (prep + cook) for every recipe, fastest first
SELECT Title, PrepTime, CookTime, (PrepTime + CookTime) AS TotalTime
FROM Recipe
ORDER BY TotalTime, Title;

-- Q8: Quick recipes that take 30 minutes or less in total
SELECT Title, (PrepTime + CookTime) AS TotalTime
FROM Recipe
WHERE PrepTime + CookTime <= 30
ORDER BY TotalTime;

-- Q9: Top 10 most liked recipes
SELECT r.Title, c.CuisineName, r.LikeCount, r.DislikeCount
FROM Recipe r
JOIN Cuisine c ON c.CuisineID = r.CuisineID
ORDER BY r.LikeCount DESC
LIMIT 10;

-- Q10: Like percentage per recipe (NULLIF avoids division by zero)
SELECT Title, LikeCount, DislikeCount,
       ROUND(LikeCount * 100.0 / NULLIF(LikeCount + DislikeCount, 0), 1) AS LikePercent
FROM Recipe
ORDER BY LikePercent DESC;

-- Q11: Average likes per cuisine
SELECT c.CuisineName, ROUND(AVG(r.LikeCount), 1) AS AvgLikes
FROM Recipe r
JOIN Cuisine c ON c.CuisineID = r.CuisineID
GROUP BY c.CuisineID, c.CuisineName
ORDER BY AvgLikes DESC;

-- Q12: All recipes that use garlic
SELECT r.Title, c.CuisineName
FROM Recipe r
JOIN Cuisine c           ON c.CuisineID = r.CuisineID
JOIN RecipeIngredient ri ON ri.RecipeID = r.RecipeID
JOIN Ingredient i        ON i.IngredientID = ri.IngredientID
WHERE i.IngredientName = 'Garlic'
ORDER BY c.CuisineName, r.Title;

-- Q13: Top 10 most used ingredients
SELECT i.IngredientName, COUNT(*) AS UsedInRecipes
FROM RecipeIngredient ri
JOIN Ingredient i ON i.IngredientID = ri.IngredientID
GROUP BY i.IngredientID, i.IngredientName
ORDER BY UsedInRecipes DESC, i.IngredientName
LIMIT 10;

-- Q14: Number of ingredients and steps per recipe (correlated subqueries)
SELECT r.Title,
       (SELECT COUNT(*) FROM RecipeIngredient ri WHERE ri.RecipeID = r.RecipeID) AS Ingredients,
       (SELECT COUNT(*) FROM Instruction ins     WHERE ins.RecipeID = r.RecipeID) AS Steps
FROM Recipe r
ORDER BY r.RecipeID;

-- Q15: Vegetarian recipes (no meat, fish or meat/fish-based ingredients)
SELECT r.Title, c.CuisineName
FROM Recipe r
JOIN Cuisine c ON c.CuisineID = r.CuisineID
WHERE r.RecipeID NOT IN (
    SELECT ri.RecipeID
    FROM RecipeIngredient ri
    JOIN Ingredient i ON i.IngredientID = ri.IngredientID
    WHERE i.IngredientName IN ('Pancetta','Ground Beef','Salmon','Pork Belly','Chicken Thigh',
          'Shrimp','Chicken Breast','Pork Shoulder','Beef Chuck','Bacon','Ground Pork',
          'Mussels','Chorizo','Ground Lamb','Chicken Stock','Beef Stock','Fish Sauce','Oyster Sauce')
)
ORDER BY c.CuisineName, r.Title;
