*** Settings ***
Documentation     Test suite for checkout form validation
Resource          ../resources/common.robot
Test Setup        Open Sauce Demo And Add Product
Test Teardown     Close Test Browser

*** Keywords ***
Open Sauce Demo And Add Product
    Open Sauce Demo
    Login With Standard User
    Sleep    1s
    Click Button    id=add-to-cart-sauce-labs-backpack
    Sleep    0.5s
    Click Link    class=shopping_cart_link
    Wait Until Location Contains    cart.html    timeout=10s

*** Test Cases ***
TC003 Checkout Form Validation
    [Documentation]    Verify checkout form validation works correctly
    [Tags]    checkout    validation    negative
    
    # Alusta checkout'i
    Click Button    id=checkout
    Wait Until Location Contains    checkout-step-one.html    timeout=10s
    Wait Until Element Is Visible    id=first-name    timeout=5s
    
    # Test 1: Kõik väljad tühjad
    Click Button    id=continue
    Wait Until Element Is Visible    css=.error-message-container    timeout=5s
    Element Should Contain    css=.error-message-container    Error: First Name is required
    
    # Test 2: Ainult First Name täidetud
    Click Button    css=.error-button
    Sleep    0.3s
    Input Text    id=first-name    Agnes
    Click Button    id=continue
    Wait Until Element Is Visible    css=.error-message-container    timeout=5s
    Element Should Contain    css=.error-message-container    Error: Last Name is required
    
    # Test 3: First Name ja Last Name täidetud
    Click Button    css=.error-button
    Sleep    0.3s
    Input Text    id=last-name    Tiit
    Click Button    id=continue
    Wait Until Element Is Visible    css=.error-message-container    timeout=5s
    Element Should Contain    css=.error-message-container    Error: Postal Code is required
    
    # Test 4: Kõik väljad täidetud - edukas jätkamine
    Click Button    css=.error-button
    Sleep    0.3s
    Input Text    id=postal-code    12345
    Click Button    id=continue
    
    # Kontrolli Checkout Overview lehte
    Wait Until Location Contains    checkout-step-two.html    timeout=10s
    Page Should Contain Element    class=summary_info
    Page Should Contain    Payment Information
    Page Should Contain    Shipping Information
    Page Should Contain    Price Total
    
    # Kontrolli, et toote info on õige
    Page Should Contain    Sauce Labs Backpack
    Element Should Be Visible    class=summary_total_label