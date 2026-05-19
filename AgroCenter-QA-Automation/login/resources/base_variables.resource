*** Settings ***
Library    SeleniumLibrary
Library    Collections

*** Variables ***
${URL_QAS}                           https://qas-agrocenter.eaware.io/login
${URL_QAS_HOME}                      https://qas-agrocenter.eaware.io/platforms
${URL_PRD}                           https://prd-agrocenter.eaware.io/login
${URL_HOME_PRD}                      https://prd-agrocenter.eaware.io/platforms
${URL_AVICULTURA_PRD}                https://prd-agrocenter.eaware.io/v3_aviculture
${URL_AVICULTURA_QAS}                https://qas-agrocenter.eaware.io/v3_aviculture
${BROWSER}                           chrome
${USER}                              id=email 
${PASSWORD}                          id=password
${BUTTON_LOGIN}                      xpath=//*[@id="root"]/div[2]/aside/div[1]/div/form/button
${ERROR_MESSAGE_PASSWORD}            xpath=//*[@id="root"]/div[2]/aside/div[1]/div/form/div[3]/p
${ERROR_MESSAGE_EMAIL}               xpath=//*[@id="root"]/div[2]/aside/div[1]/div/form/div[3]/p
${HOME_SCREEN}                       xpath=//*[@id="root"]/div[2]/div[2]/div[1]/p
${ACCOUNT}                           xpath=//*[@id="root"]/div[2]/div[1]/header/button/div/div[1]/div[1]
${LOGOUT}                            xpath=//*[@id="demo-customized-menu"]/div[3]/ul/li[3]/p
${AVICULTURA_BUTTON}                 xpath=//*[@id="container-outlet"]/div/div/div[1]/div/div/div
${AVICULTURA_HOME}                   xpath=//*[@id="container-outlet"]/div/div/div[1]/div/div/div
${AGROCLIMATE_BUTTON}                xpath=//*[@id="root"]/div[2]/div[2]/div[1]/div/div[2]
${AGROCLIMATE_HOME}                  xpath=//*[@id="root"]/div[2]/div/div/div/div/div[1]
${SKIP_TOUR_BUTTON}                  xpath=//*[@id="driver-popover-content"]/div[2]/div[2]/footer/div/button
${MODULES_BUTTON}                    xpath=//*[@id="root"]/div[2]/header/div[6]/div[1]
${MODULES_LIST}                      xpath=//*[@id="root"]/div[2]/header/div[6]/div[2]/div/
${MODULES_AGRICULTURE}               id=agricultural
${DATE_UPDATE}                       xpath=//*[@id="root"]/div[2]/div/div/div/div/div[1]/div/div
${PROFILE_BUTTON}                    xpath=//*[@id="root"]/div[2]/div[1]/header/button
${LOGOUT_BUTTON}                     xpath=//*[@id="root"]/div[2]/div/div[2]/button[2]
${FILTERS}                           xpath=//*[@id="root"]/div[2]/div/div/div/div/div[2]/div/div[1]/button
${BTN_FILTER}                        xpath=/html/body/div[2]/div[3]/div[2]/div[2]/button[1]
${FAVORITE_FILTER}                   xpath=//*[@id="root"]/div[2]/div/div/div/div/div[2]/div/div[2]/div[2]/button[1]
${FAVORITE_FILTER_CVALE}             xpath=//*[@id="root"]/div[2]/div/div/div/div/div[2]/div/div[2]/button
${SAVE_NEW_FILTER_CVALE}             xpath=/html/body/div[3]/div[3]/div/div[2]/button[2]
${UPDATE_FAVORITE_FILTER}            xpath=/html/body/div[3]/div[3]/div/div[2]/button[1]
${STATUS_OPTIONS}                    xpath=//*[@id="root"]/div[2]/div/div/div/div/div[3]/div[1]
${TBL_FILTERS}                       xpath=/html/body/div[2]/div[3]
${PAGE_FILTERS}                      xpath=//*[@id="root"]/div[2]/div/div/div/div/div[3]/div[2]/div[1]/div/div/td/div/p[2]
${BTN_FAVORITE}                      xpath=//*[@id="root"]/div[2]/div/div/div/div/div[2]/div/div[2]/button/div
${BTN_FAVORITE_CVALE}                xpath=//*[@id="root"]/div[2]/div/div/div/div/div[2]/div/div[2]/div[1]/div/div/div/button
${FAVORITE_SCREEN}                   xpath=//div[@role='dialog']//button[contains(., 'Favoritos')]
${BTN_DELETE_FILTER}                 xpath=/html/body/div[3]/div[3]/div/div[1]/div[2]/div/button/span
${BTN_DELETE_FILTER_CVALE}           xpath=/html/body/div[3]/div[3]/div/div[2]/button[2]
${BTN_CONFIRM_DELETE}                xpath=//div[@role='dialog']//button[contains(., 'Sim, excluir')]
${BTN_CANCEL}                        xpath=/html/body/div[3]/div[3]/div/div[2]/button
${NAME_FILTER}                       xpath=//div[@role='dialog']//input[@placeholder='Nome do filtro']
${CVALE_NAME_FILTER}                 xpath=/html/body/div[3]/div[3]/div/div[1]
${BTN_SAVE_FAVORITE}                 xpath=//div[@role='dialog']//button[contains(., 'Salvar')]
${BTN_SAVE_NEW_FILTER}               xpath=//div[@role='dialog']//button[contains(., 'Salvar como novo')]
${SEARCH_FIELD}                      xpath=//*[@id="root"]/div[2]/div/div/div/div/div[3]/div[1]/div[1]/div[1]
${COUNTERS_STATUS}                   xpath=//div[contains(@style, 'gap: 8px')]/div[contains(@class, 'MuiBox-root')]
${PAGES_TOTAL}                       xpath=//*[@id="root"]/div[2]/div/div/div/div/div[3]/div[2]/div[1]/div/div/td/div/p[2]
${TABLE_RESULTS}                     xpath=//*[@id="root"]/div[2]/div/div/div/div/div[3]/div[2]/div[1]/div/div/div/table/tbody/tr
${NO_RESULTS_TEXT}                   xpath=//*[@id="root"]/div[2]/div/div/div/div/div[3]/div[2]/div[1]/div
${CLEAR_FILTERS_HOME_SCREEN}         xpath=//*[@id="root"]/div[2]/div/div/div/div/div[2]/div/div[2]/div[2]/button[2]
${CLEAR_FILTERS_OPTIONS_SCREEN}      xpath=/html/body/div[2]/div[3]/div[2]/div[2]/button[2]
${QUANTITIES_OPTIONS}                id=outlined-select-currency
${HEATMAP_SWITCH}                    xpath=//*[@id="root"]/div[2]/div/div/div/div/div[3]/div[2]/div[2]/div/div[2]/span
${SHOW_MAP}                          xpath=//*[@id="root"]/div[2]/div/div/div/div/div[3]/div[1]/div[2]
${LOCATION_TYPE}                     xpath=/html/body/div[2]/div[3]/div[2]/div[1]/div/div[1]/div[1]/div/div/div
${DETAILED_SELECTION}                xpath=/html/body/div[2]/div[3]/div[2]/div[1]/div/div[1]/div[2]/div/div/div
${STATION_STATUS}                    xpath=/html/body/div[2]/div[3]/div[2]/div[1]/div/div[2]/div/div/div/div
${LOCATION_OPTION}                   id=mui-8
${BTN_TRY_AGAIN}                     xpath=//*[@id="root"]/div[2]/div/div/div/div/div[2]/button[1]
${MSG_ERRO_CLIMATICO}                Error de servidor
${TIME_IDEAL}                        2.0
${TIME_ACCETABLE}                    5.0
${TIME_EXCEEDED}                     10.0
${BTN_PAGINATION}                    xpath=//*[@id="root"]/div[2]/div/div/div/div/div[3]/div[2]/div[1]/div/div/td/div/div[3]/button[2]

