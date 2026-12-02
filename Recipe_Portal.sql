
DROP TABLE IF EXISTS RecipeIngredient;
DROP TABLE IF EXISTS Instruction;
DROP TABLE IF EXISTS Ingredient;
DROP TABLE IF EXISTS Recipe;
DROP TABLE IF EXISTS Cuisine;


CREATE TABLE Cuisine (
    CuisineID   INT PRIMARY KEY,
    CuisineName VARCHAR(50) NOT NULL UNIQUE
);


CREATE TABLE Recipe (
    RecipeID     INT PRIMARY KEY,
    CuisineID    INT NOT NULL,
    Title        VARCHAR(100) NOT NULL,
    Description  VARCHAR(255),
    PrepTime     INT NOT NULL,                
    CookTime     INT NOT NULL,              
    LikeCount    INT NOT NULL DEFAULT 0,
    DislikeCount INT NOT NULL DEFAULT 0,
    FOREIGN KEY (CuisineID) REFERENCES Cuisine(CuisineID),
    CHECK (PrepTime >= 0),
    CHECK (CookTime >= 0),
    CHECK (LikeCount >= 0),
    CHECK (DislikeCount >= 0)
);

CREATE TABLE Ingredient (
    IngredientID   INT PRIMARY KEY,
    IngredientName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Instruction (
    RecipeID        INT NOT NULL,
    StepNumber      INT NOT NULL,
    StepDescription VARCHAR(500) NOT NULL,
    PRIMARY KEY (RecipeID, StepNumber),
    FOREIGN KEY (RecipeID) REFERENCES Recipe(RecipeID) ON DELETE CASCADE,
    CHECK (StepNumber > 0)
);

CREATE TABLE RecipeIngredient (
    RecipeID     INT NOT NULL,
    IngredientID INT NOT NULL,
    Quantity     DECIMAL(8,2) NOT NULL,
    Unit         VARCHAR(20) NOT NULL,
    PRIMARY KEY (RecipeID, IngredientID),
    FOREIGN KEY (RecipeID) REFERENCES Recipe(RecipeID) ON DELETE CASCADE,
    FOREIGN KEY (IngredientID) REFERENCES Ingredient(IngredientID),
    CHECK (Quantity > 0)
);


CREATE INDEX idx_recipe_cuisine         ON Recipe(CuisineID);
CREATE INDEX idx_recipeingredient_ingr  ON RecipeIngredient(IngredientID);


INSERT INTO Cuisine (CuisineID, CuisineName) VALUES
(1, 'Italian'),
(2, 'Japanese'),
(3, 'Mexican'),
(4, 'French'),
(5, 'Indian'),
(6, 'Chinese'),
(7, 'Thai'),
(8, 'Spanish'),
(9, 'Greek'),
(10, 'Turkish');

INSERT INTO Recipe (RecipeID, CuisineID, Title, Description, PrepTime, CookTime, LikeCount, DislikeCount) VALUES
-- Italian
(1, 1, 'Spaghetti Carbonara', 'Classic Roman pasta with eggs, cheese, pancetta and black pepper.', 10, 15, 152, 6),
(2, 1, 'Margherita Pizza', 'Thin crust pizza topped with tomato, mozzarella and fresh basil.', 20, 12, 134, 4),
(3, 1, 'Mushroom Risotto', 'Creamy arborio rice slowly cooked with mushrooms and parmesan.', 10, 30, 98, 7),
(4, 1, 'Beef Lasagna', 'Layers of pasta, rich beef ragu and ricotta baked until golden.', 30, 60, 121, 9),
(5, 1, 'Tiramisu', 'No-bake dessert of coffee-soaked ladyfingers and mascarpone cream.', 30, 0, 176, 5),
-- Japanese
(6, 2, 'Salmon Sushi Rolls', 'Maki rolls filled with fresh salmon and cucumber.', 40, 20, 143, 8),
(7, 2, 'Shoyu Ramen', 'Soy-based broth with noodles, braised pork belly and soft egg.', 20, 120, 167, 6),
(8, 2, 'Chicken Teriyaki', 'Pan-fried chicken glazed with a sweet soy teriyaki sauce.', 10, 15, 129, 5),
(9, 2, 'Shrimp Tempura', 'Light and crispy battered shrimp served with dipping sauce.', 15, 10, 112, 7),
(10, 2, 'Miso Soup', 'Simple Japanese soup with miso, tofu and wakame.', 5, 10, 88, 3),
-- Mexican
(11, 3, 'Chicken Tacos', 'Soft corn tortillas filled with spiced chicken and fresh toppings.', 15, 15, 138, 6),
(12, 3, 'Guacamole', 'Fresh avocado dip with lime, onion, tomato and cilantro.', 10, 0, 156, 4),
(13, 3, 'Beef Burritos', 'Large flour tortillas stuffed with beef, beans, rice and cheese.', 15, 20, 119, 8),
(14, 3, 'Chicken Quesadillas', 'Crispy tortillas filled with melted cheese, chicken and peppers.', 10, 10, 104, 5),
(15, 3, 'Tacos al Pastor', 'Marinated pork tacos with grilled pineapple.', 30, 20, 147, 7),
-- French
(16, 4, 'Beef Bourguignon', 'Beef slowly braised in red wine with bacon, mushrooms and carrots.', 30, 180, 131, 6),
(17, 4, 'French Onion Soup', 'Caramelized onion soup topped with toasted bread and melted gruyere.', 15, 75, 109, 5),
(18, 4, 'Ratatouille', 'Provencal stew of eggplant, zucchini, peppers and tomatoes.', 20, 45, 87, 9),
(19, 4, 'Quiche Lorraine', 'Buttery pastry tart filled with bacon, eggs, cream and cheese.', 25, 40, 96, 6),
(20, 4, 'Creme Brulee', 'Silky vanilla custard with a crisp caramelized sugar top.', 15, 40, 162, 4),
-- Indian
(21, 5, 'Butter Chicken', 'Tender chicken in a creamy, mildly spiced tomato sauce.', 20, 30, 189, 5),
(22, 5, 'Chicken Biryani', 'Fragrant layered rice dish with spiced chicken and saffron.', 30, 50, 171, 7),
(23, 5, 'Palak Paneer', 'Cubes of paneer cheese in a smooth spiced spinach sauce.', 15, 25, 103, 8),
(24, 5, 'Chana Masala', 'Spicy chickpea curry with tomatoes and onions.', 10, 30, 92, 6),
(25, 5, 'Red Lentil Dal', 'Comforting lentil stew flavored with turmeric and cumin.', 10, 25, 85, 4),
-- Chinese
(26, 6, 'Kung Pao Chicken', 'Spicy stir-fried chicken with peanuts and dried chilies.', 15, 10, 141, 6),
(27, 6, 'Mapo Tofu', 'Silky tofu in a fiery Sichuan chili bean sauce with minced pork.', 10, 15, 118, 9),
(28, 6, 'Pork Dumplings', 'Handmade dumplings filled with pork and napa cabbage.', 45, 15, 165, 5),
(29, 6, 'Egg Fried Rice', 'Quick wok-fried rice with eggs, peas and soy sauce.', 5, 10, 124, 3),
(30, 6, 'Sweet and Sour Pork', 'Crispy pork tossed in a tangy pineapple sweet and sour sauce.', 20, 20, 113, 7),
-- Thai
(31, 7, 'Pad Thai', 'Stir-fried rice noodles with shrimp, egg, peanuts and bean sprouts.', 20, 10, 182, 6),
(32, 7, 'Green Curry', 'Aromatic coconut curry with chicken, green curry paste and Thai basil.', 15, 20, 149, 5),
(33, 7, 'Tom Yum Soup', 'Hot and sour shrimp soup with lemongrass and lime.', 15, 15, 127, 6),
(34, 7, 'Mango Sticky Rice', 'Sweet coconut sticky rice served with ripe mango.', 10, 25, 158, 3),
(35, 7, 'Thai Basil Chicken', 'Quick stir-fry of minced chicken with garlic, chili and holy basil.', 10, 10, 136, 4),
-- Spanish
(36, 8, 'Seafood Paella', 'Saffron rice cooked with shrimp, mussels and chorizo.', 20, 40, 153, 7),
(37, 8, 'Gazpacho', 'Chilled tomato and vegetable soup from Andalusia.', 20, 0, 79, 8),
(38, 8, 'Spanish Omelette', 'Thick potato and onion omelette, also known as tortilla espanola.', 15, 30, 116, 5),
(39, 8, 'Garlic Shrimp', 'Gambas al ajillo: shrimp sizzled in olive oil with garlic and chili.', 10, 8, 128, 4),
(40, 8, 'Patatas Bravas', 'Crispy fried potatoes with a smoky spicy tomato sauce.', 15, 30, 107, 6),
-- Greek
(41, 9, 'Moussaka', 'Baked layers of eggplant, spiced lamb and bechamel sauce.', 40, 60, 114, 8),
(42, 9, 'Greek Salad', 'Fresh salad of tomato, cucumber, olives and feta.', 10, 0, 97, 2),
(43, 9, 'Spanakopita', 'Crispy phyllo pie filled with spinach and feta.', 30, 45, 101, 5),
(44, 9, 'Chicken Souvlaki', 'Lemon and oregano marinated chicken skewers.', 20, 15, 133, 4),
(45, 9, 'Baklava', 'Layers of phyllo, walnuts and honey syrup.', 40, 50, 168, 6),
-- Turkish
(46, 10, 'Adana Kebab', 'Spicy minced lamb kebab grilled on wide skewers.', 30, 15, 144, 5),
(47, 10, 'Lentil Soup', 'Mercimek corbasi: smooth red lentil soup with lemon.', 10, 30, 99, 2),
(48, 10, 'Menemen', 'Turkish scrambled eggs with tomatoes and peppers.', 5, 15, 122, 3),
(49, 10, 'Lahmacun', 'Thin flatbread topped with spiced minced meat.', 40, 10, 117, 6),
(50, 10, 'Imam Bayildi', 'Eggplant stuffed with onion, tomato and garlic braised in olive oil.', 20, 45, 89, 5);

INSERT INTO Ingredient (IngredientID, IngredientName) VALUES
(1, 'Spaghetti'), (2, 'Eggs'), (3, 'Pancetta'), (4, 'Parmesan Cheese'),
(5, 'Black Pepper'), (6, 'Salt'), (7, 'Pizza Dough'), (8, 'Canned Tomatoes'),
(9, 'Mozzarella Cheese'), (10, 'Basil'), (11, 'Olive Oil'), (12, 'Arborio Rice'),
(13, 'Mushrooms'), (14, 'Chicken Stock'), (15, 'Onion'), (16, 'Butter'),
(17, 'Garlic'), (18, 'Lasagna Sheets'), (19, 'Ground Beef'), (20, 'Ricotta Cheese'),
(21, 'Ladyfingers'), (22, 'Mascarpone Cheese'), (23, 'Sugar'), (24, 'Espresso Coffee'),
(25, 'Cocoa Powder'), (26, 'Sushi Rice'), (27, 'Nori Sheets'), (28, 'Salmon'),
(29, 'Cucumber'), (30, 'Rice Vinegar'), (31, 'Soy Sauce'), (32, 'Ramen Noodles'),
(33, 'Pork Belly'), (34, 'Mirin'), (35, 'Green Onion'), (36, 'Ginger'),
(37, 'Chicken Thigh'), (38, 'Vegetable Oil'), (39, 'Cooked Rice'), (40, 'Shrimp'),
(41, 'All-Purpose Flour'), (42, 'Miso Paste'), (43, 'Tofu'), (44, 'Wakame Seaweed'),
(45, 'Corn Tortillas'), (46, 'Chicken Breast'), (47, 'Chili Powder'), (48, 'Cumin'),
(49, 'Cilantro'), (50, 'Lime'), (51, 'Avocado'), (52, 'Tomato'),
(53, 'Jalapeno'), (54, 'Flour Tortillas'), (55, 'Black Beans'), (56, 'Cheddar Cheese'),
(57, 'Bell Pepper'), (58, 'Pork Shoulder'), (59, 'Pineapple'), (60, 'Beef Chuck'),
(61, 'Red Wine'), (62, 'Bacon'), (63, 'Carrot'), (64, 'Beef Stock'),
(65, 'Thyme'), (66, 'Baguette'), (67, 'Gruyere Cheese'), (68, 'Eggplant'),
(69, 'Zucchini'), (70, 'Heavy Cream'), (71, 'Vanilla Extract'), (72, 'Yogurt'),
(73, 'Garam Masala'), (74, 'Basmati Rice'), (75, 'Saffron'), (76, 'Mint'),
(77, 'Paneer'), (78, 'Spinach'), (79, 'Chickpeas'), (80, 'Red Lentils'),
(81, 'Turmeric'), (82, 'Peanuts'), (83, 'Sichuan Peppercorns'), (84, 'Red Pepper Flakes'),
(85, 'Cornstarch'), (86, 'Ground Pork'), (87, 'Doubanjiang'), (88, 'Dumpling Wrappers'),
(89, 'Napa Cabbage'), (90, 'Sesame Oil'), (91, 'Peas'), (92, 'Tomato Ketchup'),
(93, 'Rice Noodles'), (94, 'Fish Sauce'), (95, 'Brown Sugar'), (96, 'Bean Sprouts'),
(97, 'Green Curry Paste'), (98, 'Coconut Milk'), (99, 'Thai Basil'), (100, 'Kaffir Lime Leaves'),
(101, 'Lemongrass'), (102, 'Glutinous Rice'), (103, 'Mango'), (104, 'Oyster Sauce'),
(105, 'Bomba Rice'), (106, 'Mussels'), (107, 'Chorizo'), (108, 'Paprika'),
(109, 'Bread'), (110, 'Sherry Vinegar'), (111, 'Potato'), (112, 'Parsley'),
(113, 'Ground Lamb'), (114, 'Milk'), (115, 'Cinnamon'), (116, 'Kalamata Olives'),
(117, 'Feta Cheese'), (118, 'Oregano'), (119, 'Phyllo Dough'), (120, 'Lemon'),
(121, 'Pita Bread'), (122, 'Walnuts'), (123, 'Honey');

INSERT INTO RecipeIngredient (RecipeID, IngredientID, Quantity, Unit) VALUES
-- 1. Spaghetti Carbonara
(1, 1, 400, 'g'), (1, 2, 4, 'pcs'), (1, 3, 150, 'g'), (1, 4, 80, 'g'), (1, 5, 1, 'tsp'), (1, 6, 1, 'tsp'),
-- 2. Margherita Pizza
(2, 7, 300, 'g'), (2, 8, 200, 'g'), (2, 9, 150, 'g'), (2, 10, 10, 'leaves'), (2, 11, 2, 'tbsp'), (2, 6, 1, 'pinch'),
-- 3. Mushroom Risotto
(3, 12, 300, 'g'), (3, 13, 250, 'g'), (3, 14, 1000, 'ml'), (3, 15, 1, 'pcs'), (3, 16, 40, 'g'), (3, 4, 60, 'g'), (3, 17, 2, 'cloves'),
-- 4. Beef Lasagna
(4, 18, 12, 'pcs'), (4, 19, 500, 'g'), (4, 8, 800, 'g'), (4, 20, 250, 'g'), (4, 9, 200, 'g'), (4, 15, 1, 'pcs'), (4, 17, 3, 'cloves'),
-- 5. Tiramisu
(5, 21, 24, 'pcs'), (5, 22, 500, 'g'), (5, 2, 4, 'pcs'), (5, 23, 100, 'g'), (5, 24, 300, 'ml'), (5, 25, 2, 'tbsp'),
-- 6. Salmon Sushi Rolls
(6, 26, 300, 'g'), (6, 27, 4, 'pcs'), (6, 28, 200, 'g'), (6, 29, 1, 'pcs'), (6, 30, 3, 'tbsp'), (6, 23, 1, 'tbsp'), (6, 31, 3, 'tbsp'),
-- 7. Shoyu Ramen
(7, 32, 2, 'portions'), (7, 33, 400, 'g'), (7, 14, 1500, 'ml'), (7, 31, 4, 'tbsp'), (7, 34, 2, 'tbsp'), (7, 2, 2, 'pcs'), (7, 35, 2, 'stalks'), (7, 36, 20, 'g'),
-- 8. Chicken Teriyaki
(8, 37, 500, 'g'), (8, 31, 4, 'tbsp'), (8, 34, 3, 'tbsp'), (8, 23, 1, 'tbsp'), (8, 36, 10, 'g'), (8, 38, 1, 'tbsp'), (8, 39, 400, 'g'),
-- 9. Shrimp Tempura
(9, 40, 12, 'pcs'), (9, 41, 120, 'g'), (9, 2, 1, 'pcs'), (9, 38, 1000, 'ml'), (9, 31, 3, 'tbsp'), (9, 34, 2, 'tbsp'),
-- 10. Miso Soup
(10, 42, 3, 'tbsp'), (10, 43, 150, 'g'), (10, 44, 5, 'g'), (10, 35, 1, 'stalks'),
-- 11. Chicken Tacos
(11, 45, 8, 'pcs'), (11, 46, 500, 'g'), (11, 47, 2, 'tsp'), (11, 48, 1, 'tsp'), (11, 15, 1, 'pcs'), (11, 49, 15, 'g'), (11, 50, 2, 'pcs'),
-- 12. Guacamole
(12, 51, 3, 'pcs'), (12, 50, 1, 'pcs'), (12, 15, 0.5, 'pcs'), (12, 52, 1, 'pcs'), (12, 49, 10, 'g'), (12, 53, 1, 'pcs'), (12, 6, 1, 'tsp'),
-- 13. Beef Burritos
(13, 54, 4, 'pcs'), (13, 19, 400, 'g'), (13, 55, 400, 'g'), (13, 39, 300, 'g'), (13, 56, 100, 'g'), (13, 48, 1, 'tsp'), (13, 47, 1, 'tsp'),
-- 14. Chicken Quesadillas
(14, 54, 4, 'pcs'), (14, 46, 300, 'g'), (14, 56, 150, 'g'), (14, 57, 1, 'pcs'), (14, 15, 0.5, 'pcs'), (14, 47, 1, 'tsp'),
-- 15. Tacos al Pastor
(15, 58, 600, 'g'), (15, 59, 200, 'g'), (15, 45, 10, 'pcs'), (15, 47, 2, 'tbsp'), (15, 17, 3, 'cloves'), (15, 15, 1, 'pcs'), (15, 49, 15, 'g'), (15, 50, 2, 'pcs'),
-- 16. Beef Bourguignon
(16, 60, 1000, 'g'), (16, 61, 750, 'ml'), (16, 62, 150, 'g'), (16, 13, 250, 'g'), (16, 63, 2, 'pcs'), (16, 15, 1, 'pcs'), (16, 64, 300, 'ml'), (16, 65, 3, 'sprigs'),
-- 17. French Onion Soup
(17, 15, 1000, 'g'), (17, 16, 50, 'g'), (17, 64, 1200, 'ml'), (17, 66, 1, 'pcs'), (17, 67, 150, 'g'), (17, 65, 2, 'sprigs'),
-- 18. Ratatouille
(18, 68, 1, 'pcs'), (18, 69, 2, 'pcs'), (18, 57, 2, 'pcs'), (18, 52, 4, 'pcs'), (18, 15, 1, 'pcs'), (18, 17, 3, 'cloves'), (18, 11, 4, 'tbsp'), (18, 65, 2, 'sprigs'),
-- 19. Quiche Lorraine
(19, 41, 200, 'g'), (19, 16, 100, 'g'), (19, 2, 4, 'pcs'), (19, 70, 300, 'ml'), (19, 62, 200, 'g'), (19, 67, 100, 'g'),
-- 20. Creme Brulee
(20, 70, 500, 'ml'), (20, 2, 5, 'pcs'), (20, 23, 100, 'g'), (20, 71, 1, 'tsp'),
-- 21. Butter Chicken
(21, 37, 700, 'g'), (21, 72, 150, 'g'), (21, 73, 2, 'tsp'), (21, 8, 400, 'g'), (21, 16, 50, 'g'), (21, 70, 150, 'ml'), (21, 17, 4, 'cloves'), (21, 36, 20, 'g'),
-- 22. Chicken Biryani
(22, 74, 400, 'g'), (22, 37, 600, 'g'), (22, 72, 200, 'g'), (22, 15, 2, 'pcs'), (22, 73, 2, 'tsp'), (22, 75, 1, 'pinch'), (22, 76, 10, 'g'), (22, 36, 15, 'g'),
-- 23. Palak Paneer
(23, 77, 250, 'g'), (23, 78, 500, 'g'), (23, 15, 1, 'pcs'), (23, 17, 3, 'cloves'), (23, 36, 10, 'g'), (23, 73, 1, 'tsp'), (23, 70, 50, 'ml'),
-- 24. Chana Masala
(24, 79, 800, 'g'), (24, 15, 1, 'pcs'), (24, 8, 400, 'g'), (24, 17, 3, 'cloves'), (24, 36, 10, 'g'), (24, 48, 1, 'tsp'), (24, 73, 2, 'tsp'), (24, 49, 10, 'g'),
-- 25. Red Lentil Dal
(25, 80, 250, 'g'), (25, 81, 1, 'tsp'), (25, 48, 1, 'tsp'), (25, 15, 1, 'pcs'), (25, 17, 3, 'cloves'), (25, 52, 2, 'pcs'), (25, 16, 20, 'g'),
-- 26. Kung Pao Chicken
(26, 46, 500, 'g'), (26, 82, 60, 'g'), (26, 31, 3, 'tbsp'), (26, 83, 1, 'tsp'), (26, 84, 1, 'tsp'), (26, 17, 3, 'cloves'), (26, 85, 1, 'tbsp'), (26, 35, 3, 'stalks'),
-- 27. Mapo Tofu
(27, 43, 400, 'g'), (27, 86, 150, 'g'), (27, 87, 2, 'tbsp'), (27, 83, 1, 'tsp'), (27, 17, 3, 'cloves'), (27, 35, 2, 'stalks'), (27, 85, 1, 'tbsp'),
-- 28. Pork Dumplings
(28, 88, 30, 'pcs'), (28, 86, 400, 'g'), (28, 89, 200, 'g'), (28, 36, 15, 'g'), (28, 31, 2, 'tbsp'), (28, 90, 1, 'tbsp'), (28, 35, 2, 'stalks'),
-- 29. Egg Fried Rice
(29, 39, 600, 'g'), (29, 2, 3, 'pcs'), (29, 91, 100, 'g'), (29, 31, 2, 'tbsp'), (29, 35, 2, 'stalks'), (29, 38, 2, 'tbsp'),
-- 30. Sweet and Sour Pork
(30, 58, 500, 'g'), (30, 85, 60, 'g'), (30, 59, 200, 'g'), (30, 57, 1, 'pcs'), (30, 30, 3, 'tbsp'), (30, 23, 3, 'tbsp'), (30, 92, 3, 'tbsp'), (30, 38, 500, 'ml'),
-- 31. Pad Thai
(31, 93, 200, 'g'), (31, 40, 200, 'g'), (31, 2, 2, 'pcs'), (31, 94, 2, 'tbsp'), (31, 95, 2, 'tbsp'), (31, 96, 100, 'g'), (31, 82, 40, 'g'), (31, 50, 1, 'pcs'),
-- 32. Green Curry
(32, 97, 3, 'tbsp'), (32, 98, 400, 'ml'), (32, 46, 500, 'g'), (32, 68, 1, 'pcs'), (32, 94, 1, 'tbsp'), (32, 99, 15, 'g'), (32, 100, 4, 'pcs'),
-- 33. Tom Yum Soup
(33, 40, 300, 'g'), (33, 101, 2, 'stalks'), (33, 100, 5, 'pcs'), (33, 13, 150, 'g'), (33, 94, 3, 'tbsp'), (33, 50, 2, 'pcs'), (33, 84, 1, 'tsp'),
-- 34. Mango Sticky Rice
(34, 102, 250, 'g'), (34, 98, 400, 'ml'), (34, 23, 80, 'g'), (34, 103, 2, 'pcs'), (34, 6, 1, 'pinch'),
-- 35. Thai Basil Chicken
(35, 46, 400, 'g'), (35, 99, 20, 'g'), (35, 17, 4, 'cloves'), (35, 84, 1, 'tsp'), (35, 104, 2, 'tbsp'), (35, 94, 1, 'tbsp'), (35, 39, 400, 'g'), (35, 2, 2, 'pcs'),
-- 36. Seafood Paella
(36, 105, 400, 'g'), (36, 40, 300, 'g'), (36, 106, 500, 'g'), (36, 107, 100, 'g'), (36, 75, 1, 'pinch'), (36, 108, 1, 'tsp'), (36, 14, 1200, 'ml'), (36, 57, 1, 'pcs'),
-- 37. Gazpacho
(37, 52, 1000, 'g'), (37, 29, 1, 'pcs'), (37, 57, 1, 'pcs'), (37, 17, 1, 'cloves'), (37, 11, 80, 'ml'), (37, 109, 50, 'g'), (37, 110, 2, 'tbsp'),
-- 38. Spanish Omelette
(38, 111, 600, 'g'), (38, 2, 6, 'pcs'), (38, 15, 1, 'pcs'), (38, 11, 200, 'ml'), (38, 6, 1, 'tsp'),
-- 39. Garlic Shrimp
(39, 40, 400, 'g'), (39, 17, 6, 'cloves'), (39, 11, 100, 'ml'), (39, 84, 1, 'tsp'), (39, 112, 10, 'g'), (39, 108, 1, 'tsp'),
-- 40. Patatas Bravas
(40, 111, 800, 'g'), (40, 11, 100, 'ml'), (40, 8, 200, 'g'), (40, 108, 2, 'tsp'), (40, 17, 2, 'cloves'), (40, 84, 0.5, 'tsp'),
-- 41. Moussaka
(41, 68, 3, 'pcs'), (41, 113, 500, 'g'), (41, 8, 400, 'g'), (41, 15, 1, 'pcs'), (41, 114, 500, 'ml'), (41, 16, 50, 'g'), (41, 41, 50, 'g'), (41, 115, 1, 'tsp'),
-- 42. Greek Salad
(42, 52, 3, 'pcs'), (42, 29, 1, 'pcs'), (42, 15, 0.5, 'pcs'), (42, 116, 80, 'g'), (42, 117, 200, 'g'), (42, 11, 3, 'tbsp'), (42, 118, 1, 'tsp'),
-- 43. Spanakopita
(43, 119, 12, 'sheets'), (43, 78, 600, 'g'), (43, 117, 250, 'g'), (43, 2, 2, 'pcs'), (43, 15, 1, 'pcs'), (43, 16, 80, 'g'), (43, 112, 15, 'g'),
-- 44. Chicken Souvlaki
(44, 46, 600, 'g'), (44, 120, 1, 'pcs'), (44, 11, 3, 'tbsp'), (44, 118, 2, 'tsp'), (44, 17, 3, 'cloves'), (44, 121, 4, 'pcs'), (44, 72, 150, 'g'),
-- 45. Baklava
(45, 119, 20, 'sheets'), (45, 122, 300, 'g'), (45, 16, 200, 'g'), (45, 123, 200, 'g'), (45, 23, 150, 'g'), (45, 115, 1, 'tsp'), (45, 120, 1, 'pcs'),
-- 46. Adana Kebab
(46, 113, 600, 'g'), (46, 84, 2, 'tsp'), (46, 57, 1, 'pcs'), (46, 15, 1, 'pcs'), (46, 6, 1, 'tsp'), (46, 121, 4, 'pcs'), (46, 112, 15, 'g'),
-- 47. Lentil Soup
(47, 80, 250, 'g'), (47, 15, 1, 'pcs'), (47, 63, 1, 'pcs'), (47, 111, 1, 'pcs'), (47, 16, 30, 'g'), (47, 48, 1, 'tsp'), (47, 120, 1, 'pcs'),
-- 48. Menemen
(48, 2, 4, 'pcs'), (48, 52, 3, 'pcs'), (48, 57, 2, 'pcs'), (48, 16, 20, 'g'), (48, 84, 0.5, 'tsp'), (48, 6, 1, 'pinch'),
-- 49. Lahmacun
(49, 41, 400, 'g'), (49, 19, 300, 'g'), (49, 52, 2, 'pcs'), (49, 15, 1, 'pcs'), (49, 57, 1, 'pcs'), (49, 112, 20, 'g'), (49, 84, 1, 'tsp'), (49, 120, 1, 'pcs'),
-- 50. Imam Bayildi
(50, 68, 4, 'pcs'), (50, 15, 2, 'pcs'), (50, 52, 3, 'pcs'), (50, 17, 4, 'cloves'), (50, 11, 100, 'ml'), (50, 112, 15, 'g'), (50, 23, 1, 'tsp');

INSERT INTO Instruction (RecipeID, StepNumber, StepDescription) VALUES
-- 1. Spaghetti Carbonara
(1, 1, 'Boil the spaghetti in salted water until al dente.'),
(1, 2, 'Fry the diced pancetta in a pan until crispy.'),
(1, 3, 'Whisk the eggs with grated parmesan and plenty of black pepper.'),
(1, 4, 'Toss the hot drained pasta with the pancetta, remove from heat and stir in the egg mixture until creamy.'),
-- 2. Margherita Pizza
(2, 1, 'Preheat the oven to its highest setting with a tray inside.'),
(2, 2, 'Stretch the dough into a thin round base.'),
(2, 3, 'Spread crushed tomatoes seasoned with salt over the base and add torn mozzarella.'),
(2, 4, 'Bake for 10-12 minutes, then top with basil and a drizzle of olive oil.'),
-- 3. Mushroom Risotto
(3, 1, 'Saute the chopped onion, garlic and sliced mushrooms in butter.'),
(3, 2, 'Add the rice and toast for 2 minutes.'),
(3, 3, 'Add warm stock one ladle at a time, stirring until each is absorbed.'),
(3, 4, 'When the rice is creamy and tender, stir in parmesan and the remaining butter.'),
-- 4. Beef Lasagna
(4, 1, 'Brown the beef with onion and garlic, then add tomatoes and simmer for 20 minutes.'),
(4, 2, 'Layer sauce, lasagna sheets, ricotta and mozzarella in a baking dish.'),
(4, 3, 'Repeat the layers, finishing with sauce and mozzarella.'),
(4, 4, 'Cover with foil and bake at 190C for 40 minutes, then uncover for 20 minutes.'),
-- 5. Tiramisu
(5, 1, 'Beat egg yolks with sugar until pale, then fold in the mascarpone.'),
(5, 2, 'Whip the egg whites to stiff peaks and fold into the mascarpone mixture.'),
(5, 3, 'Dip ladyfingers briefly in cooled espresso and layer them in a dish with the cream.'),
(5, 4, 'Chill for at least 6 hours and dust with cocoa before serving.'),
-- 6. Salmon Sushi Rolls
(6, 1, 'Rinse and cook the sushi rice, then season with rice vinegar and sugar.'),
(6, 2, 'Cut the salmon and cucumber into long thin strips.'),
(6, 3, 'Spread rice on a nori sheet, add fillings and roll tightly with a bamboo mat.'),
(6, 4, 'Slice each roll into 8 pieces and serve with soy sauce.'),
-- 7. Shoyu Ramen
(7, 1, 'Simmer the pork belly in soy sauce, mirin and water for 90 minutes, then slice.'),
(7, 2, 'Soft boil the eggs for 6.5 minutes and marinate them in the pork liquid.'),
(7, 3, 'Heat the stock with ginger and some of the braising liquid.'),
(7, 4, 'Cook the noodles, place in bowls, pour over the broth and top with pork, egg and green onion.'),
-- 8. Chicken Teriyaki
(8, 1, 'Mix soy sauce, mirin, sugar and grated ginger to make the sauce.'),
(8, 2, 'Pan-fry the chicken skin side down in oil until crispy, then flip.'),
(8, 3, 'Pour in the sauce and simmer until it thickens into a glaze.'),
(8, 4, 'Slice and serve over steamed rice.'),
-- 9. Shrimp Tempura
(9, 1, 'Peel and devein the shrimp, keeping the tails on.'),
(9, 2, 'Mix flour, egg and ice-cold water lightly into a lumpy batter.'),
(9, 3, 'Dip the shrimp in batter and deep fry at 180C for 2-3 minutes.'),
(9, 4, 'Serve with a dipping sauce of soy sauce and mirin.'),
-- 10. Miso Soup
(10, 1, 'Soak the wakame in water for 5 minutes and drain.'),
(10, 2, 'Bring 800 ml of water to a gentle simmer and add cubed tofu and wakame.'),
(10, 3, 'Dissolve the miso paste in a little hot water and stir it in without boiling.'),
(10, 4, 'Serve topped with sliced green onion.'),
-- 11. Chicken Tacos
(11, 1, 'Season the chicken with chili powder, cumin and salt.'),
(11, 2, 'Cook the chicken in a hot pan until done, then slice thinly.'),
(11, 3, 'Warm the tortillas in a dry pan.'),
(11, 4, 'Fill tortillas with chicken, diced onion and cilantro, and serve with lime wedges.'),
-- 12. Guacamole
(12, 1, 'Mash the avocados in a bowl, leaving some chunks.'),
(12, 2, 'Finely chop the onion, tomato, jalapeno and cilantro.'),
(12, 3, 'Mix everything together with lime juice and salt.'),
(12, 4, 'Serve immediately with tortilla chips.'),
-- 13. Beef Burritos
(13, 1, 'Brown the beef with cumin and chili powder.'),
(13, 2, 'Warm the black beans and rice.'),
(13, 3, 'Layer rice, beans, beef and cheese in the center of each tortilla.'),
(13, 4, 'Fold in the sides, roll up tightly and toast seam side down in a pan.'),
-- 14. Chicken Quesadillas
(14, 1, 'Cook the sliced chicken with chili powder, pepper and onion.'),
(14, 2, 'Sprinkle cheese on half of each tortilla and add the chicken mixture.'),
(14, 3, 'Fold the tortillas and cook in a dry pan until golden on both sides.'),
(14, 4, 'Cut into wedges and serve with salsa or sour cream.'),
-- 15. Tacos al Pastor
(15, 1, 'Marinate thinly sliced pork with chili powder, garlic and pineapple juice for at least 2 hours.'),
(15, 2, 'Grill or pan-fry the pork until charred, then chop.'),
(15, 3, 'Grill the pineapple slices and dice them.'),
(15, 4, 'Serve the pork in warm tortillas with pineapple, onion, cilantro and lime.'),
-- 16. Beef Bourguignon
(16, 1, 'Fry the bacon, then brown the beef cubes in batches in the fat.'),
(16, 2, 'Saute onion and carrot, return the beef and add wine, stock and thyme.'),
(16, 3, 'Cover and cook in the oven at 160C for about 2.5 hours.'),
(16, 4, 'Add sauteed mushrooms in the last 30 minutes and serve.'),
-- 17. French Onion Soup
(17, 1, 'Slowly cook the sliced onions in butter for 45 minutes until deep brown.'),
(17, 2, 'Add stock and thyme and simmer for 20 minutes.'),
(17, 3, 'Ladle the soup into oven-safe bowls and top with baguette slices.'),
(17, 4, 'Cover with grated gruyere and grill until bubbling.'),
-- 18. Ratatouille
(18, 1, 'Dice all the vegetables into similar sized pieces.'),
(18, 2, 'Saute onion and garlic in olive oil, then add peppers and eggplant.'),
(18, 3, 'Add zucchini, tomatoes and thyme.'),
(18, 4, 'Simmer gently for 35-40 minutes until soft and season to taste.'),
-- 19. Quiche Lorraine
(19, 1, 'Rub butter into flour, add a little cold water and form a dough; chill for 30 minutes.'),
(19, 2, 'Roll out the pastry into a tart tin and blind bake for 15 minutes.'),
(19, 3, 'Fry the bacon and spread it over the base with grated gruyere.'),
(19, 4, 'Pour over whisked eggs and cream and bake at 180C for 25 minutes.'),
-- 20. Creme Brulee
(20, 1, 'Heat the cream with vanilla until just steaming.'),
(20, 2, 'Whisk egg yolks with most of the sugar, then slowly pour in the warm cream.'),
(20, 3, 'Pour into ramekins and bake in a water bath at 150C for 35-40 minutes; chill.'),
(20, 4, 'Sprinkle sugar on top and caramelize with a torch before serving.'),
-- 21. Butter Chicken
(21, 1, 'Marinate the chicken in yogurt, garam masala, garlic and ginger for 1 hour.'),
(21, 2, 'Sear the chicken pieces in a hot pan and set aside.'),
(21, 3, 'Melt butter, add tomatoes and simmer for 15 minutes, then blend smooth.'),
(21, 4, 'Add cream and chicken and simmer for 10 minutes. Serve with rice or naan.'),
-- 22. Chicken Biryani
(22, 1, 'Marinate chicken in yogurt, garam masala and ginger.'),
(22, 2, 'Fry sliced onions until golden and crispy.'),
(22, 3, 'Par-boil the basmati rice for 5 minutes and drain.'),
(22, 4, 'Layer chicken, rice, fried onions, mint and saffron milk in a pot; cover and cook on low for 35 minutes.'),
-- 23. Palak Paneer
(23, 1, 'Blanch the spinach for 2 minutes, cool and blend into a puree.'),
(23, 2, 'Saute onion, garlic and ginger until soft, then add garam masala.'),
(23, 3, 'Stir in the spinach puree and simmer for 5 minutes.'),
(23, 4, 'Add paneer cubes and cream and heat through.'),
-- 24. Chana Masala
(24, 1, 'Fry cumin seeds in oil, then add chopped onion and cook until golden.'),
(24, 2, 'Add garlic, ginger and garam masala and cook for 1 minute.'),
(24, 3, 'Add tomatoes and drained chickpeas and simmer for 20 minutes.'),
(24, 4, 'Garnish with cilantro and serve with rice.'),
-- 25. Red Lentil Dal
(25, 1, 'Rinse the lentils and simmer in 800 ml of water with turmeric for 20 minutes.'),
(25, 2, 'In a separate pan, fry cumin in butter, then add onion, garlic and tomato.'),
(25, 3, 'Pour the spiced mixture into the lentils.'),
(25, 4, 'Season with salt and serve with rice or flatbread.'),
-- 26. Kung Pao Chicken
(26, 1, 'Cube the chicken and coat with soy sauce and cornstarch.'),
(26, 2, 'Stir-fry the Sichuan peppercorns and chili until fragrant.'),
(26, 3, 'Add the chicken and garlic and stir-fry until cooked.'),
(26, 4, 'Add peanuts, green onion and the remaining sauce, toss and serve.'),
-- 27. Mapo Tofu
(27, 1, 'Cut the tofu into cubes and blanch in salted water.'),
(27, 2, 'Fry the minced pork until crispy, then add doubanjiang and garlic.'),
(27, 3, 'Add 200 ml of water and the tofu and simmer for 5 minutes.'),
(27, 4, 'Thicken with cornstarch slurry and top with ground Sichuan pepper and green onion.'),
-- 28. Pork Dumplings
(28, 1, 'Finely chop the cabbage, salt it and squeeze out the water.'),
(28, 2, 'Mix pork, cabbage, ginger, soy sauce, sesame oil and green onion.'),
(28, 3, 'Place a spoonful of filling in each wrapper and pleat to seal.'),
(28, 4, 'Boil for 6-8 minutes or pan-fry then steam until cooked through.'),
-- 29. Egg Fried Rice
(29, 1, 'Heat oil in a wok until very hot and scramble the eggs.'),
(29, 2, 'Add the cold cooked rice and break up any clumps.'),
(29, 3, 'Add peas and soy sauce and stir-fry for 3-4 minutes.'),
(29, 4, 'Finish with sliced green onion.'),
-- 30. Sweet and Sour Pork
(30, 1, 'Cut the pork into cubes, coat with egg and cornstarch.'),
(30, 2, 'Deep fry the pork until golden and crispy.'),
(30, 3, 'Mix vinegar, sugar, ketchup and water and heat until thick.'),
(30, 4, 'Stir-fry pepper and pineapple, add the sauce and pork and toss to coat.'),
-- 31. Pad Thai
(31, 1, 'Soak the rice noodles in warm water for 20 minutes and drain.'),
(31, 2, 'Stir-fry the shrimp, push aside and scramble the eggs.'),
(31, 3, 'Add the noodles with fish sauce and brown sugar and toss until coated.'),
(31, 4, 'Add bean sprouts, then serve topped with crushed peanuts and lime.'),
-- 32. Green Curry
(32, 1, 'Fry the curry paste in a little thick coconut milk until fragrant.'),
(32, 2, 'Add sliced chicken and cook until sealed.'),
(32, 3, 'Add the rest of the coconut milk, eggplant and lime leaves and simmer 15 minutes.'),
(32, 4, 'Season with fish sauce and stir in Thai basil. Serve with jasmine rice.'),
-- 33. Tom Yum Soup
(33, 1, 'Bring 1 liter of water to a boil with bruised lemongrass and lime leaves.'),
(33, 2, 'Add mushrooms and chili and simmer for 5 minutes.'),
(33, 3, 'Add the shrimp and cook until pink.'),
(33, 4, 'Remove from heat and season with fish sauce and lime juice.'),
-- 34. Mango Sticky Rice
(34, 1, 'Soak the glutinous rice for at least 4 hours, then steam for 20-25 minutes.'),
(34, 2, 'Warm coconut milk with sugar and salt until dissolved.'),
(34, 3, 'Pour most of the coconut sauce over the hot rice and let it absorb for 15 minutes.'),
(34, 4, 'Serve with sliced mango and drizzle with the remaining sauce.'),
-- 35. Thai Basil Chicken
(35, 1, 'Mince the chicken and pound garlic with chili.'),
(35, 2, 'Stir-fry garlic and chili, then add the chicken and cook through.'),
(35, 3, 'Season with oyster sauce and fish sauce and stir in the basil.'),
(35, 4, 'Serve over rice with a crispy fried egg.'),
-- 36. Seafood Paella
(36, 1, 'Fry the chorizo and pepper in a wide paella pan.'),
(36, 2, 'Add rice, paprika and saffron and stir to coat.'),
(36, 3, 'Pour in hot stock and simmer without stirring for 18 minutes.'),
(36, 4, 'Press the shrimp and mussels into the rice and cook until done; rest 5 minutes.'),
-- 37. Gazpacho
(37, 1, 'Roughly chop the tomatoes, cucumber, pepper and garlic.'),
(37, 2, 'Soak the bread in a little water.'),
(37, 3, 'Blend everything with olive oil and vinegar until very smooth.'),
(37, 4, 'Season with salt and chill for at least 2 hours before serving.'),
-- 38. Spanish Omelette
(38, 1, 'Slice the potatoes and onion thinly and cook slowly in olive oil until soft.'),
(38, 2, 'Drain the oil and mix the potatoes with beaten eggs and salt.'),
(38, 3, 'Cook the mixture in a pan over medium-low heat until mostly set.'),
(38, 4, 'Flip using a plate and cook the other side for 3-4 minutes.'),
-- 39. Garlic Shrimp
(39, 1, 'Heat olive oil with sliced garlic and chili until the garlic just turns golden.'),
(39, 2, 'Add the shrimp and paprika and cook for 2 minutes per side.'),
(39, 3, 'Sprinkle with chopped parsley.'),
(39, 4, 'Serve sizzling with crusty bread.'),
-- 40. Patatas Bravas
(40, 1, 'Cut the potatoes into cubes, par-boil for 5 minutes and drain.'),
(40, 2, 'Roast or fry the potatoes in olive oil until crispy.'),
(40, 3, 'Simmer tomatoes with garlic, paprika and chili until thick, then blend.'),
(40, 4, 'Pour the sauce over the potatoes and serve hot.'),
-- 41. Moussaka
(41, 1, 'Slice and roast the eggplant until golden.'),
(41, 2, 'Brown the lamb with onion, cinnamon and tomatoes and simmer for 20 minutes.'),
(41, 3, 'Make a bechamel with butter, flour and milk.'),
(41, 4, 'Layer eggplant and meat sauce in a dish, top with bechamel and bake at 180C for 45 minutes.'),
-- 42. Greek Salad
(42, 1, 'Cut tomatoes and cucumber into chunks and slice the onion thinly.'),
(42, 2, 'Combine with the olives in a bowl.'),
(42, 3, 'Place a slab of feta on top.'),
(42, 4, 'Drizzle with olive oil and sprinkle with oregano.'),
-- 43. Spanakopita
(43, 1, 'Wilt the spinach with onion, squeeze dry and cool.'),
(43, 2, 'Mix the spinach with crumbled feta, eggs and parsley.'),
(43, 3, 'Layer buttered phyllo sheets in a dish, add the filling and cover with more buttered sheets.'),
(43, 4, 'Score the top and bake at 180C for 40-45 minutes until golden.'),
-- 44. Chicken Souvlaki
(44, 1, 'Cube the chicken and marinate with lemon juice, olive oil, oregano and garlic for 1 hour.'),
(44, 2, 'Thread the chicken onto skewers.'),
(44, 3, 'Grill for 10-12 minutes, turning occasionally.'),
(44, 4, 'Serve with warm pita and yogurt sauce.'),
-- 45. Baklava
(45, 1, 'Chop the walnuts and mix with cinnamon.'),
(45, 2, 'Layer buttered phyllo sheets with walnut mixture in a baking dish.'),
(45, 3, 'Cut into diamonds and bake at 170C for 45-50 minutes.'),
(45, 4, 'Pour the cooled honey, sugar and lemon syrup over the hot baklava and let it soak.'),
-- 46. Adana Kebab
(46, 1, 'Finely chop the pepper and onion and squeeze out excess juice.'),
(46, 2, 'Knead with the lamb, red pepper flakes and salt for 10 minutes.'),
(46, 3, 'Shape the mixture around wide skewers and chill for 30 minutes.'),
(46, 4, 'Grill over high heat for 10-15 minutes and serve with bread and parsley.'),
-- 47. Lentil Soup
(47, 1, 'Saute the onion and carrot in butter.'),
(47, 2, 'Add lentils, diced potato, cumin and 1.2 liters of water.'),
(47, 3, 'Simmer for 25 minutes and blend until smooth.'),
(47, 4, 'Serve with a squeeze of lemon and a drizzle of melted butter with red pepper.'),
-- 48. Menemen
(48, 1, 'Saute the sliced peppers in butter until soft.'),
(48, 2, 'Add grated tomatoes and cook until most of the liquid evaporates.'),
(48, 3, 'Crack in the eggs and gently stir until just set.'),
(48, 4, 'Season with salt and red pepper flakes and serve with bread.'),
-- 49. Lahmacun
(49, 1, 'Make a soft dough with flour, water and salt and rest for 30 minutes.'),
(49, 2, 'Blend tomato, onion, pepper and parsley, then mix with the meat and spices.'),
(49, 3, 'Roll the dough very thin and spread a thin layer of topping on each.'),
(49, 4, 'Bake at the highest oven temperature for 6-8 minutes; serve with lemon and parsley.'),
-- 50. Imam Bayildi
(50, 1, 'Peel the eggplants in stripes and fry them lightly in olive oil.'),
(50, 2, 'Cook the onion, garlic and tomato with sugar and salt until soft.'),
(50, 3, 'Slit each eggplant open and fill with the onion mixture.'),
(50, 4, 'Add a little water and bake at 180C for 40 minutes; serve at room temperature with parsley.');
