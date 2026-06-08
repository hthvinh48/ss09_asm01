-- kiểm tra truy vấn trước khi tạo index
explain analyze
select * from orders
where customer_id = 683;

-- parallel seq scan on orders
-- execution time: 53.095 ms


-- tạo b-tree index trên customer_id
create index idx_customer_id
on orders using btree (customer_id);


-- kiểm tra truy vấn sau khi tạo index
explain analyze
select * from orders
where customer_id = 683;

-- bitmap index scan on idx_customer_id
-- execution time: 0.268 ms


-- so sánh hiệu năng

/*
trước khi tạo index:
execution time = 53.095 ms

sau khi tạo index:
execution time = 0.268 ms

kết luận:
sau khi tạo b-tree index trên cột customer_id,
hệ quản trị sử dụng index scan thay vì seq scan,
giúp giảm đáng kể thời gian thực hiện truy vấn.
*/
