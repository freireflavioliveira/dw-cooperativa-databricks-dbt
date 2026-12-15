select
    chamado_id,
    associado_id,
    abertura,
    fechamento,
    cast(abertura as date)  as data_abertura,
    status,
    prioridade,
    categoria,
    round((unix_timestamp(fechamento) - unix_timestamp(abertura)) / 3600, 1)
                            as horas_resolucao
from {{ source('bronze', 'chamados') }}