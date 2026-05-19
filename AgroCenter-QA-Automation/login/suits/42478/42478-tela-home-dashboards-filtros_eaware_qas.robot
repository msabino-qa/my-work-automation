*** Settings ***
Library          SeleniumLibrary
Library          Collections
Documentation    Suites de Testes de Automação - Portal AgroCenter
Metadata         Empresa        E-Aware Technologies
Metadata         Executado por  Marcos Sabino
Metadata         Ambiente       QAs Eaware
Resource         ../../resources/base_variables.resource


*** Test Cases ***
Cenario 1: Acessar a tela Home
    [Documentation]    SmartConnect disponível e respondendo normalmente (< 2s)
    [Tags]             Positivo
    Login Agrocenter Eaware QAS      
    Acessar módulo climático Eaware
    Validar Performance de Carregamento do SC
    Validar acesso ao módulo climático
    Acessar URL avicultura Eaware QAs
    Gerar evidência
    Retornar tela
    Gerar evidência
    Ultimo passo

Cenario 2: Aplicação de filtros
    [Documentation]    Dados disponíveis e SmartConnect respondendo
    [Tags]             Filtros
    Login Agrocenter Eaware QAS     
    Acessar módulo climático Eaware
    Acessar Filtros
    Filtro Tipo de localidades         ${LOCATION_TYPE}          3
    Filtro Seleção detalhada           ${DETAILED_SELECTION}     2
    Filtro Status da Estação           ${STATION_STATUS}         1
    Clicar em Filtrar
    Aguardar dados carregarem
    Validar que os dados foram filtrados
    Gerar evidência
    Acessar Filtros
    Filtro Status da Estação           ${STATION_STATUS}        2
    Clicar em Filtrar
    Aguardar dados carregarem
    Validar que os dados foram filtrados
    Gerar evidência
    Acessar Filtros
    Filtro Status da Estação           ${STATION_STATUS}        3
    Clicar em Filtrar
    Aguardar dados carregarem
    Validar que os dados foram filtrados
    Gerar evidência
    Acessar Filtros
    Filtro Status da Estação           ${STATION_STATUS}        4
    Clicar em Filtrar
    Aguardar dados carregarem
    Validar que os dados foram filtrados
    Gerar evidência
    Ultimo passo

Cenário 3: Limpar filtros
    [Documentation]    Limpeza após aplicação de filtros
    [Tags]             Clean
    Login Agrocenter Eaware QAS    
    Acessar módulo climático Eaware
    Acessar Filtros
    Filtro Tipo de localidades        ${LOCATION_TYPE}          3
    Filtro Seleção detalhada          ${DETAILED_SELECTION}     2
    Filtro Status da Estação          ${STATION_STATUS}         1
    Clicar em Filtrar
    Aguardar dados carregarem
    Clicar em Limpar Filtros na tela de home climática
    Validar que os filtros foram limpos
    Ultimo passo
 
 Cenário 4: Salvar filtros favoritos
    [Documentation]    Salvar filtros favoritos
    [Tags]             Favoritos
    Login Agrocenter Eaware QAS     
    Acessar módulo climático Eaware
    Acessar Filtros
    Filtro Tipo de localidades        ${LOCATION_TYPE}          3
    Filtro Seleção detalhada          ${DETAILED_SELECTION}     4
    Filtro Status da Estação          ${STATION_STATUS}         1
    Clicar em Filtrar
    Salvar em favoritar filtro novo
    Aguardar dados carregarem
    Acessar filtros favoritos
    Apagar filtro favorito
    Clicar em cancelar na tela de filtros favoritos
    Acessar Filtros
    Clicar em Limpar Filtros na tela de filtros
    Refresh da página
    Clicar em Limpar Filtros na tela de home climática
    Ultimo passo

Cenário 5: : Consistência dos status (Ativo, Inativo, etc.)
    [Documentation]    Verificar consistência dos status apresentados no filtro de estações
    [Tags]             Consistência
    Login Agrocenter Eaware QAS     
    Acessar módulo climático Eaware
    Validar Consistencia Dos Status    Ativo
    Validar Consistencia Dos Status    Pendente
    Validar Consistencia Dos Status    Manutenção
    Validar Consistencia Dos Status    Suporte
    Validar Consistencia Dos Status    Inativo
    Validar Consistencia Dos Status    Desabilitado
    Ultimo passo

# Cenário 6: Busca está funcional
#     [Documentation]    Verificar funcionalidade do campo de busca na tela Home do módulo de Climática
#     [Tags]             Pesquisa
#     Login Agrocenter Eaware QAS
#     Acessar módulo climático Eaware
#     Clicar nos campo busca
#     Preencher campo busca               ESTAÇÃO PALOTINA
#     Preencher campo busca               ESTAÇÃO SEDE
#     Preencher campo busca               BERTICELLI
#     Preencher campo busca               ESTACAO IC - 2G
#     Preencher campo busca               GRANJA MIOTTO
#     Preencher campo busca               ESTACAO IC - LTE
#     Ultimo passo

Cenário 7: Grandezas funcionais no mapa
    [Documentation]    Verificar que as grandezas funcionais estão sendo apresentadas no mapa
    [Tags]             Mapa
    Login Agrocenter Eaware QAS      
    Acessar módulo climático Eaware
    Gerar evidência mapa
    Clicar nas grandezas do mapa    Temperatura
    Clicar nas grandezas do mapa    Status
    Clicar nas grandezas do mapa    Umidade
    Clicar nas grandezas do mapa    Luminosidade
    Clicar nas grandezas do mapa    Vel. Vento
    Ultimo passo

Cenário 8: Mapa de calor
    [Documentation]    Verificar que o mapa de calor está sendo apresentado corretamente
    [Tags]             Heatmap
    Login Agrocenter Eaware QAS
    Acessar módulo climático Eaware
    Clicar no switch de mapa de calor
    Gerar evidência mapa
    Clicar nas grandezas do mapa    Temperatura
    Clicar nas grandezas do mapa    Status
    Clicar nas grandezas do mapa    Umidade
    Clicar nas grandezas do mapa    Luminosidade
    Clicar nas grandezas do mapa    Vel. Vento
    Ultimo passo

Cenário 9: Ícone mapa funcional e ativação tela cheia
    [Documentation]    Verificar funcionalidade do ícone de mapa e ativação da tela cheia
    [Tags]             Mapa
    Login Agrocenter Eaware QAS     
    Acessar módulo climático Eaware
    Gerar evidência mapa
    Clicar no ícone de exibição/ocultação do mapa
    Ultimo passo

Cenário 10: Paginação
    [Documentation]    Verificar funcionalidade da paginação na tela Home do módulo de Climática
    [Tags]             Paginação
    Login Agrocenter Eaware QAS      
    Acessar módulo climático Eaware
    Clicar na paginação
    Ultimo passo
