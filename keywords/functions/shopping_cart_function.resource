*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource

*** Keywords ***
Click Shopping Cart Icon
    [Documentation]    Clicks the shopping cart icon to navigate to the shopping cart page.
    Wait Until Element Is Visible    ${SHOPPING_CART_ICON}    timeout=3s
    Click Element    ${SHOPPING_CART_ICON}

