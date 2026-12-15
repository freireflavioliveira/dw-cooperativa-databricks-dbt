select
    associado_id,
    nome,
    cidade,
    uf,
    segmento,
    faixa_renda,
    data_associacao
from {{ ref('stg_associados') }}