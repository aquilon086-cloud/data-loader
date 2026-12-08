select *
from {{source("lab3", "orders")}}
qualify row_number() over (partition by order_id order by updated_at desc) = 1