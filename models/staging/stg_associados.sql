select
    associado_id,
    trim(nome)       as nome,
    cidade,
    uf,
    segmento,
    faixa_renda,
    data_associacao
from {{ source('bronze', 'associados') }}