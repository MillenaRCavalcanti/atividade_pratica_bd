select
    cast(NU_ANO_CENSO as integer) as ano_censo,

    cast(CO_ENTIDADE as integer) as id_escola,

    cast(QT_GEST_BAS as integer) as total_gestores,

    cast(QT_GEST_BAS_FEM as integer) as total_gestoras,

    cast(QT_GEST_BAS_MASC as integer) as total_gestores_homens

from {{ source('raw_data', 'Tabela_Gestor_Escolar_2025') }}

where CO_ENTIDADE is not null