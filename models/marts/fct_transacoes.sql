select
    t.transacao_id,
    t.data_transacao,
    c.associado_id,
    t.conta_id,
    dc.canal_id,
    t.tipo_transacao,
    t.valor
from {{ ref('stg_transacoes') }} t
join {{ ref('stg_contas') }}  c  on t.conta_id = c.conta_id
join {{ ref('dim_canal') }}   dc on t.canal    = dc.canal