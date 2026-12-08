select *
from {{source("lab3", "order_items")}}
qualify row_number() over (partition by order_item_id order by updated_at desc) = 1