*** Settings ***
Library           SeleniumLibrary

*** Variables ***
${BROWSER}        Firefox
${URL}            https://www.saucedemo.com/
${USERNAME}       standard_user
${PASSWORD}       secret_sauce

*** Keywords ***
Open Sauce Demo
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0.5s
    Set Selenium Timeout    15s

Close Test Browser
    Close Browser

Login With Standard User
    Input Text    id=user-name    ${USERNAME}
    Input Text    id=password     ${PASSWORD}
    Click Button    id=login-button
    Wait Until Location Contains    inventory.html    timeout=10s