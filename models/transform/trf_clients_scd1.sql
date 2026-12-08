select *
from {{ source("lab3", "clients") }}
qualify row_number() over (partition by client_id order by updated_at desc) = 1