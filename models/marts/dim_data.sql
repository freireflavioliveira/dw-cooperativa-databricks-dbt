select
    d                                                   as data,
    year(d)                                             as ano,
    month(d)                                            as mes,
    date_format(d, 'yyyy-MM')                           as ano_mes,
    dayofweek(d)                                        as dia_semana,
    case when dayofweek(d) in (1, 7) then true else false end
                                                        as fim_de_semana
from (
    select explode(sequence(to_date('2024-01-01'), to_date('2025-12-31'), interval 1 day)) as d
)