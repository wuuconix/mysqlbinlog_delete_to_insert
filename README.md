将mysqlbinlog文件中的delete掉的数据转化为insert语句，从而恢复数据。


使用方法:

```
./mysql_recovery_tool.sh deleted-example.txt
```

输入文件格式

```sql
### DELETE FROM `database`.`coupon_record`
### WHERE
###   @1=33113 /* INT meta=0 nullable=0 is_null=0 */
###   @2=22137 /* INT meta=0 nullable=1 is_null=0 */
###   @3=6412 /* INT meta=0 nullable=1 is_null=0 */
###   @4=521049 /* INT meta=0 nullable=1 is_null=0 */
###   @5=3085 /* INT meta=0 nullable=1 is_null=0 */
###   @6='【新店特惠】棋牌包厢全天畅打3小时( ¥19.9)' /* VARSTRING(765) meta=765 nullable=1 is_null=0 */
###   @7=19.9                 /* FLOAT meta=4 nullable=1 is_null=0 */
###   @8=16.90 /* DECIMAL(10,2) meta=2562 nullable=1 is_null=0 */
###   @9=0.00 /* DECIMAL(10,2) meta=2562 nullable=1 is_null=0 */
###   @10=0                    /* FLOAT meta=4 nullable=1 is_null=0 */
###   @11=0                    /* FLOAT meta=4 nullable=1 is_null=0 */
###   @12=1751863254 /* INT meta=0 nullable=1 is_null=0 */
###   @13=1759639254 /* INT meta=0 nullable=1 is_null=0 */
###   @14=1751863279 /* INT meta=0 nullable=1 is_null=0 */
###   @15=1751863254 /* INT meta=0 nullable=1 is_null=0 */
###   @16=1 /* TINYINT meta=0 nullable=1 is_null=0 */
###   @17=3 /* TINYINT meta=0 nullable=1 is_null=0 */
###   @18=1 /* INT meta=0 nullable=1 is_null=0 */
###   @19=0 /* INT meta=0 nullable=1 is_null=0 */
###   @20=3 /* INT meta=0 nullable=1 is_null=0 */
###   @21=0 /* INT meta=0 nullable=1 is_null=0 */
###   @22='CV3b35oYVvtCQrer' /* VARSTRING(765) meta=765 nullable=1 is_null=0 */
###   @23='' /* VARSTRING(765) meta=765 nullable=1 is_null=0 */
###   @24=NULL /* VARSTRING(765) meta=765 nullable=1 is_null=1 */
###   @25=NULL /* INT meta=0 nullable=1 is_null=1 */
###   @26=NULL /* INT meta=0 nullable=1 is_null=1 */
###   @27='3890074288' /* VARSTRING(765) meta=765 nullable=1 is_null=0 */
###   @28=1 /* TINYINT meta=0 nullable=1 is_null=0 */
###   @29=0 /* INT meta=0 nullable=1 is_null=0 */
###   @30=0 /* TINYINT meta=0 nullable=1 is_null=0 */
###   @31=0 /* INT meta=0 nullable=1 is_null=0 */
### DELETE FROM `database`.`coupon_record`
### WHERE
###   @1=33205 /* INT meta=0 nullable=0 is_null=0 */
###   @2=22137 /* INT meta=0 nullable=1 is_null=0 */
###   @3=6412 /* INT meta=0 nullable=1 is_null=0 */
###   @4=521092 /* INT meta=0 nullable=1 is_null=0 */
###   @5=3085 /* INT meta=0 nullable=1 is_null=0 */
###   @6='【新店特惠】棋牌包厢全天畅打3小时( ¥19.9)' /* VARSTRING(765) meta=765 nullable=1 is_null=0 */
###   @7=19.9                 /* FLOAT meta=4 nullable=1 is_null=0 */
###   @8=16.90 /* DECIMAL(10,2) meta=2562 nullable=1 is_null=0 */
###   @9=0.00 /* DECIMAL(10,2) meta=2562 nullable=1 is_null=0 */
###   @10=0                    /* FLOAT meta=4 nullable=1 is_null=0 */
###   @11=0                    /* FLOAT meta=4 nullable=1 is_null=0 */
###   @12=1751881397 /* INT meta=0 nullable=1 is_null=0 */
###   @13=1759657397 /* INT meta=0 nullable=1 is_null=0 */
###   @14=1751881484 /* INT meta=0 nullable=1 is_null=0 */
###   @15=1751881397 /* INT meta=0 nullable=1 is_null=0 */
###   @16=1 /* TINYINT meta=0 nullable=1 is_null=0 */
###   @17=3 /* TINYINT meta=0 nullable=1 is_null=0 */
###   @18=1 /* INT meta=0 nullable=1 is_null=0 */
###   @19=0 /* INT meta=0 nullable=1 is_null=0 */
###   @20=3 /* INT meta=0 nullable=1 is_null=0 */
###   @21=0 /* INT meta=0 nullable=1 is_null=0 */
###   @22='m8rR8X1N8w188xRR' /* VARSTRING(765) meta=765 nullable=1 is_null=0 */
###   @23='' /* VARSTRING(765) meta=765 nullable=1 is_null=0 */
###   @24=NULL /* VARSTRING(765) meta=765 nullable=1 is_null=1 */
###   @25=NULL /* INT meta=0 nullable=1 is_null=1 */
###   @26=NULL /* INT meta=0 nullable=1 is_null=1 */
###   @27='4608779912' /* VARSTRING(765) meta=765 nullable=1 is_null=0 */
###   @28=1 /* TINYINT meta=0 nullable=1 is_null=0 */
###   @29=0 /* INT meta=0 nullable=1 is_null=0 */
###   @30=0 /* TINYINT meta=0 nullable=1 is_null=0 */
###   @31=0 /* INT meta=0 nullable=1 is_null=0 */
```

输出文件格式

```sql
-- ================================================
-- MySQL DELETE语句恢复为INSERT语句
-- ================================================
-- 原始文件: deleted-example.txt
-- 生成时间: 2025-08-17 12:31:34
-- 工具版本: MySQL Binlog Recovery Tool v1.0
-- ================================================

-- 开始数据恢复

INSERT INTO `database`.`coupon_record` VALUES (33113, 22137, 6412, 521049, 3085, '【新店特惠】棋牌包厢全天畅打3小时( ¥19.9)', 19.9, 16.90, 0.00, 0, 0, 1751863254, 1759639254, 1751863279, 1751863254, 1, 3, 1, 0, 3, 0, 'CV3b35oYVvtCQrer', '', NULL, NULL, NULL, '3890074288', 1, 0, 0, 0);

INSERT INTO `database`.`coupon_record` VALUES (33205, 22137, 6412, 521092, 3085, '【新店特惠】棋牌包厢全天畅打3小时( ¥19.9)', 19.9, 16.90, 0.00, 0, 0, 1751881397, 1759657397, 1751881484, 1751881397, 1, 3, 1, 0, 3, 0, 'm8rR8X1N8w188xRR', '', NULL, NULL, NULL, '4608779912', 1, 0, 0, 0);

-- ================================================
-- 数据恢复完成
-- ================================================
```

运行截图

![截图](snapshoot.png)