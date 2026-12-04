CREATE TABLE IF NOT EXISTS `rarities` (
	`id` INTEGER PRIMARY KEY AUTOINCREMENT,
	`name` VARCHAR(50) NOT NULL UNIQUE,
	`drop_rate` DECIMAL(4,2) NOT NULL
);


CREATE TABLE IF NOT EXISTS `items` (
	`id` INTEGER PRIMARY KEY AUTOINCREMENT,
	`name` VARCHAR(100) NOT NULL UNIQUE,
	`item_type` VARCHAR(30) NOT NULL,
	`rarity_id` INTEGER NOT NULL REFERENCES `rarities`(`id`),
	`consumable` BOOLEAN NOT NULL DEFAULT false
);


CREATE TABLE IF NOT EXISTS `item_effects` (
	`item_id` INTEGER NOT NULL REFERENCES `items`(`id`),
	`stat` VARCHAR(20) NOT NULL,
	`value` INTEGER NOT NULL,
	PRIMARY KEY(`item_id`, `stat`)
);


CREATE TABLE IF NOT EXISTS `characters` (
	`id` INTEGER PRIMARY KEY AUTOINCREMENT,
	`name` VARCHAR(50) NOT NULL UNIQUE,
	`hp` INTEGER NOT NULL,
	`defense` INTEGER NOT NULL,
	`attack` INTEGER NOT NULL
);


CREATE TABLE IF NOT EXISTS `monsters` (
	`id` INTEGER PRIMARY KEY AUTOINCREMENT,
	`name` VARCHAR(50) NOT NULL UNIQUE,
	`hp` INTEGER NOT NULL,
	`defense` INTEGER NOT NULL,
	`attack` INTEGER NOT NULL
);


CREATE TABLE IF NOT EXISTS `monster_drops` (
	`monster_id` INTEGER NOT NULL REFERENCES `monsters`(`id`),
	`item_id` INTEGER NOT NULL REFERENCES `items`(`id`),
	PRIMARY KEY(`monster_id`, `item_id`)
);


CREATE TABLE IF NOT EXISTS `vagues` (
	`id` INTEGER PRIMARY KEY AUTOINCREMENT,
	`start_number` INTEGER NOT NULL,
	`end_number` INTEGER NOT NULL
);


CREATE TABLE IF NOT EXISTS `vague_monsters` (
	`vague_id` INTEGER NOT NULL REFERENCES `vagues`(`id`),
	`monster_id` INTEGER NOT NULL REFERENCES `monsters`(`id`),
	PRIMARY KEY(`vague_id`, `monster_id`)
);


CREATE TABLE IF NOT EXISTS `difficulty` (
	`lap` INTEGER PRIMARY KEY,
	`health_multiplier` DECIMAL(4,2) NOT NULL,
	`attack_multiplier` DECIMAL(4,2) NOT NULL,
	`defense_multiplier` DECIMAL(4,2) NOT NULL,
	`item_multiplier` DECIMAL(4,2) NOT NULL
);


CREATE TABLE IF NOT EXISTS `scores` (
	`id` INTEGER PRIMARY KEY AUTOINCREMENT,
	`player_name` VARCHAR(50) NOT NULL,
	`score` INTEGER NOT NULL
);


CREATE TABLE IF NOT EXISTS `saves` (
	`id` INTEGER PRIMARY KEY AUTOINCREMENT,
	`player_name` VARCHAR(50) NOT NULL,
	`score` INTEGER NOT NULL,
	`vague_actuelle` INTEGER NOT NULL DEFAULT 1
);


CREATE TABLE IF NOT EXISTS `save_characters` (
	`id` INTEGER PRIMARY KEY AUTOINCREMENT,
	`save_id` INTEGER NOT NULL REFERENCES `saves`(`id`) ON DELETE CASCADE,
	`character_id` INTEGER NOT NULL REFERENCES `characters`(`id`),
	`hp` INTEGER NOT NULL
);


CREATE TABLE IF NOT EXISTS `save_character_equipment` (
	`save_character_id` INTEGER NOT NULL REFERENCES `save_characters`(`id`) ON DELETE CASCADE,
	`item_id` INTEGER NOT NULL REFERENCES `items`(`id`),
	PRIMARY KEY(`save_character_id`, `item_id`)
);


CREATE TABLE IF NOT EXISTS `save_monsters` (
	`id` INTEGER PRIMARY KEY AUTOINCREMENT,
	`save_id` INTEGER NOT NULL REFERENCES `saves`(`id`) ON DELETE CASCADE,
	`monster_id` INTEGER NOT NULL REFERENCES `monsters`(`id`),
	`hp` INTEGER NOT NULL
);


