select
    chamado_id,
    associado_id,
    data_abertura,
    status,
    prioridade,
    categoria,
    horas_resolucao
from {{ ref('stg_chamados') }}