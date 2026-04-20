select 
	order_id,
	user_id,
	total,
	`status`,
	note,
	
    case 
		when total > 4000000 then 'Nguy hiểm'
		else 'Bình thường'
    end as Alert_Level
from 
	Orders
where 
	-- Lọc
	total between 2000000 and 5000000 
	and `status` != 'CANCELLED'
    and (note like '%gấp%' or user_id is null)
    
order by 
	total desc
    
-- Phân trang: Trang 3 mỗi trang 20 dòng
limit 20 offset 40;
