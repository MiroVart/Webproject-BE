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
(6, 'Protein fluff', 'Proteiinivaahto', 'dessert', 'tue', 1.95, 330, 45, 10, 5, 20, 0, 'milk', 'maito', 'protein_fluff.jpg');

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
(2, 'unregistered', 'unregistered', 'unregistered@metropolia.fi', '$2b$10$Z0gBhKO8AE.YsvKxvZkkhu7tgAJw4r6SP6Llgszil/gsk9Fpk4CQC', 'user', 0), #potkukelkka, users-controller postuser saltOrRounds = 10
(3, 'Test User', 'johndoe', 'john@metropolia.fi', '$2b$10$rNm4G5.iQ5P9..rpsoGrOudMTKee3HLfks0LfPjqE5wzx8XVyrGsy', 'user', 0); #doedoedoe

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

ALTER TABLE `wsk_users`
  ADD PRIMARY KEY (`user_id`);

ALTER TABLE `wsk_orders`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `wsk_dishes`
  MODIFY `dish_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

ALTER TABLE `wsk_users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

ALTER TABLE `wsk_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

ALTER TABLE `wsk_orders`
  ADD CONSTRAINT `fk_user_id_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `wsk_users` (`user_id`),
  ADD CONSTRAINT `fk_dish_id_dishes_id` FOREIGN KEY (`dishes_id`) REFERENCES `wsk_dishes` (`dish_id`);

DROP USER IF EXISTS 'restaurantuser'@'localhost';
CREATE USER 'restaurantuser'@'localhost' IDENTIFIED BY 'diippadaappa';
GRANT ALL PRIVILEGES ON `wskrestaurant`.* TO 'restaurantuser'@'localhost';
FLUSH PRIVILEGES;
