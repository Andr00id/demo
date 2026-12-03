BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "categories" (
	"id"	INTEGER NOT NULL,
	"category"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "order_items" (
	"id"	INTEGER NOT NULL,
	"order_id"	INTEGER,
	"product_id"	INTEGER,
	"variant_id"	INTEGER,
	"quantity"	INTEGER,
	"price_for_unit"	REAL,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("order_id") REFERENCES "orders"("id"),
	FOREIGN KEY("product_id") REFERENCES "products"("id"),
	FOREIGN KEY("variant_id") REFERENCES "variants"("id")
);
CREATE TABLE IF NOT EXISTS "orders" (
	"id"	INTEGER NOT NULL,
	"order_date"	TEXT,
	"user_id"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("user_id") REFERENCES "users"("id")
);
CREATE TABLE IF NOT EXISTS "production" (
	"id"	INTEGER NOT NULL,
	"production"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "products" (
	"id"	INTEGER NOT NULL,
	"article"	TEXT,
	"category_id"	INTEGER,
	"subcategory_id"	INTEGER,
	"image"	TEXT,
	"product_name"	TEXT,
	"production_id"	INTEGER,
	"description"	TEXT,
	"material"	TEXT,
	"price"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("category_id") REFERENCES "categories"("id"),
	FOREIGN KEY("production_id") REFERENCES "production"("id"),
	FOREIGN KEY("subcategory_id") REFERENCES "subcategory"("id")
);
CREATE TABLE IF NOT EXISTS "roles" (
	"id"	INTEGER NOT NULL,
	"role"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "stocks" (
	"id"	INTEGER NOT NULL,
	"product_id"	INTEGER,
	"variant_id"	INTEGER,
	"quantity_for_order"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("product_id") REFERENCES "products"("id"),
	FOREIGN KEY("variant_id") REFERENCES "variants"("id")
);
CREATE TABLE IF NOT EXISTS "subcategory" (
	"id"	INTEGER NOT NULL,
	"subcategory"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "users" (
	"id"	INTEGER NOT NULL,
	"surname"	TEXT,
	"first_name"	TEXT,
	"second_name"	TEXT,
	"login"	TEXT,
	"role_id"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("role_id") REFERENCES "roles"("id")
);
CREATE TABLE IF NOT EXISTS "variants" (
	"id"	INTEGER NOT NULL,
	"variant"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
INSERT INTO "categories" VALUES (1,'Рюкзаки');
INSERT INTO "categories" VALUES (2,'Укрытия');
INSERT INTO "categories" VALUES (3,'Спальное снаряжение');
INSERT INTO "order_items" VALUES (1,7001,1,1,1,3490.0);
INSERT INTO "order_items" VALUES (2,7001,11,18,2,11200.0);
INSERT INTO "order_items" VALUES (3,7001,27,30,1,1890.0);
INSERT INTO "order_items" VALUES (4,7002,3,6,2,3860.0);
INSERT INTO "order_items" VALUES (5,7002,18,23,1,5680.0);
INSERT INTO "order_items" VALUES (6,7002,24,31,1,5930.0);
INSERT INTO "order_items" VALUES (7,7003,2,4,1,4280.0);
INSERT INTO "order_items" VALUES (8,7003,6,9,1,8880.0);
INSERT INTO "order_items" VALUES (9,7003,13,18,2,22490.0);
INSERT INTO "order_items" VALUES (10,7004,4,3,1,5120.0);
INSERT INTO "order_items" VALUES (11,7004,10,15,2,14850.0);
INSERT INTO "order_items" VALUES (12,7004,23,30,1,8950.0);
INSERT INTO "order_items" VALUES (13,7005,11,18,2,11200.0);
INSERT INTO "order_items" VALUES (14,7005,14,20,1,13560.0);
INSERT INTO "order_items" VALUES (15,7005,17,18,1,4200.0);
INSERT INTO "order_items" VALUES (16,7006,7,14,1,12490.0);
INSERT INTO "order_items" VALUES (17,7006,15,20,1,26900.0);
INSERT INTO "order_items" VALUES (18,7006,22,26,2,7680.0);
INSERT INTO "order_items" VALUES (19,7007,9,13,1,13760.0);
INSERT INTO "order_items" VALUES (20,7007,19,22,2,6480.0);
INSERT INTO "order_items" VALUES (21,7007,28,30,1,4970.0);
INSERT INTO "order_items" VALUES (22,7008,6,10,2,8880.0);
INSERT INTO "order_items" VALUES (23,7008,21,24,1,9820.0);
INSERT INTO "order_items" VALUES (24,7008,25,26,1,9280.0);
INSERT INTO "order_items" VALUES (25,7009,5,8,1,3562.5);
INSERT INTO "order_items" VALUES (26,7009,12,18,1,11880.0);
INSERT INTO "order_items" VALUES (27,7009,30,26,2,990.0);
INSERT INTO "order_items" VALUES (28,7010,8,10,1,8235.0);
INSERT INTO "order_items" VALUES (29,7010,20,18,2,3877.5);
INSERT INTO "order_items" VALUES (30,7010,26,35,1,4680.0);
INSERT INTO "orders" VALUES (7001,'2027-04-12',12);
INSERT INTO "orders" VALUES (7002,'2027-04-30',13);
INSERT INTO "orders" VALUES (7003,'2027-05-01',14);
INSERT INTO "orders" VALUES (7004,'2027-05-04',15);
INSERT INTO "orders" VALUES (7005,'2027-05-10',16);
INSERT INTO "orders" VALUES (7006,'2027-05-16',17);
INSERT INTO "orders" VALUES (7007,'2027-05-24',18);
INSERT INTO "orders" VALUES (7008,'2027-05-31',19);
INSERT INTO "orders" VALUES (7009,'2027-06-01',20);
INSERT INTO "orders" VALUES (7010,'2027-06-01',12);
INSERT INTO "production" VALUES (1,'Лесная артель');
INSERT INTO "production" VALUES (2,'Речной берег');
INSERT INTO "production" VALUES (3,'Земляника');
INSERT INTO "production" VALUES (4,'Скальный двор');
INSERT INTO "production" VALUES (5,'Белый склон');
INSERT INTO "production" VALUES (6,'Вольный ветер');
INSERT INTO "production" VALUES (7,'Северная нить');
INSERT INTO "production" VALUES (8,'Тихий лагерь');
INSERT INTO "products" VALUES (1,'TR-001',1,1,'TR-001.png','Рюкзак «Мох»',1,'Компактный рюкзак с округлой молнией и мягкими лямками для коротких выходов.','Полиэстер 420D, сетчатая подкладка',3490);
INSERT INTO "products" VALUES (2,'TR-002',1,1,'TR-002.png','Рюкзак «Быстрина»',2,'Передняя эластичная шнуровка удерживает ветровку на переходе.','Нейлон 210D рипстоп, эластичный шнур',4280);
INSERT INTO "products" VALUES (3,'TR-003',1,1,'TR-003.png','Рюкзак «Листопад»',3,'Боковые карманы для фляг и передний карман с изогнутой молнией.','Полиэстер 450D, сетка',3860);
INSERT INTO "products" VALUES (4,'TR-004',1,1,'TR-004.png','Рюкзак «Черника»',1,'Вход в основное отделение сворачивается и фиксируется ремнём.','Полиэстер с полиуретановой пропиткой',5120);
INSERT INTO "products" VALUES (5,'TR-005',1,1,'TR-005.png','Рюкзак «Зарница»',2,'Основное отделение открывается по периметру для удобной укладки вещей.','Нейлон 330D, полиэстер',4750);
INSERT INTO "products" VALUES (6,'TR-006',1,2,'TR-006.png','Рюкзак «Перевал»',4,'Верхний клапан и фронтальный сетчатый карман для вещей в дороге.','Нейлон 420D, сетка',8880);
INSERT INTO "products" VALUES (7,'TR-007',1,2,'TR-007.png','Рюкзак «Горизонт»',5,'Два объёмных боковых кармана и регулируемая спинка.','Полиэстер 600D, алюминиевые латы',12490);
INSERT INTO "products" VALUES (8,'TR-008',1,2,'TR-008.png','Рюкзак «Лесник»',1,'Сворачиваемая горловина защищает содержимое от брызг.','Нейлон рипстоп 420D',10980);
INSERT INTO "products" VALUES (9,'TR-009',1,2,'TR-009.png','Рюкзак «Рассвет»',3,'Клапан регулируется по высоте, на поясном ремне предусмотрены карманы.','Нейлон 500D, вспененный полиэтилен',13760);
INSERT INTO "products" VALUES (10,'TR-010',1,2,'TR-010.png','Рюкзак «Камень»',4,'Боковые стяжки фиксируют груз, широкий пояс распределяет нагрузку.','Полиэстер 600D, алюминиевые латы',14850);
INSERT INTO "products" VALUES (11,'TR-011',2,3,'TR-011.png','Палатка «Роща»',5,'Самонесущая полусфера с перекрёстными дугами и тамбуром.','Полиэстер 68D, дуги из алюминия',11200);
INSERT INTO "products" VALUES (12,'TR-012',2,3,'TR-012.png','Палатка «Песчаник»',6,'Туннельная конструкция на трёх дугах с торцевым входом.','Полиэстер 75D, дуги из дюралюминия',15840);
INSERT INTO "products" VALUES (13,'TR-013',2,3,'TR-013.png','Палатка «Седловина»',4,'Низкий купол с перекрёстными дугами и тамбуром для снаряжения.','Силиконизированный нейлон, алюминий',22490);
INSERT INTO "products" VALUES (14,'TR-014',2,3,'TR-014.png','Палатка «Уголёк»',7,'Двухслойная полусфера с боковым тамбуром.','Полиэстер 75D, алюминий',13560);
INSERT INTO "products" VALUES (15,'TR-015',2,3,'TR-015.png','Палатка «Слобода»',8,'Высокая кемпинговая палатка с почти вертикальными стенками.','Полиэстер 190T, стальной каркас',26900);
INSERT INTO "products" VALUES (16,'TR-016',2,3,'TR-016.png','Палатка «Ельник»',5,'Туннельная палатка с удлинённым передним тамбуром для рюкзаков.','Нейлон 70D с пропиткой, алюминий',18700);
INSERT INTO "products" VALUES (17,'TR-017',2,4,'TR-017.png','Тент «Жнивьё»',6,'Прямоугольное полотнище для двускатной установки между опорами.','Полиэстер рипстоп, полиуретановое покрытие',4200);
INSERT INTO "products" VALUES (18,'TR-018',2,4,'TR-018.png','Тент «Поляна»',8,'Шестиугольный тент с усиленными точками крепления растяжек.','Нейлон 70D, стропа',5680);
INSERT INTO "products" VALUES (19,'TR-019',2,4,'TR-019.png','Тент «Терракота»',3,'Квадратный тент с центральной петлёй можно установить домиком.','Полиэстер 210T с пропиткой',6480);
INSERT INTO "products" VALUES (20,'TR-020',2,4,'TR-020.png','Тент «Стриж»',2,'Ромбовидное укрытие с двумя основными точками подвеса.','Силиконизированный нейлон 40D',5170);
INSERT INTO "products" VALUES (21,'TR-021',2,4,'TR-021.png','Тент «Дюна»',8,'Широкий групповой навес на четырёх опорах.','Полиэстер 300D, стальные стойки',9820);
INSERT INTO "products" VALUES (22,'TR-022',3,5,'TR-022.png','Спальник «Озеро»',7,'Кокон с капюшоном и поперечными секциями утеплителя.','Нейлон 40D, полиэфирное волокно',7680);
INSERT INTO "products" VALUES (23,'TR-023',3,5,'TR-023.png','Спальник «Костёр»',5,'Тёплый кокон с диагональной стёжкой и планкой вдоль молнии.','Полиэстер рипстоп, синтетический пух',8950);
INSERT INTO "products" VALUES (24,'TR-024',3,5,'TR-024.png','Спальник «Опушка»',1,'Прямоугольный мешок расстёгивается в одеяло.','Полиэстер 190T, полая синтетическая нить',5930);
INSERT INTO "products" VALUES (25,'TR-025',3,5,'TR-025.png','Спальник «Сумерки»',7,'Зауженный кокон с регулируемым капюшоном и мягкой подкладкой.','Нейлон 30D, микроволокно',9280);
INSERT INTO "products" VALUES (26,'TR-026',3,5,'TR-026.png','Спальник «Морошка»',3,'Мешок-одеяло с боковой молнией и карманом для мелочей.','Полиэстер 210T, холлофайбер',6240);
INSERT INTO "products" VALUES (27,'TR-027',3,6,'TR-027.png','Коврик «Лишайник»',1,'Ячеистый складной коврик собирается гармошкой.','Вспененный полиэтилен',1890);
INSERT INTO "products" VALUES (28,'TR-028',3,6,'TR-028.png','Коврик «Волна»',2,'Надувной прямоугольный коврик с поперечными камерами и клапаном.','Нейлон 40D, термополиуретан',4970);
INSERT INTO "products" VALUES (29,'TR-029',3,6,'TR-029.png','Коврик «Глина»',8,'Самонадувающийся коврик с округлыми углами и поворотным клапаном.','Полиэстер 75D, открытоячеистая пена',5460);
INSERT INTO "products" VALUES (30,'TR-030',3,6,'TR-030.png','Коврик «Олива»',6,'Гладкий пенополиэтиленовый коврик сворачивается в рулон.','Двухслойный вспененный полиэтилен',1320);
INSERT INTO "products" VALUES (31,'TR-031',3,6,NULL,'Коврик «Слива»',7,'Зауженный надувной коврик с продольными камерами.','Нейлон 30D, термополиуретан',6480);
INSERT INTO "roles" VALUES (1,'Администратор');
INSERT INTO "roles" VALUES (2,'Менеджер');
INSERT INTO "roles" VALUES (3,'Авторизованный пользователь');
INSERT INTO "stocks" VALUES (1,1,1,0);
INSERT INTO "stocks" VALUES (2,1,2,0);
INSERT INTO "stocks" VALUES (3,1,3,0);
INSERT INTO "stocks" VALUES (4,2,2,0);
INSERT INTO "stocks" VALUES (5,2,3,1);
INSERT INTO "stocks" VALUES (6,2,4,2);
INSERT INTO "stocks" VALUES (7,3,5,0);
INSERT INTO "stocks" VALUES (8,3,6,2);
INSERT INTO "stocks" VALUES (9,3,7,1);
INSERT INTO "stocks" VALUES (10,4,3,1);
INSERT INTO "stocks" VALUES (11,4,4,1);
INSERT INTO "stocks" VALUES (12,4,8,2);
INSERT INTO "stocks" VALUES (13,5,6,1);
INSERT INTO "stocks" VALUES (14,5,7,2);
INSERT INTO "stocks" VALUES (15,5,8,2);
INSERT INTO "stocks" VALUES (16,6,9,1);
INSERT INTO "stocks" VALUES (17,6,10,2);
INSERT INTO "stocks" VALUES (18,6,11,3);
INSERT INTO "stocks" VALUES (19,7,12,5);
INSERT INTO "stocks" VALUES (20,7,13,4);
INSERT INTO "stocks" VALUES (21,7,14,2);
INSERT INTO "stocks" VALUES (22,8,10,2);
INSERT INTO "stocks" VALUES (23,8,12,1);
INSERT INTO "stocks" VALUES (24,8,13,8);
INSERT INTO "stocks" VALUES (25,9,13,3);
INSERT INTO "stocks" VALUES (26,9,14,9);
INSERT INTO "stocks" VALUES (27,9,15,5);
INSERT INTO "stocks" VALUES (28,10,14,4);
INSERT INTO "stocks" VALUES (29,10,15,7);
INSERT INTO "stocks" VALUES (30,10,16,8);
INSERT INTO "stocks" VALUES (31,11,17,2);
INSERT INTO "stocks" VALUES (32,11,18,4);
INSERT INTO "stocks" VALUES (33,11,19,6);
INSERT INTO "stocks" VALUES (34,12,18,0);
INSERT INTO "stocks" VALUES (35,12,19,1);
INSERT INTO "stocks" VALUES (36,12,20,0);
INSERT INTO "stocks" VALUES (37,13,17,8);
INSERT INTO "stocks" VALUES (38,13,18,6);
INSERT INTO "stocks" VALUES (39,13,19,5);
INSERT INTO "stocks" VALUES (40,14,18,3);
INSERT INTO "stocks" VALUES (41,14,19,1);
INSERT INTO "stocks" VALUES (42,14,20,2);
INSERT INTO "stocks" VALUES (43,15,20,1);
INSERT INTO "stocks" VALUES (44,15,21,3);
INSERT INTO "stocks" VALUES (45,15,22,2);
INSERT INTO "stocks" VALUES (46,16,18,12);
INSERT INTO "stocks" VALUES (47,16,19,2);
INSERT INTO "stocks" VALUES (48,16,20,1);
INSERT INTO "stocks" VALUES (49,17,18,4);
INSERT INTO "stocks" VALUES (50,17,20,2);
INSERT INTO "stocks" VALUES (51,17,22,7);
INSERT INTO "stocks" VALUES (52,18,20,0);
INSERT INTO "stocks" VALUES (53,18,22,2);
INSERT INTO "stocks" VALUES (54,18,23,0);
INSERT INTO "stocks" VALUES (55,19,20,4);
INSERT INTO "stocks" VALUES (56,19,22,1);
INSERT INTO "stocks" VALUES (57,19,23,7);
INSERT INTO "stocks" VALUES (58,20,17,2);
INSERT INTO "stocks" VALUES (59,20,18,0);
INSERT INTO "stocks" VALUES (60,20,19,4);
INSERT INTO "stocks" VALUES (61,21,22,1);
INSERT INTO "stocks" VALUES (62,21,23,4);
INSERT INTO "stocks" VALUES (63,21,24,3);
INSERT INTO "stocks" VALUES (64,22,25,4);
INSERT INTO "stocks" VALUES (65,22,26,5);
INSERT INTO "stocks" VALUES (66,22,27,3);
INSERT INTO "stocks" VALUES (67,23,28,0);
INSERT INTO "stocks" VALUES (68,23,29,1);
INSERT INTO "stocks" VALUES (69,23,30,3);
INSERT INTO "stocks" VALUES (70,24,31,10);
INSERT INTO "stocks" VALUES (71,24,32,6);
INSERT INTO "stocks" VALUES (72,24,33,2);
INSERT INTO "stocks" VALUES (73,25,26,1);
INSERT INTO "stocks" VALUES (74,25,34,7);
INSERT INTO "stocks" VALUES (75,25,35,5);
INSERT INTO "stocks" VALUES (76,26,33,2);
INSERT INTO "stocks" VALUES (77,26,30,1);
INSERT INTO "stocks" VALUES (78,26,35,0);
INSERT INTO "stocks" VALUES (79,27,25,4);
INSERT INTO "stocks" VALUES (80,27,33,6);
INSERT INTO "stocks" VALUES (81,27,30,2);
INSERT INTO "stocks" VALUES (82,28,32,3);
INSERT INTO "stocks" VALUES (83,28,29,6);
INSERT INTO "stocks" VALUES (84,28,30,2);
INSERT INTO "stocks" VALUES (85,29,28,2);
INSERT INTO "stocks" VALUES (86,29,27,8);
INSERT INTO "stocks" VALUES (87,29,35,7);
INSERT INTO "stocks" VALUES (88,30,31,2);
INSERT INTO "stocks" VALUES (89,30,26,9);
INSERT INTO "stocks" VALUES (90,30,34,5);
INSERT INTO "stocks" VALUES (91,31,33,3);
INSERT INTO "stocks" VALUES (92,31,30,7);
INSERT INTO "subcategory" VALUES (1,'Однодневные рюкзаки');
INSERT INTO "subcategory" VALUES (2,'Треккинговые рюкзаки');
INSERT INTO "subcategory" VALUES (3,'Палатки');
INSERT INTO "subcategory" VALUES (4,'Тенты');
INSERT INTO "subcategory" VALUES (5,'Спальные мешки');
INSERT INTO "subcategory" VALUES (6,'Коврики');
INSERT INTO "users" VALUES (1,'Белов','Максим','Андреевич','m.belov',1);
INSERT INTO "users" VALUES (2,'Смирнова','Алёна','Игоревна','a.smirnova',1);
INSERT INTO "users" VALUES (3,'Ушаков','Роман','Олегович','r.ushakov',1);
INSERT INTO "users" VALUES (4,'Громова','Тамара','Ильинична','t.gromova',1);
INSERT INTO "users" VALUES (5,'Носова','Ольга','Павловна','o.nosova',2);
INSERT INTO "users" VALUES (6,'Ефимов','Глеб','Петрович','g.efimov',2);
INSERT INTO "users" VALUES (7,'Кирсанов','Вадим','Ильич','v.kirsanov',2);
INSERT INTO "users" VALUES (8,'Миронова','Вера','Юрьевна','v.mironova',2);
INSERT INTO "users" VALUES (9,'Мазур','Лев','Антонович','l.mazur',2);
INSERT INTO "users" VALUES (10,'Синицына','Марина','Даниловна','m.sinitsyna',2);
INSERT INTO "users" VALUES (11,'Чернов','Андрей','Борисович','a.chernov',2);
INSERT INTO "users" VALUES (12,'Дроздова','Лидия','Викторовна','l.drozdova',3);
INSERT INTO "users" VALUES (13,'Сафонов','Павел','Григорьевич','p.safonov',3);
INSERT INTO "users" VALUES (14,'Тихонова','Анна','Дмитриевна','a.tikhonova',3);
INSERT INTO "users" VALUES (15,'Зимин','Олег','Романович','o.zimin',3);
INSERT INTO "users" VALUES (16,'Корнева','Инга','Олеговна','i.korneva',3);
INSERT INTO "users" VALUES (17,'Власов','Иван','Денисович','i.vlasov',3);
INSERT INTO "users" VALUES (18,'Горина','Ирина','Владимировна','i.gorina',3);
INSERT INTO "users" VALUES (19,'Давыдов','Артур','Витальевич','a.davydov',3);
INSERT INTO "users" VALUES (20,'Борисова','Нина','Сергеевна','n.borisova',3);
INSERT INTO "variants" VALUES (1,'12 л');
INSERT INTO "variants" VALUES (2,'15 л');
INSERT INTO "variants" VALUES (3,'20 л');
INSERT INTO "variants" VALUES (4,'25 л');
INSERT INTO "variants" VALUES (5,'18 л');
INSERT INTO "variants" VALUES (6,'22 л');
INSERT INTO "variants" VALUES (7,'28 л');
INSERT INTO "variants" VALUES (8,'30 л');
INSERT INTO "variants" VALUES (9,'35 л');
INSERT INTO "variants" VALUES (10,'40 л');
INSERT INTO "variants" VALUES (11,'45 л');
INSERT INTO "variants" VALUES (12,'50 л');
INSERT INTO "variants" VALUES (13,'60 л');
INSERT INTO "variants" VALUES (14,'70 л');
INSERT INTO "variants" VALUES (15,'80 л');
INSERT INTO "variants" VALUES (16,'95 л');
INSERT INTO "variants" VALUES (17,'1 место');
INSERT INTO "variants" VALUES (18,'2 места');
INSERT INTO "variants" VALUES (19,'3 места');
INSERT INTO "variants" VALUES (20,'4 места');
INSERT INTO "variants" VALUES (21,'5 мест');
INSERT INTO "variants" VALUES (22,'6 мест');
INSERT INTO "variants" VALUES (23,'8 мест');
INSERT INTO "variants" VALUES (24,'10 мест');
INSERT INTO "variants" VALUES (25,'160 см');
INSERT INTO "variants" VALUES (26,'175 см');
INSERT INTO "variants" VALUES (27,'190 см');
INSERT INTO "variants" VALUES (28,'170 см');
INSERT INTO "variants" VALUES (29,'185 см');
INSERT INTO "variants" VALUES (30,'200 см');
INSERT INTO "variants" VALUES (31,'150 см');
INSERT INTO "variants" VALUES (32,'165 см');
INSERT INTO "variants" VALUES (33,'180 см');
INSERT INTO "variants" VALUES (34,'195 см');
INSERT INTO "variants" VALUES (35,'210 см');
COMMIT;
