with origem as (
    select * from {{ source('bronze', 'transacoes') }}
),

deduplicado as (
    select
        *,
        row_number() over (partition by transacao_id order by data_hora) as rn
    from origem
)

select
    transacao_id,
    conta_id,
    data_hora,
    cast(data_hora as date)                    as data_transacao,
    valor,
    tipo                                       as tipo_transacao,
    coalesce(initcap(canal), 'Não informado')  as canal
from deduplicado
where rn = 1
  and valor > 0