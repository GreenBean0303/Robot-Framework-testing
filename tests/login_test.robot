*** Settings ***
Documentation     Test suite for login and logout functionality
Resource          ../resources/common.robot
Test Setup        Open Sauce Demo
Test Teardown     Close Test Browser

*** Test Cases ***
TC001 Login Logout Standard User
    [Documentation]    Verify that standard user can login and logout successfully
    [Tags]    login    smoke
    
    # Kontrolli, et login leht on laadinud
    Wait Until Element Is Visible    id=user-name    timeout=10s
    Page Should Contain Element    id=password
    Page Should Contain Element    id=login-button
    
    # Sisesta kasutajaandmed
    Input Text    id=user-name    ${USERNAME}
    Input Text    id=password     ${PASSWORD}
    
    # Logi sisse
    Click Button    id=login-button
    
    # Kontrolli edukat sisselogimist
    Wait Until Location Contains    inventory.html    timeout=15s
    Wait Until Element Is Visible    class=title    timeout=10s
    Element Text Should Be    class=title    Products
    
    # Ava hamburger menüü - lisa rohkem aega
    Sleep    1s
    Click Button    id=react-burger-menu-btn
    Sleep    1s
    Wait Until Element Is Visible    id=logout_sidebar_link    timeout=10s
    
    # Logi välja
    Click Link    id=logout_sidebar_link
    
    # Kontrolli edukat välja logimist
    Wait Until Location Contains    ${URL}    timeout=10s
    Wait Until Element Is Visible    id=user-name    timeout=5s
    
    # Kontrolli, et login väljad on tühjad
    ${username_value}=    Get Value    id=user-name
    ${password_value}=    Get Value    id=password
    Should Be Empty    ${username_value}
    Should Be Empty    ${password_value}