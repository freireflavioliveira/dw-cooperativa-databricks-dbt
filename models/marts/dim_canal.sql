select
    row_number() over (order by canal)  as canal_id,
    canal
from (
    select distinct canal from {{ ref('stg_transacoes') }}
)