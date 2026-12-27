select *
from train;

use superstore_data;

create table train_staging
like train; 

select *
from train_staging 
; 

insert train_staging
select *
from train ; 

select * ,
ROW_NUMBER() over(
partition by 'Row ID' , 'Order ID', 'Order Date', 'Ship Date', 'Ship Mode', 'Customer ID', 'Customer Name', Segment, Country, City, State,  'Postal Code', Region, 'Product ID', Category, 'Sub-Category', 'Product Name', Sales) as row_num
from train_staging;


select *
from train_staging 
; 
with duplicate_cte as 
(
select * ,
ROW_NUMBER() over(
partition by 'Row ID' , 'Order ID', 'Order Date', 'Ship Date', 'Ship Mode', 'Customer ID', 'Customer Name', Segment, Country, City, State,  'Postal Code', Region, 'Product ID', Category, 'Sub-Category', 'Product Name', Sales) as row_num
from train_staging
)
select *
from duplicate_cte 
where row_num > 1 ;

select distinct *
from train_staging ;

-- standardizing data

select `Order Date`, `Ship Date` ,
STR_TO_DATE( `Order Date` , '%m/%d/%Y' ) as order_date,
STR_TO_DATE( `Ship Date` , '%m/%d/%Y' ) as ship_date
from train_staging ; 



update train_staging
set `Order Date`  = str_to_date ( `Order Date` , '%d/%m/%Y' ) ,
	`Ship Date`  = str_to_date ( `Ship Date` , '%d/%m/%Y' ) ;

alter table train_staging
modify column `Order Date`  DATE ,
modify column `Ship Date` DATE ; 

