INSERT INTO customer (customer_id,email,first_name,last_name,country_code,registered_at,is_active) OVERRIDING SYSTEM VALUE VALUES
(1,'alex.morgan@example.com','Alex','Morgan','US','2025-01-12 10:15+00',true),
(2,'jamie.chen@example.com','Jamie','Chen','CA','2025-02-03 12:00+00',true),
(3,'sam.patel@example.com','Sam','Patel','GB','2025-02-18 09:30+00',true),
(4,'taylor.kim@example.com','Taylor','Kim','US','2025-03-22 16:45+00',true),
(5,'jordan.lee@example.com','Jordan','Lee','AU','2025-04-04 08:10+00',true),
(6,'casey.ross@example.com','Casey','Ross','DE','2025-04-19 14:25+00',true),
(7,'morgan.diaz@example.com','Morgan','Diaz','ES','2025-05-01 11:05+00',true),
(8,'riley.park@example.com','Riley','Park','KR','2025-05-14 18:20+00',true),
(9,'drew.wilson@example.com','Drew','Wilson','NZ','2025-06-02 07:55+00',true),
(10,'skyler.adams@example.com','Skyler','Adams','US','2025-06-05 09:00+00',true),
(11,'robin.foster@example.com','Robin','Foster','IE','2025-06-07 10:30+00',true),
(12,'devon.brooks@example.com','Devon','Brooks','CA','2025-06-09 12:15+00',true),
(13,'quinn.bell@example.com','Quinn','Bell','GB','2025-06-11 14:45+00',true),
(14,'avery.hughes@example.com','Avery','Hughes','US','2025-06-13 16:20+00',true),
(15,'blake.turner@example.com','Blake','Turner','AU','2025-06-15 18:05+00',true);

INSERT INTO product (product_id,sku,product_type,title,release_date,age_rating,price,description,is_active) OVERRIDING SYSTEM VALUE VALUES
(1,'MOV-001','film','The Grand Budapest Hotel','2014-03-06','R',12.99,'A hotel concierge and his lobby boy become entangled in a European caper.',true),
(2,'MOV-002','film','Arrival','2016-09-01','PG-13',14.99,'A linguist works to communicate with visitors from beyond Earth.',true),
(3,'MOV-003','film','Spirited Away','2001-07-20','PG',11.99,'A young girl enters a world ruled by spirits.',true),
(4,'MOV-004','film','Mad Max: Fury Road','2015-05-07','R',13.99,'A desert chase unfolds in a post-apocalyptic wasteland.',true),
(5,'MOV-005','film','The Social Network','2010-10-01','PG-13',10.99,'The origins of a global social networking company.',true),
(6,'MOV-006','film','Moonlight','2016-10-21','R',12.49,'A young man searches for identity and belonging across three chapters.',true),
(7,'MOV-007','film','Knives Out','2019-11-27','PG-13',13.49,'A detective investigates a celebrated mystery novelist’s death.',true),
(8,'MOV-008','film','Parasite','2019-05-30','R',14.49,'Two families become connected through a sequence of unexpected events.',true),
(9,'MOV-009','film','The Incredibles','2004-11-05','PG',9.99,'A family of superheroes returns to action.',true),
(10,'GAM-001','game','Hades','2020-09-17','T',24.99,'Escape attempts through the Greek underworld.',true),
(11,'GAM-002','game','Stardew Valley','2016-02-26','E10+',14.99,'Build a farm and community in a rural valley.',true),
(12,'GAM-003','game','Celeste','2018-01-25','E10+',19.99,'A challenging climb becomes a personal journey.',true),
(13,'GAM-004','game','The Witcher 3: Wild Hunt','2015-05-19','M',39.99,'Track a child of prophecy across a vast fantasy world.',true),
(14,'GAM-005','game','Portal 2','2011-04-18','E10+',9.99,'Solve physics-based puzzles with a portal device.',true),
(15,'GAM-006','game','Hollow Knight','2017-02-24','E10+',14.99,'Explore a ruined insect kingdom beneath the surface.',true),
(16,'GAM-007','game','Disco Elysium','2019-10-15','M',34.99,'Investigate a murder in a city shaped by political history.',true),
(17,'GAM-008','game','Minecraft','2011-11-18','E10+',26.99,'Create and explore worlds built from blocks.',true),
(18,'GAM-009','game','Baldur’s Gate 3','2023-08-03','M',59.99,'Gather a party and shape a role-playing adventure.',true);

INSERT INTO genre (genre_id,name,applies_to) OVERRIDING SYSTEM VALUE VALUES
(1,'Drama','film'),(2,'Science Fiction','film'),(3,'Animation','both'),(4,'Action','both'),(5,'Comedy','both'),(6,'Mystery','film'),(7,'Adventure','both'),(8,'Role-Playing','game'),(9,'Puzzle','game'),(10,'Simulation','game'),(11,'Platformer','game'),(12,'Fantasy','both');

