*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource
Resource    ${CURDIR}/../functions/checkout_function.resource

*** Keywords ***
Checkout Products In Cart
    [Documentation]    Proceeds to checkout the products in the shopping cart.
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Click Checkout Button
    Sleep    2s
    Enter Checkout Information    ${first_name}    ${last_name}    ${postal_code}
    Sleep    2s
    Click Continue Button