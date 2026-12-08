-- 萍乡工务段 2026-09-23 计划 seed 数据（点内作业，含天窗）
-- 由 xlsx 自动生成
USE railway_skylight;

-- 清空旧数据，保证可重复执行
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE coordination;
TRUNCATE TABLE task_dependency;
TRUNCATE TABLE personnel;
TRUNCATE TABLE work_task;
TRUNCATE TABLE skylight;
SET FOREIGN_KEY_CHECKS = 1;

-- 1) 天窗（21 个，含日期/登记站/负责人）
INSERT INTO skylight (id, plan_date, line_name, direction, register_station, start_time, end_time, main_unit, leader) VALUES
(1,'2026-09-23','沪昆','上行','泉江','08:15:00','10:45:00','萍乡工务段',''),
(2,'2026-09-23','沪昆','下行','芦溪','10:30:00','13:00:00','萍乡工务段',''),
(3,'2026-09-23','沪昆','站内上行','芦溪','08:30:00','11:00:00','萍乡工务段',''),
(4,'2026-09-23','沪昆','站内,站内下行','芦溪','10:30:00','13:00:00','萍乡工务段',''),
(5,'2026-09-23','沪昆','站内,站内上行','白源','08:10:00','10:40:00','萍乡工务段',''),
(6,'2026-09-23','沪昆','下行','白源','10:40:00','13:10:00','萍乡工务段',''),
(7,'2026-09-23','沪昆','站内','','11:05:00','14:05:00','萍乡工务段','萍乡工务段（负责人:主任：卢瑜,联系电话:13979098893）'),
(8,'2026-09-23','沪昆','站内,站内下行','萍乡新场','11:05:00','13:35:00','萍乡工务段',''),
(9,'2026-09-23','沪昆','站内,站内上行','萍乡新场','07:30:00','09:20:00','萍乡工务段',''),
(10,'2026-09-23','沪昆','上行','灯芯桥','07:40:00','10:10:00','萍乡工务段',''),
(11,'2026-09-23','沪昆','下行','姚家洲','10:45:00','13:15:00','萍乡工务段',''),
(12,'2026-09-23','沪昆','站内,站内上行','姚家洲','08:00:00','10:30:00','萍乡工务段',''),
(13,'2026-09-23','沪昆','站内上行','姚家洲','08:00:00','10:30:00','萍乡工务段',''),
(14,'2026-09-23','沪昆','站内上行','姚家洲','08:00:00','10:00:00','萍乡工务段',''),
(15,'2026-09-23','沪昆','站内下行','姚家洲','11:35:00','13:35:00','萍乡工务段',''),
(16,'2026-09-23','沪昆','站内,站内下行','姚家洲','11:35:00','13:35:00','萍乡工务段',''),
(17,'2026-09-23','沪昆','站内上行','灯芯桥','07:40:00','10:10:00','萍乡工务段',''),
(18,'2026-09-23','沪昆','站内下行','灯芯桥','10:25:00','12:55:00','萍乡工务段',''),
(19,'2026-09-23','萍乡联络甲','站内','萍乡老场','06:30:00','08:30:00','萍乡工务段',''),
(20,'2026-09-23','萍乡联络甲','单线','萍乡老场','06:30:00','08:30:00','萍乡工务段',''),
(21,'2026-09-23','沪昆','站内,站内下行','泉江','10:40:00','13:10:00','萍乡工务段','');

