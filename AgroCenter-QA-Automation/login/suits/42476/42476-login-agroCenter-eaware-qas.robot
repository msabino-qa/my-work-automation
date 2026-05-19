
*** Settings ***
Library          SeleniumLibrary     #screenshot_root_directory=${CURDIR}/../login
Documentation    Suites de Testes de Automação - Portal AgroCenter 
Metadata         Empresa        E-Aware Technologies
Metadata         Executado por  Marcos Sabino
Metadata         Ambiente       QAs Eaware
Resource         ../../resources/base_variables.resource


*** Keywords ***
Acessar a página de login
    Set Selenium Timeout             30 seconds
    Open Browser                     ${URL_QAS}    ${BROWSER}
    Maximize Browser Window
    Log To Console                   Executando em QAS Eaware

Inserir e-mail válido
    Wait Until Element Is Visible    ${USER}            10s
    Input Text                       ${USER}            marcos.brito@eaware.io

Inserir e-mail inválido
    Wait Until Element Is Visible    ${USER}    10s
    Input Text                       ${USER}    email@email.com

Inserir a senha correta
    Wait Until Element Is Visible    ${PASSWORD}      10s
    Input Password                   ${PASSWORD}      Pass.c135

Inserir a senha Inválida
    Wait Until Element Is Visible    ${PASSWORD}      10s
    Input Password                   ${PASSWORD}      Senha123

Clicar em Login
    Wait Until Element Is Visible    ${BUTTON_LOGIN}      10s
    Click Element                    ${BUTTON_LOGIN}
    

Validar Home
    Wait Until Location Contains     platforms
    Page Should Contain              AgroCenter 
    Capture Page Screenshot    
    Close Browser

Validar mensagem de erro e-mail inválido
    Wait Until Element Is Visible    ${ERROR_MESSAGE_EMAIL}    10s
    Element Should Contain           ${ERROR_MESSAGE_EMAIL}    Email does not exist
    Capture Page Screenshot
    Close Browser

Validar mensagem de erro senha inválida
    Wait Until Element Is Visible    ${ERROR_MESSAGE_PASSWORD}    10s
    Element Should Contain           ${ERROR_MESSAGE_PASSWORD}    Senha errada. Tente novamente ou clique em Esqueceu a senha para redefini-la.
    Capture Page Screenshot
    Close Browser

Validar Que Permanece Na Pagina de Login
    # Garante que, mesmo clicando, o sistema não avançou para a home
    Location Should Be    ${URL_QAS}

*** Test Cases ***
Cenário 1: Login com Sucesso no ambiente QAS AgroCenter Eaware
    [Documentation]                  Verifica se o usuário consegue acessar a home com credenciais válidas.
    [Tags]                           Positivo    Regressão
    Acessar a página de login
    Inserir e-mail válido            
    Inserir a senha correta          
    Clicar em Login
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

    