CREATE TABLE IF NOT EXISTS `save_inventory` (
	`save_id` INTEGER NOT NULL REFERENCES `saves`(`id`) ON DELETE CASCADE,
	`item_id` INTEGER NOT NULL REFERENCES `items`(`id`),
	`quantity` INTEGER NOT NULL DEFAULT 1,
	PRIMARY KEY(`save_id`, `item_id`)
);


-- Populate rarities
INSERT INTO `rarities` (`name`, `drop_rate`) VALUES
	('Common', 0.60),
	('Uncommon', 0.25),
	('Rare', 0.10),
	('Epic', 0.04),
	('Legendary', 0.01);

-- Populate items
INSERT INTO `items` (`name`, `item_type`, `rarity_id`, `consumable`) VALUES
	('Wooden Sword', 'weapon', 1, 0),
	('Iron Sword', 'weapon', 2, 0),
	('Flame Blade', 'weapon', 4, 0),
	('Excalibur', 'weapon', 5, 0),
	('Leather Armor', 'armor', 1, 0),
	('Chainmail', 'armor', 2, 0),
	('Dragon Scale Armor', 'armor', 4, 0),
	('Small Potion', 'potion', 1, 1),
	('Large Potion', 'potion', 2, 1),
	('Elixir of Life', 'potion', 5, 1);

-- Populate item_effects
INSERT INTO `item_effects` (`item_id`, `stat`, `value`) VALUES
	(1, 'attack', 5),
	(2, 'attack', 12),
	(3, 'attack', 25),
	(4, 'attack', 50),
	(5, 'defense', 5),
	(6, 'defense', 12),
	(7, 'defense', 30),
	(8, 'hp', 20),
	(9, 'hp', 50),
	(10, 'hp', 100);

-- Populate characters
INSERT INTO `characters` (`name`, `hp`, `defense`, `attack`) VALUES
	('Knight', 120, 15, 10),
	('Mage', 80, 5, 20),
	('Archer', 90, 8, 15),
	('Healer', 100, 10, 8);

-- Populate monsters
INSERT INTO `monsters` (`name`, `hp`, `defense`, `attack`) VALUES
	('Goblin', 30, 2, 5),
	('Orc', 60, 5, 10),
	('Troll', 100, 10, 15),
	('Dragon', 250, 20, 30),
	('Skeleton', 40, 3, 8);

-- Populate monster_drops
INSERT INTO `monster_drops` (`monster_id`, `item_id`) VALUES
	(1, 1),
	(1, 8),
	(2, 2),
	(2, 5),
	(3, 6),
	(3, 9),
	(4, 4),
	(4, 7),
	(4, 10),
	(5, 3);

-- Populate vagues
INSERT INTO `vagues` (`start_number`, `end_number`) VALUES
	(1, 5),
	(6, 10),
	(11, 15),
	(16, 20);

-- Populate vague_monsters
INSERT INTO `vague_monsters` (`vague_id`, `monster_id`) VALUES
	(1, 1),
	(1, 5),
	(2, 2),
	(2, 5),
	(3, 2),
	(3, 3),
	(4, 3),
	(4, 4);

-- Populate difficulty
INSERT INTO `difficulty` (`lap`, `health_multiplier`, `attack_multiplier`, `defense_multiplier`, `item_multiplier`) VALUES
	(1, 1.00, 1.00, 1.00, 1.00),
	(2, 1.25, 1.20, 1.10, 1.15),
	(3, 1.50, 1.40, 1.25, 1.30),
	(4, 2.00, 1.75, 1.50, 1.50);

-- Populate scores
INSERT INTO `scores` (`player_name`, `score`) VALUES
	('Alice', 1500),
	('Bob', 1200),
	('Charlie', 900);

-- Populate saves
INSERT INTO `saves` (`player_name`, `score`) VALUES
	('Alice', 800),
	('Bob', 450);

-- Populate save_characters
INSERT INTO `save_characters` (`save_id`, `character_id`, `hp`) VALUES
	(1, 1, 110),
	(1, 2, 65),
	(2, 3, 90),
	(2, 4, 85);

-- Populate save_character_equipment
INSERT INTO `save_character_equipment` (`save_character_id`, `item_id`) VALUES
	(1, 2),
	(1, 6),
	(2, 3),
	(3, 1),
	(4, 5);

-- Populate save_monsters
INSERT INTO `save_monsters` (`save_id`, `monster_id`, `hp`) VALUES
	(1, 2, 45),
	(1, 3, 100),
	(2, 1, 20);

-- Populate save_inventory
INSERT INTO `save_inventory` (`save_id`, `item_id`, `quantity`) VALUES
	(1, 8, 3),
	(1, 9, 1),
	(2, 8, 5),
	(2, 10, 1);