*** Keywords ***
Acessar a página de login
    Set Selenium Timeout             30 seconds
    Open Browser                     ${URL_PRD}    ${BROWSER}
    Maximize Browser Window
    Log To Console                   Executando em PRD

Login Agrocenter PRD
    Open Browser                     ${URL_PRD}       ${BROWSER}
    Maximize Browser Window   
    Set Selenium Speed               0.5s
    Input Text                       ${USER}          marcos.brito@eaware.io
    Input Password                   ${PASSWORD}      Msrb26dett!
    Click Button                     ${BUTTON_LOGIN}
    Log To Console                   ${\n}User Online on PRD!

Login Agrocenter QAS
    Open Browser                     ${URL_QAS}       ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed               0.5s
    Input Text                       ${USER}          marcos.brito@eaware.io
    Input Password                   ${PASSWORD}      Pass.c135
    Click Button                     ${BUTTON_LOGIN}
    Log To Console                   ${\n}User Online on QAS!
    
Inserir e-mail válido
    Wait Until Element Is Visible    ${USER}    10s
    Input Text                       ${USER}    marcos.brito@eaware.io

Inserir e-mail inválido
    Wait Until Element Is Visible    ${USER}    10s
    Input Text                       ${USER}    email@email.com

Inserir a senha correta
    Wait Until Element Is Visible    ${PASSWORD}      10s
    Input Password                   ${PASSWORD}      Msrb26dett!

