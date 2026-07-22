*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource
Resource    ${CURDIR}/../functions/select_product_function.resource

*** Keywords ***
Select Product And Add To Cart
    [Documentation]    Selects a product by its ID and adds it to the shopping cart.
    [Arguments]    ${product_id}
    Add Multiple Products To Cart    ${product_id}