-- 2) 作业任务（42 条）
INSERT INTO work_task (id, skylight_id, serial_no, workshop, work_area, profession, work_unit_code, start_time, end_time, work_type, work_category) VALUES
(1,1,1,'萍乡线路车间','芦溪线路维修工区','工务','芦溪-泉江','08:30:00','10:45:00','点内','正常'),
(2,2,2,'萍乡线路车间','芦溪线路维修工区','工务','芦溪-泉江','10:30:00','13:00:00','点内','正常'),
(3,3,3,'萍乡线路车间','芦溪线路维修工区','工务','芦溪站内','08:30:00','11:00:00','点内','正常'),
(4,4,4,'萍乡线路车间','芦溪线路维修工区','工务','芦溪站内','10:30:00','13:00:00','点内','正常'),
(5,5,10,'萍乡线路车间','白源线路工区','工务','列4区','08:10:00','10:40:00','点内','正常'),
(6,2,11,'萍乡线路车间','白源线路工区','工务','白源-泉江','10:30:00','13:00:00','点内','正常'),
(7,6,12,'萍乡线路车间','白源线路工区','工务','白源-萍乡新场','10:40:00','13:10:00','点内','正常'),
(8,7,15,'萍乡线路车间','萍乡新场线路工区','工务','萍乡新场站内','11:05:00','14:05:00','点内','正常'),
(9,8,16,'萍乡线路车间','萍乡新场线路工区','工务','列2区','11:05:00','13:35:00','点内','正常'),
(10,6,17,'萍乡线路车间','萍乡新场线路工区','工务','萍乡新场-白源','10:40:00','13:10:00','点内','正常'),
(11,9,18,'萍乡线路车间','萍乡新场线路工区','工务','列602区','07:30:00','09:20:00','点内','正常'),
(12,9,19,'萍乡线路车间','萍乡新场线路工区','工务','列606区','07:30:00','09:20:00','点内','正常'),
(13,9,20,'萍乡线路车间','萍乡新场线路工区','工务','列608区','07:30:00','09:20:00','点内','正常'),
(14,9,21,'萍乡线路车间','萍乡新场线路工区','工务','列610区','07:30:00','09:20:00','点内','正常'),
(15,8,22,'萍乡线路车间','萍乡新场线路工区','工务','列1区','11:05:00','13:35:00','点内','正常'),
(16,9,23,'萍乡线路车间','萍乡新场线路工区','工务','列4区','07:30:00','09:20:00','点内','正常'),
(17,9,24,'萍乡线路车间','萍乡新场线路工区','工务','列3区','07:30:00','09:20:00','点内','正常'),
(18,10,27,'萍乡线路车间','萍乡维修二工区','工务','姚家洲-灯芯桥','07:40:00','10:10:00','点内','正常'),
(19,11,28,'萍乡线路车间','萍乡维修二工区','工务','姚家洲-灯芯桥','10:45:00','13:15:00','点内','正常'),
(20,12,29,'萍乡线路车间','萍乡维修二工区','工务','列702区','08:00:00','10:30:00','点内','正常'),
(21,12,30,'萍乡线路车间','萍乡维修二工区','工务','列704区','08:00:00','10:30:00','点内','正常'),
(22,13,31,'萍乡线路车间','萍乡维修二工区','工务','列2区','08:00:00','10:30:00','点内','正常'),
(23,14,32,'萍乡线路车间','萍乡维修二工区','工务','列1区','08:00:00','10:00:00','点内','正常'),
(24,15,33,'萍乡线路车间','萍乡维修二工区','工务','列5区','11:35:00','13:35:00','点内','正常'),
(25,16,34,'萍乡线路车间','萍乡维修二工区','工务','列3区','11:35:00','13:35:00','点内','正常'),
(26,16,35,'萍乡线路车间','萍乡维修二工区','工务','列3区','11:35:00','13:35:00','点内','正常'),
(27,17,37,'萍乡线路车间','灯芯桥线路工区','工务','灯芯桥站内','07:40:00','10:10:00','点内','正常'),
(28,18,38,'萍乡线路车间','灯芯桥线路工区','工务','灯芯桥站内','10:25:00','12:55:00','点内','正常'),
(29,10,39,'萍乡线路车间','灯芯桥线路工区','工务','灯芯桥-姚家洲','07:40:00','10:10:00','点内','正常'),
(30,19,41,'萍乡线路车间','萍乡老场线路工区','工务','列1区','06:30:00','08:30:00','点内','正常'),
(31,20,42,'萍乡线路车间','萍乡老场线路工区','工务','白源-萍乡老场','06:30:00','08:30:00','点内','正常'),
(32,8,43,'萍乡线路车间','萍乡老场线路工区','工务','列2区','11:05:00','13:35:00','点内','正常'),
(33,1,46,'萍乡线路车间','萍乡检查工区','工务','泉江-芦溪','08:15:00','10:45:00','点内','正常'),
(34,21,47,'萍乡线路车间','萍乡检查工区','工务','列401区','10:40:00','13:10:00','点内','正常'),
(35,21,48,'萍乡线路车间','萍乡检查工区','工务','列403区','10:40:00','13:10:00','点内','正常'),
(36,9,49,'萍乡线路车间','萍乡检查工区','工务','列602区','07:30:00','09:20:00','点内','正常'),
(37,9,50,'萍乡线路车间','萍乡检查工区','工务','列604区','07:30:00','09:20:00','点内','正常'),
(38,9,51,'萍乡线路车间','萍乡检查工区','工务','列606区','07:30:00','09:20:00','点内','正常'),
(39,9,52,'萍乡线路车间','萍乡检查工区','工务','列608区','07:30:00','09:20:00','点内','正常'),
(40,9,53,'萍乡线路车间','萍乡检查工区','工务','列610区','07:30:00','09:20:00','点内','正常'),
(41,21,54,'萍乡线路车间','萍乡检查工区','工务','列2区','10:40:00','13:10:00','点内','正常'),
(42,9,55,'萍乡线路车间','萍乡检查工区','工务','列4区','07:30:00','09:20:00','点内','正常');

