# query 1:
SELECT client_id 
from client 
where district_id =1
limit 5;

query 2:
SELECT client_id 
from client 
where district_id =72
order by client_id desc
limit 1;

query 3:
select amount
from loan
order by amount asc
limit 3;

query 4:
select distinct status
from loan
order by status asc;

query 5:
select loan_id
from loan
order by payments desc
limit 1;

query 6:
select loan_id
from loan
order by payments asc
limit 5;

query 7:
select account_id
from loan
where duration=60
order by amount asc
limit 5;

query 8:
select distinct k_symbol
from "order"
where k_symbol is not null and k_symbol != ''
order by k_symbol asc;

query 9:
select order_id
from "order"
where account_id= 34;

query 10:
select distinct account_id
from "order"
where order_id between 29540 and 29560; 

query 11:
select amount
from "order"
where account_to= 30067122; 

query 12:
select trans_id, date, type, amount
from trans
where account_id= 793
order by date desc
limit 10;

query 13:
select district_id, count(*) as client_count
from client
where district_id < 10
group by district_id
order by district_id asc;

query 14:
select type, count(*) as card_count
from card
group by type
order by card_count desc;

query 15:
select account_id, sum(amount) as total_amount
from loan
group by account_id
order by total_amount desc
limit 10;

query 16:
SELECT date, COUNT(*) AS loan_count
FROM loan
WHERE date < 930907
GROUP BY date
ORDER BY date DESC

query 17:
SELECT date, duration, COUNT(*) AS loan_count
FROM loan
WHERE date BETWEEN 971201 AND 971231
GROUP BY date, duration
ORDER BY date ASC, duration ASC;

query 18:
SELECT account_id, type, SUM(amount) AS total_amount
FROM trans
WHERE account_id = 396
GROUP BY account_id, type
ORDER BY type ASC;



