*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource
Resource    ${CURDIR}/../functions/shopping_cart_function.resource

*** Keywords ***
Review Shopping Cart
    [Documentation]    Clicks the shopping cart icon to navigate to the shopping cart page.
    Click Shopping Cart Icon