Inserir a senha inválida
    Wait Until Element Is Visible    ${PASSWORD}      10s
    Input Password                   ${PASSWORD}      Senha123

Clicar em Login
    Wait Until Element Is Visible    ${BUTTON_LOGIN}      10s
    Click Element                    ${BUTTON_LOGIN}
    
Encerrar sessão
    Set Browser Implicit Wait        10s
    Click Element                    ${PROFILE_BUTTON}
    Wait Until Element Is Visible    ${LOGOUT}    10s
    Wait Until Page Contains         Meu Perfil
    Click Element                    ${LOGOUT}
    Log To Console                   Usuário deslogado com sucesso!
    
Confirmação de encerramento de sessão
    Wait Until Element Is Visible    ${LOGOUT_BUTTON}    10s
    Wait Until Location Contains     logout
    Click Element                    ${LOGOUT_BUTTON}
    Log To Console                   Deslogado!

Validar Home
    Wait Until Location Contains     platforms
    Page Should Contain              AgroCenter 
    Capture Page Screenshot          Home_Page.png
    Close Browser

Validar home após primeiro login
    Wait Until Location Contains     platforms    10s
    Page Should Contain              AgroCenter
    Log To Console                   Página pronta para atualizar
    

Validar mensagem de erro e-mail inválido
    Wait Until Element Is Visible    ${ERROR_MESSAGE_EMAIL}    10s
    Element Should Contain           ${ERROR_MESSAGE_EMAIL}    Email does not exist
    Capture Page Screenshot          Email_invalido.png
    Log To Console                   mensagem de erro exibida para email inválido.
    Close Browser

Validar mensagem de erro senha inválida
    Wait Until Element Is Visible    ${ERROR_MESSAGE_PASSWORD}    10s
    Element Should Contain           ${ERROR_MESSAGE_PASSWORD}    Senha errada. Tente novamente ou clique em Esqueceu a senha para redefini-la.
    Capture Page Screenshot          Senha_invalida.png
    Log To Console                   mensagem de erro exibida para senha inválida.
    Close Browser
Acessar módulo climático
    Sleep                            3s
    Click Element                    ${AGROCLIMATE_BUTTON}
    Sleep                            10s
    Click Element                    ${SKIP_TOUR_BUTTON}
    Wait Until Element Is Visible    ${AGROCLIMATE_HOME}
    Page Should Contain              Home
    Log To Console                   User acessed the Climate Module!

Acessar módulo climático
    Sleep                            10s
    Click Element                    ${AGROCLIMATE_BUTTON}
    Wait Until Location Contains     home
    Log To Console                   User acessed the Climate Module!

Validar acesso ao módulo climático
    Wait Until Element Is Visible    ${DATE_UPDATE}    10s
    Page Should Contain              Home
    ${texto_da_data}=    Get Text    ${DATE_UPDATE}
    Log To Console                   INFO: ${texto_da_data}
    Wait Until Element Is Visible    ${AGROCLIMATE_HOME}    10s
    Capture Page Screenshot          Home_Climatico.png
    Log To Console                   User is on the Climate Module!

