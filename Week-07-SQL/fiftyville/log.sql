-- Keep a log of any SQL queries you execute as you solve the mystery.
-- 找到了 现场报告，发现准确时间，和三个目击者
SELECT * FROM crime_scene_reports 
    WHERE street ='Humphrey Street'
            AND year =2025 AND month=7 AND day=28;
--寻找interview的内容,关键信息，2今早10.15前
-- 在Leggett Street的atm取钱
-- 3.打电话说
-- 明天最早7.29的航班走
SELECT transcript FROM interviews
    WHERE year=2025 and month=7 
        and day=28;
-- 将atm_transactions account信息表通过person_id
-- 飞机乘客信息 
-- 连接找到公民id
-- 这里发现这个时间点有许多人取钱
SELECT account_number FROM atm_transactions
    WHERE year=2025 and month =7 and day=28
        and transaction_type='withdraw';
SELECT * FROM atm_transactions LIMIT 20;--查看具体操作方式，withdraw
--继续用飞机筛选
--先找最早的航班，找到fifthvill的机场（号）
SELECT id FROM flights WHERE origin_airport_id =(
    SELECT id FROM airports WHERE city ='Fiftyville'
) and year=2025 and month =7 and day=29 
       ORDER BY hour,minute LIMIT 1;
--找到了 航班id时36
--先找到逃亡城市：纽约，这里没有考虑航班时间排序的问题导致36 -》18

SELECT city FROM airports WHERE id=(
    SELECT destination_airport_id FROM flights 
                WHERE flights.id =36
);

-- 通过36查找乘客护照id ——》people。找到person_id
-- 这个时候连接表
-- 这里飞机使用护照而银行是用person_id

SELECT name FROM people AS pe 
        JOIN passengers AS pa 
            ON pe.passport_number=pa.passport_number                         
                            JOIN bank_accounts AS b 
                            ON b.person_id =pe.id
                            WHERE b.account_number IN (
                                SELECT account_number FROM atm_transactions
                                    WHERE year=2025 and month =7 and day=28
                                    and transaction_type='withdraw'      
                                                    )
                                                    and pa.flight_id=36;

-- 这里这么还有人,这些是，在那天取钱并且坐到id：36飞机的人
--|Christian │
--│ Diana    │
--│ Douglas  │
--│ Charles  │
--│ Ethan    │
--╰────────

SELECT caller FROM phone_calls LIMIT 5;
--发现是(704) 555-5790 的电话号码
SELECT duration FROM phone_calls LIMIT 20;
-- 发现时长单位是min
-- 车牌！
-- 找到你了Bruce
SELECT license_plate FROM bakery_security_logs AS ba LIMIT 5;
SELECT name FROM people AS pe 
        JOIN passengers AS pa 
            ON pe.passport_number=pa.passport_number                         
                JOIN bank_accounts AS b 
                ON b.person_id =pe.id
                    JOIN phone_calls AS ph ON 
                        ph.caller=pe.phone_number
                            JOIN bakery_security_logs AS ba ON ba.license_plate=pe.license_plate
                WHERE b.account_number IN (
                    SELECT account_number FROM atm_transactions
                        WHERE year=2025 and month =7 and day=28
                        and transaction_type='withdraw'      
                                        ) --account
                                        and pa.flight_id=36
                                        and ph.year=2025
                                        and ph.month=7
                                        and ph.day=28
                                        and ph.duration < 60--call
                                        and ba.year=2025
                                        and ba.month=7
                                        and ba.day=28
                                        and ba.hour=10
                                        and ba.minute>=15 
                                        and ba.minute<=25; 

-- Bruce 没有重名   叉叉cha    
--修改后这一步还是有很多人，应该使用漏掉的车牌号                                
SELECT id FROM people WHERE name ='Bruce'; 
SElECT name FROM people AS pe
        JOIN phone_calls AS ph ON ph.receiver=pe.phone_number
            WHERE ph.caller=(
                SELECT phone_number FROM people WHERE name ='Bruce'
            )
            AND ph.year=2025
            AND ph.month=7
            AND ph.day=28
            AND ph.duration<60;
        