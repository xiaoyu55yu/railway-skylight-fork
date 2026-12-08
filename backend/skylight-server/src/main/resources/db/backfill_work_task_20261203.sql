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