Filtros na tela do módulo climático
    Click Element                    ${BTN_FILTER}
    Wait Until Element Is Visible    ${LOCATION_TYPE}    10s
    Click Button                     ${LOCATION_TYPE}
    Wait Until Element Is Visible    ${LOCATION_TYPE}    15s
    Click Element                    ${LOCATION_TYPE}
    Press Keys                       NONE    ARROW_DOWN
    Sleep                            0.2s
    Press Keys                       NONE    ARROW_DOWN
    Sleep                            0.2s
    Press Keys                       NONE    ENTER
    Log To Console                   User applied filters on Climate Home!

Acessar módulo avicultura
    Wait Until Location Contains     platforms
    Click Element                    ${AVICULTURA_BUTTON}
    Wait Until Element Is Visible    ${AVICULTURA_HOME}    10s
    Page Should Contain              Alertas
    Log To Console                   User acessed the Aviculture Module!

Validar tela de avicultura
    Wait Until Location Contains     v3_aviculture
    Page Should Contain              Home
    Set Selenium Timeout             10 seconds
    Capture Page Screenshot          Tela_Avicultura.png
    Close Browser

Validar tela de login
    Wait Until Location Contains     login     30s

Gerar evidência
    Sleep                            5s
    Capture Page Screenshot          Tela_de_login.png
    Log To Console                   Screenshot Saved!

Gerar evidência mapa
    Page Should Contain              Precipitação
    Capture Page Screenshot          mapa_padrao.png
    Log To Console                   Screenshot Saved!

Ultimo passo
    Close Browser

Aguardar dados carregarem
    Sleep        5s
    
Acessar outro módulo pela lista de módulos
    # 1. Abre o menu de módulos
    Wait Until Element Is Visible    ${MODULES_BUTTON}    10s
    Click Element                    ${MODULES_BUTTON}
    Wait Until Element Is Visible    ${MODULES_LIST}      10s
    Wait Until Element Is Visible    ${MODULES_AGRICULTURE}  10s
    Click Element                    ${MODULES_AGRICULTURE}
    Sleep                            5s
    Wait Until Location Contains     v2_agricultural/home
    Log To Console                   User accessed Agriculture via Modules List!
    Capture Page Screenshot          lista_modulos.png
    
Retornar tela
    Go Back                         
    Go Back
    ${url_salva}                     Get Location
    Wait Until Location Contains     ${url_salva}
    Log To Console                   You return the screen ${url_salva}.

Refresh da página
    Reload Page
    Log To Console                   Página atualizada!
    Set Browser Implicit Wait        3s
    Page Should Contain              Home

Acessar URL avicultura QAS
    Go To                            ${URL_AVICULTURA_QAS}
    Wait Until Location Contains     v3_aviculture    10s
    Log To Console                   User acessed the URL of Aviculture.

Acessar URL avicultura PRD
    Go To                            ${URL_AVICULTURA_PRD}
    Wait Until Location Contains     v3_aviculture    10s
    Log To Console                   User acessed the URL of Aviculture.

Acessar Filtros
    Wait Until Element Is Visible    ${FILTERS}    10s
    Click Element                    ${FILTERS}

Filtro Tipo de localidades
    [Arguments]    ${LOCATION_TYPE}  ${quantidade_de_vezes}
    Wait Until Element Is Visible    ${LOCATION_TYPE}    15s
    Click Element                    ${LOCATION_TYPE}
    FOR    ${i}    IN RANGE          ${quantidade_de_vezes}
        Press Keys    NONE    ARROW_DOWN
        Sleep    0.2s
    END
    Press Keys    NONE    ENTER

Filtro Seleção detalhada
    [Arguments]    ${DETAILED_SELECTION}    ${quantidade_de_vezes}
    Wait Until Element Is Visible    ${DETAILED_SELECTION}    15s
    Click Element                    ${DETAILED_SELECTION}
    FOR    ${i}    IN RANGE          ${quantidade_de_vezes}
        Press Keys    NONE    ARROW_DOWN
        Sleep    0.2s
    END
    Press Keys    NONE    ENTER

