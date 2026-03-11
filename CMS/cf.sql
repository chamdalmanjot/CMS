--
-- Database: `cafe_db`
-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `title` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `category_id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `image_id` int(11) DEFAULT NULL,
  `available` tinyint(4) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `title`, `summary`, `description`, `category_id`, `staff_id`, `image_id`) VALUES
-- Category 1: Coffee
(1, 'Espresso', 'Rich and intense', 'A concentrated shot of coffee brewed by forcing hot water through finely-ground beans.', 1, 1, 1),
(2, 'Cappuccino', 'Perfectly balanced', 'Double shot of espresso with equal parts steamed milk and deep layers of foam.', 1, 1, 2),
(3, 'Latte', 'Smooth and creamy', 'A mild coffee drink made with espresso and a generous amount of steamed milk.', 1, 2, 3),
(4, 'Americano', 'Classic black coffee', 'Espresso shots topped with hot water for a smooth, clean finish.', 1, 3, 4),
(5, 'Mocha', 'Chocolatey goodness', 'A delicious blend of espresso, chocolate syrup, and steamed milk.', 1, 1, 5),
(6, 'Caramel Macchiato', 'Sweet and layered', 'Freshly steamed milk with vanilla-flavored syrup marked with espresso and caramel.', 1, 2, 6),
-- Category 2: Non-Coffee
(7, 'Hot Chocolate', 'Rich cocoa comfort', 'Velvety smooth chocolate melted into steamed milk.', 2, 3, 7),
(8, 'Matcha Latte', 'Earthy green tea', 'Finely ground green tea powder whisked with hot milk.', 2, 2, 8),
(9, 'Milk Tea', 'Classic brewed tea', 'Strongly brewed tea mixed with milk and a hint of sweetness.', 2, 2, 9),
(10, 'Strawberry Smoothie', 'Fresh and fruity', 'Blended fresh strawberries with yogurt and ice.', 2, 3, 10),
(11, 'Mango Juice', 'Tropical delight', '100% natural mango puree served chilled.', 2, 3, 11),
(12, 'Iced Lemon Tea', 'Refreshing citrus', 'House-brewed black tea with fresh lemon slices and ice.', 2, 1, 12),
-- Category 3: Pastries
(13, 'Croissant', 'Flaky and buttery', 'A classic French pastry with a golden, crispy exterior.', 3, 1, 13),
(14, 'Chocolate Muffin', 'Double chocolate treat', 'Moist muffin packed with premium chocolate chunks.', 3, 1, 14),
(15, 'Cheesecake', 'New York style', 'Rich and creamy cheesecake on a buttery graham cracker crust.', 3, 2, 15),
(16, 'Brownie', 'Fudgy and dense', 'Intense chocolate brownie with a crackly top.', 3, 3, 16),
(17, 'Cookies', 'Classic Choc-Chip', 'Soft-baked cookies with melting chocolate morsels.', 3, 1, 17),
(18, 'Banana Bread', 'Toasted perfection', 'Sweet, moist bread made from ripe bananas and walnuts.', 3, 2, 18),
-- Category 4: Meals
(19, 'Club Sandwich', 'Triple-decker classic', 'Toasted bread with turkey, bacon, lettuce, tomato, and mayo.', 4, 1, 19),
(20, 'Ham & Cheese Sandwich', 'Simple and savory', 'Premium ham and melted cheddar on artisanal sourdough.', 4, 1, 20),
(21, 'Chicken Panini', 'Grilled to perfection', 'Seasoned chicken breast with pesto and mozzarella.', 4, 3, 21),
(22, 'Tuna Sandwich', 'Fresh deli style', 'Tuna salad with celery and herbs on whole wheat bread.', 4, 2, 22),
(23, 'Egg & Bacon Toast', 'Breakfast favorite', 'Perfectly fried egg and crispy bacon on thick-cut toast.', 4, 3, 23),
(24, 'Caesar Salad', 'Crisp and fresh', 'Romaine lettuce, croutons, and parmesan with house dressing.', 4, 2, 24);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `navigation` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`, `description`, `navigation`) VALUES
(1, 'Coffee', 'Expertly roasted beans', 1),
(2, 'Non-Coffee Drinks', 'Refreshing alternatives', 1),
(3, 'Pastries & Desserts', 'Sweet treats and bakes', 1),
(4, 'Sandwiches & Light Meals', 'Freshly prepared bites', 1);

-- --------------------------------------------------------

--
-- Table structure for table `image`
--

CREATE TABLE `image` (
  `id` int(11) NOT NULL,
  `file` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `image`
--

INSERT INTO `image` (`id`, `file`, `alt`) VALUES
(1, 'espresso.png', 'A fresh shot of espresso'),
(2, 'cappuccino.png', 'Cappuccino with latte art'),
(3, 'latte.png', 'Creamy caffe latte'),
(4, 'americano.png', 'Hot Americano coffee'),
(5, 'mocha.png', 'Iced chocolate mocha'),
(6, 'caramel-macchiato.png', 'Caramel Macchiato with drizzle'),
(7, 'hot-chocolate.png', 'Hot chocolate with marshmallows'),
(8, 'matcha-latte.png', 'Green tea matcha latte'),
(9, 'milk-tea.png', 'Classic milk tea with pearls'),
(10, 'strawberry-smoothie.png', 'Fresh strawberry smoothie'),
(11, 'mango-juice.png', 'Chilled mango juice'),
(12, 'iced-lemon-tea.png', 'Glass of iced lemon tea'),
(13, 'croissant.png', 'Golden buttery croissant'),
(14, 'chocolate-muffin.png', 'Double chocolate chip muffin'),
(15, 'cheesecake.png', 'Slice of New York cheesecake'),
(16, 'brownie.png', 'Chocolate fudge brownie'),
(17, 'cookies.png', 'Batch of chocolate chip cookies'),
(18, 'banana-bread.png', 'Sliced toasted banana bread'),
(19, 'club-sandwich.png', 'Classic club sandwich with sides'),
(20, 'ham-cheese-sandwich.png', 'Grilled ham and cheese'),
(21, 'chicken-panini.png', 'Pressed chicken and pesto panini'),
(22, 'tuna-sandwich.png', 'Tuna salad sandwich'),
(23, 'egg-bacon-toast.png', 'Breakfast toast with egg and bacon'),
(24, 'caesar-salad.png', 'Fresh Caesar salad');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `id` int(11) NOT NULL,
  `forename` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `surname` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `joined` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `picture` varchar(254) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `forename`, `surname`, `email`, `password`, `picture`) VALUES
(1, 'Erza', 'Scarlet', 'titania@fairytail.com', 'requip_master_77', 'erza.jpg'),
(2, 'Lucy', 'Heartfilia', 'lucy@fairytail.com', 'celestial_key_12', 'lucy.jpg'),
(3, 'Natsu', 'Dragneel', 'natsu@fairytail.com', 'fire_dragon_roar', 'natsu.jpg');

--
-- Indexes and Constraints
--

ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `title` (`title`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `staff_id` (`staff_id`),
  ADD KEY `image_id` (`image_id`);

ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

ALTER TABLE `image`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `staff`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

ALTER TABLE `product`
  ADD CONSTRAINT `cat_fk` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`),
  ADD CONSTRAINT `img_fk` FOREIGN KEY (`image_id`) REFERENCES `image` (`id`),
  ADD CONSTRAINT `staff_fk` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`);