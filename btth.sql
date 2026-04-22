create database star_rating;
use star_rating;
create table users(
	user_id int auto_increment primary key,
    user_name varchar(100) not null
);
create table hotels(
	hotel_id int auto_increment primary key,
    hotel_evaluate tinyint 
);
create table bookings(
	booking_id int auto_increment primary key,
    status enum('Completed', 'Cancelled'),
    total_price decimal(20,2) check(total_price >= 0),
    user_id int,
    hotel_id int,
    foreign key (user_id) references users(user_id),
    foreign key (hotel_id) references hotels(hotel_id)
);
select users.user_name, hotels.hotel_evaluate, sum(bookings.total_price)
from users 
join bookings on bookings.user_id = users.users_id
join hotels on hotels.hotel_id = bookings.hotel_id
group by hotels.hotel_evaluate, users.users_name
having total_price > 50000000
order by hotels.hotel_eveluate desc, bookings.total_price desc;