INSERT INTO product_genre (product_id,genre_id) VALUES
(1,5),(1,7),(2,1),(2,2),(3,3),(3,7),(4,4),(4,7),(5,1),(6,1),(7,5),(7,6),(8,1),(8,5),(9,3),(9,4),
(10,4),(10,7),(10,8),(11,5),(11,10),(12,7),(12,11),(13,4),(13,7),(13,8),(13,12),(14,5),(14,9),(15,7),(15,11),(16,1),(16,8),(17,7),(17,10),(18,7),(18,8),(18,12);

INSERT INTO product_detail (product_id,director,duration_minutes,studio,platform,developer) VALUES
(1,'Wes Anderson',99,'Fox Searchlight Pictures',NULL,NULL),
(2,'Denis Villeneuve',116,'Paramount Pictures',NULL,NULL),
(3,'Hayao Miyazaki',125,'Studio Ghibli',NULL,NULL),
(4,'George Miller',120,'Warner Bros. Pictures',NULL,NULL),
(5,'David Fincher',120,'Columbia Pictures',NULL,NULL),
(6,'Barry Jenkins',111,'A24',NULL,NULL),
(7,'Rian Johnson',130,'Lionsgate',NULL,NULL),
(8,'Bong Joon-ho',132,'CJ Entertainment',NULL,NULL),
(9,'Brad Bird',115,'Pixar Animation Studios',NULL,NULL),
(10,NULL,NULL,NULL,'PC / PlayStation / Switch','Supergiant Games'),
(11,NULL,NULL,NULL,'PC / PlayStation / Xbox / Switch','ConcernedApe'),
(12,NULL,NULL,NULL,'PC / PlayStation / Xbox / Switch','Maddy Makes Games'),
(13,NULL,NULL,NULL,'PC / PlayStation / Xbox / Switch','CD Projekt Red'),
(14,NULL,NULL,NULL,'PC / PlayStation / Xbox','Valve'),
(15,NULL,NULL,NULL,'PC / PlayStation / Xbox / Switch','Team Cherry'),
(16,NULL,NULL,NULL,'PC / PlayStation / Xbox / Switch','ZA/UM'),
(17,NULL,NULL,NULL,'PC / PlayStation / Xbox / Switch','Mojang Studios'),
(18,NULL,NULL,NULL,'PC / PlayStation / Xbox','Larian Studios');

INSERT INTO customer_order (order_id,customer_id,ordered_at,status,currency) OVERRIDING SYSTEM VALUE VALUES
(1,1,'2025-06-10 10:00+00','fulfilled','USD'),(2,2,'2025-06-11 12:30+00','fulfilled','CAD'),
(3,3,'2025-06-12 09:15+00','paid','GBP'),(4,4,'2025-06-13 18:40+00','fulfilled','USD'),
(5,5,'2025-06-14 07:25+00','cancelled','AUD'),(6,6,'2025-06-15 13:05+00','fulfilled','EUR'),
(7,7,'2025-06-16 20:10+00','paid','EUR'),(8,8,'2025-06-17 11:50+00','fulfilled','KRW'),
(9,9,'2025-06-18 06:35+00','pending','NZD'),(10,1,'2025-06-20 15:20+00','fulfilled','USD'),
(11,2,'2025-06-21 17:45+00','refunded','CAD'),(12,3,'2025-06-22 08:55+00','fulfilled','GBP');

INSERT INTO order_item (order_item_id,order_id,product_id,quantity,unit_price) OVERRIDING SYSTEM VALUE VALUES
(1,1,1,1,12.99),(2,1,10,1,24.99),(3,2,2,1,14.99),(4,2,11,1,14.99),
(5,3,13,1,39.99),(6,3,14,1,9.99),(7,4,3,1,11.99),(8,4,12,1,19.99),
(9,5,4,1,13.99),(10,6,15,1,14.99),(11,6,8,1,14.49),(12,7,18,1,59.99),
(13,8,9,1,9.99),(14,8,17,1,26.99),(15,9,16,1,34.99),(16,10,10,1,24.99),
(17,10,7,1,13.49),(18,11,5,1,10.99),(19,12,13,1,39.99),(20,12,6,1,12.49),
(21,3,16,1,34.99),(22,4,1,1,12.99),(23,6,14,1,9.99),(24,7,2,1,14.99),(25,9,15,1,14.99);

-- Keep explicit identity values ready for subsequent inserts.
SELECT setval(pg_get_serial_sequence('customer','customer_id'), (SELECT max(customer_id) FROM customer));
SELECT setval(pg_get_serial_sequence('product','product_id'), (SELECT max(product_id) FROM product));
SELECT setval(pg_get_serial_sequence('genre','genre_id'), (SELECT max(genre_id) FROM genre));
SELECT setval(pg_get_serial_sequence('customer_order','order_id'), (SELECT max(order_id) FROM customer_order));
SELECT setval(pg_get_serial_sequence('order_item','order_item_id'), (SELECT max(order_item_id) FROM order_item));
