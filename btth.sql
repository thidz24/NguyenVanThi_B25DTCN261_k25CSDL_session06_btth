create database order_management;
use order_management;
create table orders(
	order_id int auto_increment primary key,
    order_name varchar(200) not null,
    total_amount decimal (18,2) default 0,
    status enum('CANCELLED', 'COMPLETED'),
    user_id int,
    note varchar(500) not null
);
select order_id, order_name, total_amount, status, user_id, note,
case 
	when total_amount > 4000000 then 'Nguy hiểm'
    else 'Bình thường'
    end as Alert_Level
from orders
where (total_amount between 2000000 and 5000000 and status <> 'CANCELLED') and (note like '%gấp%' or used_id is null)
order by total_amount DESC
limit 20 offset 60;