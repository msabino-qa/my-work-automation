Resource    ../../resources/base.resource
*** Settings ***
Library          SeleniumLibrary     #screenshot_root_directory=${CURDIR}/../login
Documentation    Suites de Testes de Automação - Portal AgroCenter 
Metadata         Empresa        E-Aware Technologies
Metadata         Executado por  Marcos Sabino
Metadata         Ambiente       QAs Eaware

*** Variables ***
${URL_QAS}                           https://qas-agrocenter.eaware.io/login
${URL_LOGADA}                        https://qas-agrocenter.eaware.io/platforms
${URL_AVICULTURA}                    https://qas-agrocenter.eaware.io/v3_aviculture
${BROWSER}                           chrome
${USER}                     id=email 
${PASSWORD}                       id=password
${BUTTON_LOGIN}                      xpath=//*[@id="root"]/div[2]/aside/div[1]/div/form/button
${ERROR_MESSAGE_PASSWORD}               xpath=//*[@id="root"]/div[2]/aside/div[1]/div/form/div[3]/p
${ERROR_MESSAGE_EMAIL}               xpath=//*[@id="root"]/div[2]/aside/div[1]/div/form/div[3]/p
${TELA_HOME}                         xpath=//*[@id="root"]/div[2]/div[2]/div[1]/p
${PERFIL}                            xpath=//*[@id="root"]/div[2]/div[1]/header/button/div/div[1]/div[1]
${ENCERRAR_SESSAO}                   xpath=//*[@id="demo-customized-menu"]/div[3]/ul/li[3]/p
${AVICULTURA_HOME}                   xpath=//*[@id="container-outlet"]/div/div/div[1]/div/div/div
${BOTAO_SAIR}                        xpath=//*[@id="root"]/div[2]/div/div[2]/button[2]


*** Keywords ***
Acessar a página de login
    Open Browser                     ${URL_QAS}       ${BROWSER}
    Maximize Browser Window        
    Set Selenium Speed               0.5s
    Input Text                       ${USER}          marcos.brito@eaware.io
    Input Password                   ${PASSWORD}            Pass.c135
    Click Element                    ${BUTTON_LOGIN}
    Sleep                            5 seconds
    Log To Console                   ${\n}User Online on QAS!

Acessar home logado
    Set Selenium Timeout             30 seconds
    Open Browser                     ${URL_LOGADA}    ${BROWSER}
    Maximize Browser Window        
    Log To Console                   Logado direto na home

Acessar avicultura direto
    Sleep                            10s
    Go To                            ${URL_AVICULTURA}
    Wait Until Location Contains     v3_aviculture
    Log To Console                   Logado direto no módulo de avicultura

Inserir e-mail válido
    Wait Until Element Is Visible    ${USER}    10s
    Input Text                       ${USER}    marcos.brito@eaware.io

Inserir a senha correta
    Wait Until Element Is Visible    ${PASSWORD}      10s
    Input Password                   ${PASSWORD}      Pass.c135

Clicar em Login
    Wait Until Element Is Visible    ${BUTTON_LOGIN}      10s
    Click Element                    ${BUTTON_LOGIN}

Encerrar sessão
    Set Browser Implicit Wait        10s
    Click Element                    ${PERFIL}
    Wait Until Element Is Visible    ${ENCERRAR_SESSAO}    10s
    Wait Until Page Contains         Meu Perfil
    Click Element                    ${ENCERRAR_SESSAO}
    Log To Console                   Usuário deslogado com sucesso!
    
Confirmação de encerramento de sessão
    Wait Until Element Is Visible    ${BOTAO_SAIR}    10s
    Wait Until Location Contains     logout
    Click Element                    ${BOTAO_SAIR}
    Log To Console                   Deslogado!

Validar tela de login
    Wait Until Location Contains     login     30s
    Capture Page Screenshot
    Close Browser

Validar Home
    Set Browser Implicit Wait        3s
    Wait Until Location Contains     platforms    10s
    Page Should Contain              AgroCenter
    Capture Page Screenshot
    Close Browser

Validar home após primeiro login
    Wait Until Location Contains     platforms    10s
    Page Should Contain              AgroCenter
    Log To Console                   Página pronta para atualizar

Validar tela de avicultura
    Wait Until Location Contains     v3_aviculture
    Page Should Contain              Home
    Set Selenium Timeout             10 seconds
    Capture Page Screenshot
    Close Browser

Refresh da página
    Reload Page
    Log To Console                   Atualizada a página
    Set Browser Implicit Wait        3s
    Wait Until Element Is Visible    ${TELA_HOME}
    Page Should Contain              AgroCenter

*** Test Cases ***
Cenário 1: Persistência de sessão
    [Documentation]                  Verifica se o usuário consegue permanecer na tela de login quando atualizar a página.
    [Tags]                           Positivo    Regressão
    Acessar a página de login
    Validar home após primeiro login
    Refresh da página
    Validar Home
    

Cenário 2: Logout
    [Documentation]                  Verifica se o usuário é redirecionado para a tela de login quando fizer logout
    [Tags]                           Logout
    Acessar a página de login
    Encerrar sessão
    Confirmação de encerramento de sessão
    Validar tela de login

Cenário 3: Acesso direto sem login
    [Documentation]                  Verifica se o usuário é bloqueado quando utiliza um e-mail inválido
    [Tags]                           Validação
    Acessar a página de login
    Acessar avicultura direto
    Validar tela de avicultura