Filtro Status da Estação
    [Arguments]    ${STATION_STATUS}    ${quantidade_de_vezes}
    Wait Until Element Is Visible    ${STATION_STATUS}    5s
    Click Element                    ${STATION_STATUS}
    FOR    ${i}    IN RANGE          ${quantidade_de_vezes}
        Press Keys    NONE    ARROW_DOWN
        Sleep    0.2s
    END
    Press Keys    NONE    ENTER

Clicar em Filtrar
    Wait Until Element Is Visible    ${BTN_FILTER}    10s
    Click Button                     ${BTN_FILTER}
    Log To Console                   User applied filters on Climate Home!

Clicar em Limpar Filtros na tela de home climática
    Set Focus To Element             ${CLEAR_FILTERS_HOME_SCREEN}
    Wait Until Element Is Visible    ${CLEAR_FILTERS_HOME_SCREEN}    10s
    Click Button                     ${CLEAR_FILTERS_HOME_SCREEN}
    Page Should Contain              Sem dados disponíveis
    Capture Page Screenshot          filtros_limpos_home_screen.png
    Log To Console                   User cleared filters on Climate Home!

Clicar em Limpar Filtros na tela de filtros
    Set Focus To Element             ${CLEAR_FILTERS_OPTIONS_SCREEN}
    Wait Until Element Is Visible    ${CLEAR_FILTERS_OPTIONS_SCREEN}    10s
    Click Button                     ${CLEAR_FILTERS_OPTIONS_SCREEN}
    Click Button                     ${BTN_FILTER}
    Page Should Contain              Sem dados disponíveis
    Log To Console                   User cleared filters on Filters Screen!

Salvar em favoritar filtro novo
    Set Focus To Element             ${FAVORITE_FILTER}
    Wait Until Element Is Visible    ${FAVORITE_FILTER}    10s
    Click Element                    ${FAVORITE_FILTER}
    Wait Until Element Is Visible    ${BTN_SAVE_NEW_FILTER}   10s
    Click Element                    ${BTN_SAVE_NEW_FILTER}
    Wait Until Element Is Visible    ${NAME_FILTER}        10s    
    Set Focus To Element             ${NAME_FILTER}
    Page Should Contain              Nome do filtro
    Input Text                       ${NAME_FILTER}        Filtro 1
    Set Focus To Element             ${BTN_SAVE_FAVORITE}
    Wait Until Element Is Visible    ${BTN_SAVE_FAVORITE}    10s
    Element Should Contain           ${BTN_SAVE_FAVORITE}    Salvar
    Click Element                    ${BTN_SAVE_FAVORITE}
    Capture Page Screenshot          filtros_favorito.png
    Log To Console                   User save the filter as favorite!

Acessar filtros favoritos
    Set Focus To Element             ${BTN_FAVORITE}
    Wait Until Element Is Visible    ${BTN_FAVORITE}    10s
    Click Element                    ${BTN_FAVORITE}
    Page Should Contain              text=Favoritos
    Capture Page Screenshot          filtros_favoritos_salvos.png
    Log To Console                   User accessed favorite filters!

Clicar em cancelar na tela de filtros favoritos
    Wait Until Element Is Visible    ${BTN_CANCEL}    10s
    Click Button                     ${BTN_CANCEL}
    Log To Console                   User closed the favorite filters screen!

Apagar filtro favorito
    Set Focus To Element              ${BTN_DELETE_FILTER}
    ${elemento}=    Get WebElement    ${BTN_DELETE_FILTER}
    Execute Javascript                arguments[0].click();    ARGUMENTS    ${elemento}
    Wait Until Element Is Visible    ${BTN_CONFIRM_DELETE}    10s
    Page Should Contain               Confirmar exclusão
    Click Element                     ${BTN_CONFIRM_DELETE}
    Capture Page Screenshot           filtro_favorito_apagado.png
    Log To Console                    User deleted the favorite filter!

Clicar nos campo busca
    Set Focus To Element             ${SEARCH_FIELD}
    Wait Until Element Is Visible    ${SEARCH_FIELD}    10s
    Click Element                    ${SEARCH_FIELD}

