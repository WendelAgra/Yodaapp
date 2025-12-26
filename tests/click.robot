*** Settings ***

Library    AppiumLibrary

Resource   ../resources/base.resource

*** Test Cases ***
Deve realizar um clique simples

    Start session
    Get started
    Navigate to  Clique em Botões
    Go to item   Clique simples    Botão clique simples
    
    Click Text                   CLIQUE SIMPLES
    Wait Until Page Contains     Isso é um clique simples

    Close session


Deve realizar um clique longo
    [Tags]   long

    Start session
    Get started
    Navigate to  Clique em Botões
    Go to item   Clique longo    Botão clique longo

    # Armazena o ID do elemento
    ${locator}   Set Variable    id=com.qaxperience.yodapp:id/long_click

    # Faz o clique longo (1000ms = 1 segundo) direto no elemento
    Long Press    ${locator}    1000
    
    Wait Until Page Contains     Isso é um clique longo

    Close session