*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource

*** Keywords ***
Add Product To Cart
    [Documentation]    Adds a product to the shopping cart.
    [Arguments]    ${product_id}
    Click Button    xpath=//*[@id="add-to-cart-${product_id}"]

Add multiple Products To Cart
    [Documentation]    Adds multiple products to the shopping cart.
    [Arguments]    @{product_ids}
    FOR    ${product_id}    IN    @{product_ids}
        Add Product To Cart    ${product_id}
        Sleep    2s
    END

Remove Product From Cart
    [Documentation]    Removes a product from the shopping cart.
    [Arguments]    ${product_id}
    Click Button    xpath=//*[@id="remove-${product_id}"]
