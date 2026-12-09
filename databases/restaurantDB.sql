DROP DATABASE IF EXISTS wskrestaurant;
CREATE DATABASE wskrestaurant;
USE wskrestaurant;

CREATE TABLE `wsk_dishes` (
  `dish_id` int(11) NOT NULL,
  `dish_name_en` text NOT NULL,
  `dish_name_fi` text NOT NULL,
  `type` text NOT NULL,
  `weekday` text NOT NULL,
  `price` float NOT NULL,
  `calories` int(11) NOT NULL,
  `carbs` float NOT NULL,
  `fat` float NOT NULL,
  `saturated_fat` float NOT NULL,
  `protein` float NOT NULL,
  `fiber` float NOT NULL,
  `allergens_en` text DEFAULT '-',
  `allergens_fi` text DEFAULT '-',
  `description_en` text DEFAULT '-',
  `description_fi` text DEFAULT '-',
  `filename` text NOT NULL,
  `available` boolean DEFAULT TRUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

INSERT INTO `wsk_dishes` (`dish_id`, `dish_name_en`, `dish_name_fi`, `type`, `weekday`, `price`, `calories`, `carbs`, `fat`, `saturated_fat`, `protein`, `fiber`, `allergens_en`, `allergens_fi`, `filename`) VALUES
(1, 'Meat soup', 'Lihakeitto', 'main', 'mon', 4.95, 370, 50, 20, 10, 20, 5, '-', '-', 'meat_soup.jpg'),
(2, 'Fish soup', 'Kalakeitto', 'main', 'tue', 4.95, 330, 45, 10, 5, 20, 5, 'fish, milk', 'kala, maito', 'fish_soup.jpg'),
(3, 'Deviled eggs', 'Täytetyt kananmunat', 'starter', 'mon', 2.95, 250, 45, 10, 5, 20, 2, 'eggs', 'kananmuna', 'deviled_eggs.jpg'),
(4, 'Cheese souffle', 'Juustokohokas', 'starter', 'tue', 2.95, 350, 45, 10, 5, 20, 2, 'eggs, milk', 'kananmuna, maito', 'cheese_souffle.jpg'),
(5, 'Candy milkshake', 'Karkkipirtelö', 'dessert', 'mon', 1.95, 200, 45, 10, 5, 20, 0, 'milk', 'maito', 'candy_milkshake.jpg'),
(6, 'Protein fluff', 'Proteiinivaahto', 'dessert', 'tue', 1.95, 330, 45, 10, 5, 20, 0, 'milk', 'maito', 'protein_fluff.jpg'),
(7, 'Salmon pasta', 'Lohipasta', 'main', 'wed', 5.95, 460, 55, 14, 4, 28, 4, 'fish', 'kala', 'salmon_pasta.jpg'),
(8, 'Chicken curry', 'Kanacurry', 'main', 'wed', 5.50, 420, 48, 12, 5, 30, 5, '-', '-', 'chicken_curry.jpg'),
(9, 'Vegetable lasagna', 'Kasvislasagne', 'main', 'wed', 4.95, 410, 50, 15, 7, 18, 6, '-', '-', 'vegetable_lasagna.jpg'),
(10, 'Meatballs with mashed potatoes', 'Lihapullat ja perunamuusi', 'main', 'thu', 5.50, 470, 52, 18, 7, 24, 4, '-', '-', 'meatballs.jpg'),
(11, 'Lentil soup', 'Linssikeitto', 'main', 'thu', 3.95, 270, 38, 6, 1, 16, 9, '-', '-', 'lentil_soup.jpg'),
(12, 'Baked cod', 'Uunikala', 'main', 'thu', 6.20, 340, 30, 10, 2, 32, 3, 'fish', 'kala', 'baked_cod.jpg'),
(13, 'Pizza margherita', 'Pizza margherita', 'main', 'fri', 4.95, 490, 70, 14, 7, 20, 4, 'eggs, milk', 'kananmuna, maito', 'pizza_margherita.jpg'),
(14, 'Tofu stir-fry', 'Tofuwok', 'main', 'fri', 5.25, 370, 45, 11, 2, 22, 7, '-', '-', 'tofu_stir_fry.jpg'),
(15, 'Apple pie', 'Omenapiirakka', 'dessert', 'fri', 2.50, 330, 52, 12, 6, 4, 3, '-', '-', 'apple_pie.jpg'),
(16, 'Pancakes with jam', 'Lettuja ja hilloa', 'dessert', 'sat', 3.95, 370, 60, 10, 4, 10, 2, 'eggs, milk', 'kananmuna, maito', 'pancakes.jpg'),
(17, 'Burger', 'Hampurilainen', 'main', 'sat', 6.50, 510, 45, 24, 9, 28, 3, '-', '-', 'burger.jpg'),
(18, 'Greek salad', 'Kreikkalainen salaatti', 'main', 'sat', 4.50, 220, 12, 16, 6, 8, 4, '-', '-', 'greek_salad.jpg'),
(19, 'Roast chicken with potatoes', 'Uunikana ja perunat', 'main', 'sun', 6.50, 440, 40, 15, 4, 35, 4, '-', '-', 'roast_chicken.jpg'),
(20, 'Mushroom soup', 'Sienikeitto', 'main', 'sun', 3.95, 210, 20, 12, 5, 6, 3, '-', '-', 'mushroom_soup.jpg'),
(21, 'Chocolate cake', 'Suklaakakku', 'dessert', 'sun', 2.95, 360, 48, 16, 9, 5, 2, 'milk', 'maito', 'chocolate_cake.jpg');

CREATE TABLE `wsk_users` (
  `user_id` int(11) NOT NULL,
  `name` text NOT NULL,
  `username` text NOT NULL UNIQUE,
  `email` text NOT NULL,
  `password` text NOT NULL,
  `role` text NOT NULL DEFAULT 'user',
  `bonuscard_uses` INT(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

INSERT INTO `wsk_users` (`user_id`, `name`, `username`, `email`, `password`, `role`, `bonuscard_uses`) VALUES
(1, 'Administrator', 'admin', 'admin@metropolia.fi', '$2b$10$9gOu.BJ9Ye3RVg5AL4/zDe1f/T9JoRAtTPXL./JCryKL.mOaTW97m', 'admin', 0), #retkijakkara, users-controller postuser saltOrRounds = 10
(2, 'unregistered', 'unregistered', 'unregistered@metropolia.fi', '$2b$10$Z0gBhKO8AE.YsvKxvZkkhu7tgAJw4r6SP6Llgszil/gsk9Fpk4CQC', 'user', 0), 'user', 0), #potkukelkka, users-controller postuser saltOrRounds = 10
(3, 'Test User', 'john', 'john@metropolia.fi', '$2b$10$rNm4G5.iQ5P9..rpsoGrOudMTKee3HLfks0LfPjqE5wzx8XVyrGsy', 'user', 0); #doedoedoe

CREATE TABLE `wsk_orders` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `order_date` datetime DEFAULT NOW(),
  `dishes_id` int(11) NOT NULL,
  `dish_amount` int(11) DEFAULT 1,
  `finished` boolean DEFAULT false,
  `pickedup` boolean DEFAULT false
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

INSERT INTO `wsk_orders` (`id`, `order_id`, `customer_id`, `dishes_id`, `dish_amount`, `finished`, `pickedup`) VALUES
(1, 1, 3, 1, 10, TRUE, FALSE),
(2, 1, 3, 3, 10, TRUE, FALSE),
(3, 1, 3, 5, 10, TRUE, FALSE),
(4, 2, 2, 2, 5, TRUE, TRUE),
(5, 2, 2, 4, 5, TRUE, TRUE),
(6, 2, 2, 6, 5, TRUE, TRUE);

ALTER TABLE `wsk_dishes`
  ADD PRIMARY KEY (`dish_id`);
  #ADD KEY `owner` (`owner`);

ALTER TABLE `wsk_users`
  ADD PRIMARY KEY (`user_id`);

ALTER TABLE `wsk_orders`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `wsk_dishes`
  MODIFY `dish_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

ALTER TABLE `wsk_users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

ALTER TABLE `wsk_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

ALTER TABLE `wsk_orders`
  ADD CONSTRAINT `fk_user_id_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `wsk_users` (`user_id`),
  ADD CONSTRAINT `fk_dish_id_dishes_id` FOREIGN KEY (`dishes_id`) REFERENCES `wsk_dishes` (`dish_id`);

DROP USER IF EXISTS 'restaurantuser'@'localhost';
CREATE USER 'restaurantuser'@'localhost' IDENTIFIED BY 'password';
GRANT ALL PRIVILEGES ON `wskrestaurant`.* TO 'restaurantuser'@'localhost';
FLUSH PRIVILEGES;
