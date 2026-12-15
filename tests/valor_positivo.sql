-- Falha se existir alguma transação com valor zero ou negativo
select *
from {{ ref('fct_transacoes') }}
where valor <= 0