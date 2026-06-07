-- Trước khi tạo index
explain analyze 
select * from orders where customer_id = 683;
/*
 * Parallel Seq Scan on orders (cost=0.00..11578.33 rows=42 width=18) (actual time=0.312..17.835 rows=32.67 loops=3)
 * Execution Time: 53.095 ms
*/

-- Sau khi tạo index 
create index idx_customer_id on orders using btree (customer_id);
explain analyze 
select * from orders where customer_id = 683;
/*
 * Bitmap Index Scan on idx_customer_id  (cost=0.00..5.17 rows=100 width=0) (actual time=0.062..0.062 rows=98.00 loops=1)
 * Execution Time: 0.268 ms
 * */