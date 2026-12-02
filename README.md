
# Recipe Portal Database

A PostgreSQL database for a recipe portal, with 50 recipes from 10 cuisines, 123 ingredients and step-by-step cooking instructions. It runs in Docker and comes with 15 example SQL queries.

**Author:** Joshua Vanbawihumhim

## Database design

The database has 5 tables:

| Table | What it stores |
|-------|----------------|
| `Cuisine` | Cuisines such as Italian, Thai or Turkish |
| `Recipe` | Each recipe's title, description, prep and cook time, likes and dislikes. Each recipe belongs to one cuisine. |
| `Ingredient` | Each ingredient, stored once and reused across recipes |
| `RecipeIngredient` | Links recipes to ingredients, with quantity and unit. This resolves the many-to-many relationship between recipes and ingredients. |
| `Instruction` | The numbered cooking steps of each recipe. A weak entity: a step only exists as part of its recipe. |

Relationships:

- Cuisine 1 : N Recipe
- Recipe M : N Ingredient (through `RecipeIngredient`)
- Recipe 1 : N Instruction

### Constraints

| Table | Constraint | What it does |
|-------|-----------|--------------|
| `Cuisine` | `PRIMARY KEY (CuisineID)` | Each cuisine has a unique ID |
| `Cuisine` | `UNIQUE (CuisineName)` | No duplicate cuisine names |
| `Recipe` | `FOREIGN KEY (CuisineID)` | Every recipe must belong to an existing cuisine |
| `Recipe` | `CHECK (PrepTime >= 0)`, `CHECK (CookTime >= 0)` | Times can't be negative |
| `Recipe` | `CHECK (LikeCount >= 0)`, `CHECK (DislikeCount >= 0)` | Likes and dislikes can't be negative |
| `Recipe` | `DEFAULT 0` on likes and dislikes | New recipes start at 0 |
| `Ingredient` | `UNIQUE (IngredientName)` | Each ingredient is stored only once |
| `Instruction` | `PRIMARY KEY (RecipeID, StepNumber)` | A recipe can't have two steps with the same number |
| `Instruction` | `CHECK (StepNumber > 0)` | Steps start at 1 |
| `Instruction` | `ON DELETE CASCADE` | Deleting a recipe deletes its steps |
| `RecipeIngredient` | `PRIMARY KEY (RecipeID, IngredientID)` | An ingredient is listed only once per recipe |
| `RecipeIngredient` | `CHECK (Quantity > 0)` | Quantities must be positive |
| `RecipeIngredient` | `ON DELETE CASCADE` on RecipeID | Deleting a recipe deletes its ingredient links |
| All tables | `NOT NULL` on required columns | Important fields can't be left empty |

Indexes on `Recipe(CuisineID)` and `RecipeIngredient(IngredientID)` speed up joins.

![ER diagram](er-diagram.png)

## Tech

- PostgreSQL 16
- Docker and Docker Compose

## Files

| File | What it does |
|------|--------------|
| `Recipe_Portal.sql` | Creates all tables and inserts the data |
| `queries.sql` | 15 example queries |
| `docker-compose.yml` | Starts PostgreSQL and loads the database automatically |

## How to run

You need [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed.

1. Start the database:

   ```bash
   docker compose up -d
   ```

   On first start, Docker loads `Recipe_Portal.sql` automatically.

2. Connect to it:

   ```bash
   docker exec -it recipe_postgres psql -U postgres -d recipe_db
   ```

   Or use a database tool such as DBeaver or pgAdmin with host `localhost`, port `5433`, user `postgres` and database `recipe_db`.

3. Run the queries from `queries.sql`.

4. Stop the database:

   ```bash
   docker compose down
   ```

   To reset all data and reload from scratch, use `docker compose down -v`.

## Example queries

`queries.sql` covers joins, aggregation, subqueries and filtering. A few highlights:

**Top 10 most liked recipes**

```sql
SELECT r.Title, c.CuisineName, r.LikeCount, r.DislikeCount
FROM Recipe r
JOIN Cuisine c ON c.CuisineID = r.CuisineID
ORDER BY r.LikeCount DESC
LIMIT 10;
```

**Top 10 most used ingredients**

```sql
SELECT i.IngredientName, COUNT(*) AS UsedInRecipes
FROM RecipeIngredient ri
JOIN Ingredient i ON i.IngredientID = ri.IngredientID
GROUP BY i.IngredientID, i.IngredientName
ORDER BY UsedInRecipes DESC, i.IngredientName
LIMIT 10;
```

**Vegetarian recipes** (recipes with no meat or fish ingredients, using a subquery)

```sql
SELECT r.Title, c.CuisineName
FROM Recipe r
JOIN Cuisine c ON c.CuisineID = r.CuisineID
WHERE r.RecipeID NOT IN (
    SELECT ri.RecipeID
    FROM RecipeIngredient ri
    JOIN Ingredient i ON i.IngredientID = ri.IngredientID
    WHERE i.IngredientName IN ('Pancetta', 'Ground Beef', 'Salmon', 'Shrimp', 'Chicken Breast', 'Bacon', 'Fish Sauce')
)
ORDER BY c.CuisineName, r.Title;
```

## Data

The recipe data (titles, ingredients and steps) was collected from public recipe sources and adapted for this project. Like and dislike counts are sample values.

## What I learned

- Designing a normalised relational database from an ER model
- Resolving many-to-many relationships with an associative table
- Using constraints to keep data valid
- Writing SQL with joins, GROUP BY, subqueries and NULLIF
- Running PostgreSQL in Docker