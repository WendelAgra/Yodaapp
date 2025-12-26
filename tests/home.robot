*** Settings ***

Library    AppiumLibrary

*** Test Cases ***

Deve abrir a tela principal

    Open Application    http://localhost:4723    
    ...    platformName=Android    
    ...    deviceName=Android Emulator    
    ...    automationName=UIAutomator2
    ...    app=${EXECDIR}/app/yodapp-beta.apk
    ...    udid=emulator-5554
    ...    autoGrantPermissions=true


    wait Until Page Contains        Yodapp    10
    Wait Until Page Contains        Mobile Training    10
    Wait Until Page contains        by Papito    10
    
    Close Application