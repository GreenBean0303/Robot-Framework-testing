*** Settings ***
Documentation     Test suite for shopping cart functionality
Resource          ../resources/common.robot
Test Setup        Open Sauce Demo And Login
Test Teardown     Close Test Browser

*** Keywords ***
Open Sauce Demo And Login
    Open Sauce Demo
    Login With Standard User

*** Test Cases ***
TC002 Add Remove Products Shopping Cart
    [Documentation]    Verify shopping cart functionality - adding and removing products
    [Tags]    cart    functional
    
    # Oota, et leht on täielikult laadinud
    Sleep    1s
    
    # Kontrolli algset ostukorvi
    Element Should Not Be Visible    class=shopping_cart_badge
    
    # Lisa esimene toode (Backpack)
    Click Button    id=add-to-cart-sauce-labs-backpack
    Sleep    0.5s
    Wait Until Element Is Visible    id=remove-sauce-labs-backpack    timeout=5s
    Wait Until Element Is Visible    class=shopping_cart_badge    timeout=5s
    Element Text Should Be    class=shopping_cart_badge    1
    
    # Lisa teine toode (Bike Light)
    Click Button    id=add-to-cart-sauce-labs-bike-light
    Sleep    0.5s
    Wait Until Element Is Visible    id=remove-sauce-labs-bike-light    timeout=5s
    Element Text Should Be    class=shopping_cart_badge    2
    
    # Ava ostukorv
    Click Link    class=shopping_cart_link
    Wait Until Location Contains    cart.html    timeout=10s
    
    # Kontrolli ostukorvi sisu
    Page Should Contain Element    class=cart_item    limit=2
    Page Should Contain    Sauce Labs Backpack
    Page Should Contain    Sauce Labs Bike Light
    
    # Eemalda Backpack
    Click Button    id=remove-sauce-labs-backpack
    Wait Until Page Does Not Contain    Sauce Labs Backpack    timeout=5s
    Element Text Should Be    class=shopping_cart_badge    1
    
    # Kontrolli, et Bike Light on veel ostukorvis
    Page Should Contain    Sauce Labs Bike Light
    
    # Mine tagasi shopping'u
    Click Button    id=continue-shopping
    Wait Until Location Contains    inventory.html    timeout=10s
    Page Should Contain Element    class=inventory_list