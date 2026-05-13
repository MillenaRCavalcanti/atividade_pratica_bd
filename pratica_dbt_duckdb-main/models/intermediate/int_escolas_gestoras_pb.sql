select
    e.ano_censo,
    e.uf,
    e.nome_municipio,
    e.id_escola,
    e.nome_escola,
    e.localizacao_escola,
    e.dependencia_administrativa,

    g.total_gestores,
    g.total_gestoras,
    g.total_gestores_homens

from {{ ref('stg_ied_escolas') }} e

left join {{ ref('stg_gestores') }} g
    on e.id_escola = g.id_escola

where e.uf = 'PB'