*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource
Resource    ${CURDIR}/../functions/complete_order_function.resource

*** Keywords ***
Complete Order
    [Documentation]    Completes the order by clicking the finish button.
    Click Finish Button