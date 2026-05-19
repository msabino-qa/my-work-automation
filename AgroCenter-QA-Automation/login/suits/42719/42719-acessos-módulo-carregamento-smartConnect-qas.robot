*** Settings ***
Library          SeleniumLibrary
Documentation    Suites de Testes de Automação - Portal AgroCenter 
Metadata         Empresa        E-Aware Technologies
Metadata         Executado por  Marcos Sabino
Metadata         Ambiente       QAs Eaware
Resource         ../../resources/base_variables.resource

*** Test Cases ***
Cenario 1: Acesso via platform com sucesso
    [Documentation]    Usuário autenticado e SC disponível e respondendo normalmente
    [Tags]             Positivo
    Login Agrocenter Eaware QAS
    Acessar módulo climático Eaware
    Validar acesso ao módulo climático
    Gerar evidência
    Ultimo passo

Cenario 2: Retorno de outro módulo
    [Documentation]    Usuário autenticado. Já navegou para outro módulo (ex: agrícola) e retorna.
    [Tags]             Retorno
    Login Agrocenter Eaware QAS
    Acessar módulo climático Eaware   
    Acessar URL avicultura Eaware QAS
    Gerar evidência
    Retornar tela
    Validar acesso ao módulo climático
    Gerar evidência
    Ultimo passo

Cenario 3: SC indisponível no acesso inicial
    [Documentation]     Usuário autenticado. SC fora do ar ou com timeout.
    [Tags]              Negativo
    Login Agrocenter Eaware QAS
    Acessar módulo climático Eaware
    Validar que o layout está ok após queda do SC
    Verificar e Recuperar Erro de Carregamento
    Gerar evidência
    Ultimo passo
    
    
    

    