-- 3) 配合关系（confirmed=0 表示未确认到场）
INSERT INTO coordination (task_id, unit_name, unit_type, confirmed) VALUES
(8,'南昌电务段,南昌房建公寓段','配合',0),
(16,'南昌电务段','配合',0),
(17,'南昌电务段','配合',0),
(32,'南昌电务段、南昌通信段','配合',0);
-- 4) 作业单元多值 / 道岔 / 里程（2026-12-03 回填）
--
-- 为什么需要：work_unit_code 只存一个单元，而一条作业可能同时占多个
-- （如「列4区」+「列610区」）。只按单值判冲突会漏掉 5 对，冲突从 10 对掉到 5 对。
-- 四列已由 schema.sql 加入 work_task，本文件把 42 行的值补上。
--
-- 值来源：tasks_55.csv（加工版 36 列）的
--         switches / mile_from / mile_to / unit_ids，按 CSV 的 db_id 对应 work_task.id
--         注意 unit_codes 存的是去站名前缀的形式（列4区），不是 CSV 原样的
--         「萍乡新场-列4区」：normalize_units 会去前缀，两者等价；跟库走是为了
--         和 2026-12-03 实测出 10 对冲突的那份数据逐字节一致。
--
-- 幂等：逐行 UPDATE，可重复执行。
-- 与 seed.sql 第 4 节内容相同（改一处请同步另一处）。

START TRANSACTION;

