*** Settings ***
Library     AppiumLibrary
Resource    ../resources/base.resource

*** Test Cases ***
Deve poder remover o Darth Vader
    Start session
    Get started
    Navigate to      Star Wars
    Go to item       Lista    Darth Vader

    # SOLUÇÃO DEFINITIVA: Swipe By Percent
    # O comando Swipe normal estava dando erro de argumentos na sua versão.
    # Aqui dizemos: "Arraste de 88% da tela (direita) até 15% (esquerda), na altura 50% (meio)"
    Swipe By Percent    961    640    726    640    1000

    # Clica no botão de remover (lixeira vermelha)
    Click Element                       id=com.qaxperience.yodapp:id/btnRemove
    
    # Valida se o Darth Vader realmente sumiu da tela
    Wait Until Page Does Not Contain    Darth Vader

    Close session