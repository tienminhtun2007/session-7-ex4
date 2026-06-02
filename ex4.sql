create table customer (
                          customer_id serial primary key,
                          full_name varchar(100),
                          region varchar(50)
);

create table orders (
                        order_id serial primary key,
                        customer_id int references customer(customer_id),
                        total_amount decimal(10,2),
                        order_date date,
                        status varchar(20)
);

create table product (
                         product_id serial primary key,
                         name varchar(100),
                         price decimal(10,2),
                         category varchar(50)
);

create table order_detail (
                              order_id int references orders(order_id),
                              product_id int references product(product_id),
                              quantity int
);


create view v_revenue_by_region as
select
    c.region,
    sum(o.total_amount) as total_revenue
from customer c
         join orders o
              on c.customer_id = o.customer_id
group by c.region;

select * from v_revenue_by_region
order by total_revenue desc limit 3;

create view v_revenue_above_avg as
    select * from v_revenue_by_region
    where total_revenue > (select avg(total_revenue) from v_revenue_by_region);

select * from v_revenue_above_avg;