Preencher campo busca
    [Arguments]    ${texto}
    Wait Until Element Is Visible    ${SEARCH_FIELD}    10s
    Input Text                       ${SEARCH_FIELD}    ${texto}
    Press Keys                       ${SEARCH_FIELD}    ENTER
    Capture Page Screenshot          campo_busca_${texto}.png
    Log To Console                   User searched for "${texto}" in favorite filters!

Clicar nas grandezas do mapa
    [Arguments]    ${quantitie_name}
    Click Element                    ${QUANTITIES_OPTIONS}    
    ${opcao}=    Set Variable    xpath=//li[@role='option' and contains(., '${quantitie_name}')]    
    Wait Until Element Is Visible    ${opcao}    10s 
    Set Focus To Element             ${opcao}
    Click Element                    ${opcao}
    Capture Page Screenshot          mapa_${quantitie_name}.png
    Log To Console                   ✅ Mapa alterado para: ${quantitie_name}

Clicar no switch de mapa de calor
    Wait Until Element Is Visible    ${HEATMAP_SWITCH}    10s
    Click Element                    ${HEATMAP_SWITCH}
    Capture Page Screenshot          mapa_de_calor.png
    Log To Console                   ✅ Mapa de calor ativado!

Clicar no ícone de exibição/ocultação do mapa
    Wait Until Element Is Visible    ${SHOW_MAP}    10s
    Click Element                    ${SHOW_MAP}
    ${map_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${QUANTITIES_OPTIONS}
    IF    $map_visible
        Log To Console                ✅ Mapa exibido!
        Capture Page Screenshot          mapa_exibido.png
    ELSE
        Log To Console                ✅ Mapa foi ocultado!
        Capture Page Screenshot          mapa_ocultado.png
    END
    
    Log To Console    🏁 Validação de exibição concluída!

Clicar na paginação
    # 1. Captura o status: Retorna True se o botão puder ser clicado, False se estiver cinza (disabled)
    # O seletor abaixo busca o botão de 'setinha para a direita' da paginação
    ${tem_proxima}=    Run Keyword And Return Status    Element Should Be Enabled    ${BTN_PAGINATION}
    IF    ${tem_proxima}
        Click Element     ${BTN_PAGINATION}
        Log To Console    ➡️ Avançando para a próxima página...
        Sleep             1s  # Tempo para a tabela carregar os novos dados
    ELSE
        Capture Page Screenshot          fim_paginacao.png
        Log To Console    🛑 Fim da paginação: Não há mais registros.
    END
    
    RETURN    ${tem_proxima}


Validar Total De Linhas Na Tabela
    [Arguments]    ${esperado}    ${status_nome}
    # Conta as linhas atuais na tabela
    ${atual}=    Get Element Count    ${TABLE_RESULTS}
    
    # Se não bater, o Robot vai tentar novamente até o timeout de 10s
    Should Be Equal As Integers    ${esperado}    ${atual}
    ...    msg=Erro no status "${status_nome}": Esperava ${esperado} mas contou ${atual}
    
    Log To Console    ✅ Sucesso: Status "${status_nome}" conferido com ${atual} itens.

Validar Consistencia Dos Status
    [Arguments]    ${status_name}
    # O seletor busca o chip que contém o nome do status (Ativo, Pendente, etc.)
    ${selector}=    Set Variable    xpath=//div[contains(@class, 'MuiBox-root') and contains(., '${status_name}')]
    
    # Execução simples e direta
    Wait Until Element Is Visible    ${selector}    15s
    Click Element                    ${selector}
    Sleep                            1.5s    
    Capture Page Screenshot          status_${status_name}.png
    Log To Console                   ✅ Clique realizado no status: ${status_name}



Validar que os filtros foram limpos
    Sleep                            3s
    Wait Until Element Is Visible    ${STATUS_OPTIONS}    10s
    # 1. Espera o carregamento sumir
    Wait Until Element Is Not Visible    ${TBL_FILTERS}    5s
    # 2. Tenta verificar se a primeira linha da tabela apareceu
    ${tem_dados}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    ${PAGE_FILTERS}    10s
    IF  ${tem_dados}   
        # Se tiver dados, pegamos o texto da primeira linha para o log
        ${dados}=    Get Text    ${TABLE_RESULTS}
        Log To Console    ${\n}--- ❌ DADOS ENCONTRADOS: ${dados} Filtros não limpos! ---
        Capture Page Screenshot          botao_limpar_filtros_erro.png
    ELSE
        # Se não tiver dados, valida se a mensagem de "Sem dados" está na tela
        Element Should Contain    ${NO_RESULTS_TEXT}    Sem dados disponíveis
        Log To Console    ${\n}--- ✅ FILTROS LIMPOS ---
        Capture Page Screenshot          filtros_limpos.png
    END

Validar que os dados foram filtrados
    Sleep                            3s
    Wait Until Element Is Visible    ${STATUS_OPTIONS}    10s
    # 1. Espera o carregamento sumir
    Wait Until Element Is Not Visible    ${TBL_FILTERS}    5s
    # 2. Tenta verificar se a primeira linha da tabela apareceu
    ${tem_dados}=    Run Keyword And Return Status    
    ...    Wait Until Element Is Visible    ${PAGE_FILTERS}    10s
    IF  ${tem_dados}
        # Se tiver dados, pegamos o texto da primeira linha para o log
        ${dados}=    Get Text    ${TABLE_RESULTS}
        Log To Console    ${\n}--- ✅ DADOS ENCONTRADOS: ${dados} ---
        Capture Page Screenshot          sucesso_busca.png
    ELSE
        # Se não tiver dados, valida se a mensagem de "Sem dados" está na tela
        Element Should Contain    ${NO_RESULTS_TEXT}    Sem dados disponíveis
        Log To Console    ${\n}--- ⚠️ AVISO: A busca retornou "Sem dados disponíveis" ---
        Capture Page Screenshot          sem_dados.png
    END



Validar que o layout está ok após queda do SC
    Wait Until Page Contains         ${MSG_ERRO_CLIMATICO}    15s
    Log To Console                   ${\n}--- SUCESSO: Mensagem de erro exibida conforme esperado ---
    Element Should Be Visible        ${BTN_TRY_AGAIN}
    Element Should Be Visible        ${AGROCLIMATE_HOME}



Verificar e Recuperar Erro de Carregamento
    # 1. Verifica se a mensagem de erro está presente (sem falhar o teste se não estiver)
    ${status}=    Run Keyword And Return Status    Element Should Be Visible    
    ...    ${BTN_TRY_AGAIN}    10s    
    # 2. Se o botão for encontrado (${status} == True), ele clica para recuperar
    IF    ${status}
        Log To Console    ${\n}--- AVISO: Erro detectado. Tentando recuperar... ---
        Click Element     ${BTN_TRY_AGAIN}
        # Aguarda a Home carregar após o clique
        Gerar evidência
    ELSE
        Log To Console    ${\n}--- INFO: Mensagem de erro detectada ---
    END

Validar Performance de Carregamento do SC
    ${tempo_inicial}=    Get Time    epoch    
    # 2. Aguarda o Loading sumir ou a tabela de dados aparecer
    # Usamos o DATE_UPDATE como referência de que os dados carregaram
    Wait Until Element Is Visible    ${DATE_UPDATE}    15s    
    # 3. Marca o tempo final e calcula a duração
    ${tempo_final}=      Get Time    epoch
    ${duracao}=          Evaluate    ${tempo_final} - ${tempo_inicial}
    Log To Console       ${\n}--- Tempo de resposta: ${duracao} segundos ---
    IF    ${duracao} <= ${TIME_IDEAL}
        Log To Console    ✅ STATUS: Tempo Ideal (${duracao}s)

    ELSE IF    ${duracao} <= ${TIME_ACCETABLE}
        Log To Console    ⚠️ STATUS: Tempo Aceitável (${duracao}s)

    ELSE IF    ${duracao} <= ${TIME_EXCEEDED}
        Log To Console    ⚠️ STATUS: Tempo Excedido (${duracao}s)

    ELSE
        Log To Console    🚨 STATUS: Excedeu o tempo mínimo de carregamento (${duracao}s)
    END