UPDATE work_task SET switches = NULL, mile_from = 1003228, mile_to = 1003400, unit_codes = '芦溪-泉江' WHERE id = 1;
UPDATE work_task SET switches = NULL, mile_from = 1003229, mile_to = 1003400, unit_codes = '芦溪-泉江' WHERE id = 2;
UPDATE work_task SET switches = '2|8|12', mile_from = 1002500, mile_to = 1003228, unit_codes = '芦溪-芦溪站内' WHERE id = 3;
UPDATE work_task SET switches = '4|6|10', mile_from = 1002500, mile_to = 1003229, unit_codes = '芦溪-芦溪站内' WHERE id = 4;
UPDATE work_task SET switches = '6|8|14|20|26|28|30|44', mile_from = 1018860, mile_to = 1019230, unit_codes = '列4区' WHERE id = 5;
UPDATE work_task SET switches = NULL, mile_from = 1015000, mile_to = 1017000, unit_codes = '泉江--白源下行线' WHERE id = 6;
UPDATE work_task SET switches = NULL, mile_from = 1019300, mile_to = 1021000, unit_codes = '白源-~萍乡新场下行线' WHERE id = 7;
UPDATE work_task SET switches = NULL, mile_from = NULL, mile_to = NULL, unit_codes = '萍乡新场-萍乡新场站内' WHERE id = 8;
UPDATE work_task SET switches = '4|6|8', mile_from = 1026400, mile_to = 1027611, unit_codes = '列2区' WHERE id = 9;
UPDATE work_task SET switches = NULL, mile_from = 1022000, mile_to = 1024453, unit_codes = '白源-~萍乡新场下行线' WHERE id = 10;
UPDATE work_task SET switches = NULL, mile_from = 1025059, mile_to = 1025950, unit_codes = '列602区' WHERE id = 11;
UPDATE work_task SET switches = NULL, mile_from = NULL, mile_to = NULL, unit_codes = '列606区' WHERE id = 12;
UPDATE work_task SET switches = NULL, mile_from = NULL, mile_to = NULL, unit_codes = '列608区' WHERE id = 13;
UPDATE work_task SET switches = NULL, mile_from = NULL, mile_to = NULL, unit_codes = '列610区' WHERE id = 14;
UPDATE work_task SET switches = '5|29|55', mile_from = 1024453, mile_to = 1025000, unit_codes = '列1区' WHERE id = 15;
UPDATE work_task SET switches = '2|14|16|18|22|28|34|36|40|42|44|46|48|50|52|60|62|66|68|70|72|74|76|78|80', mile_from = 1025951, mile_to = 1027601, unit_codes = '列4区' WHERE id = 16;
UPDATE work_task SET switches = '7|11|15|17|19|21|23|25|27|31|35|37|39|41|43|45|47|49|53|59|63', mile_from = 1024463, mile_to = 1025050, unit_codes = '列3区' WHERE id = 17;
UPDATE work_task SET switches = NULL, mile_from = 1034579, mile_to = 1038200, unit_codes = '灯芯桥-~姚家洲上行线' WHERE id = 18;
UPDATE work_task SET switches = NULL, mile_from = 1034578, mile_to = 1038200, unit_codes = '灯芯桥-~姚家洲下行线' WHERE id = 19;
UPDATE work_task SET switches = NULL, mile_from = 1032953, mile_to = 1033828, unit_codes = '列702区' WHERE id = 20;
UPDATE work_task SET switches = NULL, mile_from = NULL, mile_to = NULL, unit_codes = '列704区' WHERE id = 21;
UPDATE work_task SET switches = '1|15|17', mile_from = 1032426, mile_to = 1032950, unit_codes = '列2区' WHERE id = 22;
UPDATE work_task SET switches = '2|4|12|14|36|38', mile_from = 1033830, mile_to = 1034579, unit_codes = '列1区' WHERE id = 23;
UPDATE work_task SET switches = '8|18|26|28|32|40|42|46|48|54', mile_from = NULL, mile_to = NULL, unit_codes = '列5区' WHERE id = 24;
UPDATE work_task SET switches = '6|10|16|24|30|34|44', mile_from = 1033850, mile_to = 1034578, unit_codes = '列3区' WHERE id = 25;
UPDATE work_task SET switches = '6|10|16|24|30|34|44', mile_from = 1033850, mile_to = 1034578, unit_codes = '列3区' WHERE id = 26;
UPDATE work_task SET switches = '2|3|11|12|15|16|17|18', mile_from = 1041526, mile_to = 1043400, unit_codes = '灯芯桥-站上行侧' WHERE id = 27;
UPDATE work_task SET switches = '1|4|6|8|10|13|14|19', mile_from = 1041525, mile_to = 1043445, unit_codes = '灯芯桥-站下行侧' WHERE id = 28;
UPDATE work_task SET switches = NULL, mile_from = 1041000, mile_to = 1041526, unit_codes = '灯芯桥-~姚家洲上行线' WHERE id = 29;
UPDATE work_task SET switches = '1|5', mile_from = NULL, mile_to = NULL, unit_codes = '列1区' WHERE id = 30;
UPDATE work_task SET switches = NULL, mile_from = NULL, mile_to = NULL, unit_codes = '白源-萍乡老场' WHERE id = 31;
UPDATE work_task SET switches = '6|8|12', mile_from = NULL, mile_to = NULL, unit_codes = '列2区' WHERE id = 32;
UPDATE work_task SET switches = NULL, mile_from = 1007000, mile_to = 1011821, unit_codes = '泉江-芦溪' WHERE id = 33;
UPDATE work_task SET switches = '16', mile_from = NULL, mile_to = NULL, unit_codes = '列2区;列401区' WHERE id = 34;
UPDATE work_task SET switches = '18', mile_from = NULL, mile_to = NULL, unit_codes = '列2区;列403区' WHERE id = 35;
UPDATE work_task SET switches = '52|76', mile_from = 1025600, mile_to = 1026100, unit_codes = '列4区;列602区' WHERE id = 36;
UPDATE work_task SET switches = '76', mile_from = NULL, mile_to = NULL, unit_codes = '列4区;列604区' WHERE id = 37;
UPDATE work_task SET switches = '68', mile_from = NULL, mile_to = NULL, unit_codes = '列4区;列606区' WHERE id = 38;
UPDATE work_task SET switches = '72', mile_from = NULL, mile_to = NULL, unit_codes = '列4区;列608区' WHERE id = 39;
UPDATE work_task SET switches = '62', mile_from = NULL, mile_to = NULL, unit_codes = '列4区;列610区' WHERE id = 40;
UPDATE work_task SET switches = '4|6|10|14|16|18|20|26', mile_from = 1013292, mile_to = 1013980, unit_codes = '列2区' WHERE id = 41;
UPDATE work_task SET switches = '2|16|22|34|36|40|42|44|46|48|52|66|68|70|72|76', mile_from = 1025950, mile_to = 1027601, unit_codes = '列4区' WHERE id = 42;

COMMIT;

-- 自检（应输出 n=42, multi=7）：
-- SELECT COUNT(*) AS n, SUM(unit_codes LIKE '%;%') AS multi FROM work_task;
