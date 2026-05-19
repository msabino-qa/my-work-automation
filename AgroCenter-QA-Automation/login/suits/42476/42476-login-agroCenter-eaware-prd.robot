*** Settings ***
Library          SeleniumLibrary
Documentation    Suites de Testes de Automação - Portal AgroCenter  
Metadata         Empresa        E-Aware Technologies
Metadata         Executado por  Marcos Sabino
Metadata         Ambiente       PRD Eaware
Resource         ../../resources/base_variables.resource

*** Test Cases ***
Cenário 1: Login com Sucesso no ambiente PRD AgroCenter Eaware
    [Documentation]                  Verifica se o usuário consegue acessar a home com credenciais válidas.
    [Tags]                           Positivo    Regressão
    Login Agrocenter C. Vale QAS
    Validar Home

Cenario 2: Login com e-mail inválido
    [Documentation]                  Verifica se o usuário é bloqueado quando utiliza uma senha inválida
    [Tags]                           Negativo
    Acessar a página de login        
    Inserir e-mail inválido
    Inserir a senha Inválida
    Clicar em Login
    Validar mensagem de erro e-mail inválido

Cenario 3: Login com senha inválida
    [Documentation]                  Verifica se o usuário é bloqueado quando utiliza um e-mail inválido
    [Tags]                           Negativo
    Acessar a página de login        
    Inserir e-mail válido
    Inserir a senha Inválida
    Clicar em Login
    Validar mensagem de erro senha inválida

Cenario 4: Campos obrigatórios
    [Documentation]                  Verifica se o usuário é bloqueado quando utiliza um e-mail inválido
    [Tags]                           Validação
    Acessar a página de login
    Clicar em Login
    Gerar evidência
    Ultimo passo