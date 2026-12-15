select
    conta_id,
    associado_id,
    tipo_conta,
    data_abertura,
    status          as status_conta
from {{ source('bronze', 'contas') }}