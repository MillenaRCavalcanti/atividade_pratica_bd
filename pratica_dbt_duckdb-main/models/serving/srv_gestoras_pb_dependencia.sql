select
    dependencia_administrativa,

    sum(total_gestores) as total_gestores,

    sum(total_gestoras) as total_gestoras,

    sum(total_gestores_homens) as total_homens,

    round(
        sum(total_gestoras) * 100.0
        / nullif(sum(total_gestores), 0),
        2
    ) as percentual_feminino

from {{ ref('int_escolas_gestoras_pb') }}

where dependencia_administrativa in ('Municipal', 'Estadual')

group by dependencia_administrativa