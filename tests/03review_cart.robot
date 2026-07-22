*** Settings ***
Resource    ../keywords/features/login.resource
Resource    ../keywords/features/select_product.resource
Resource    ../keywords/features/shopping_cart.resource

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser Session

*** Test Cases ***
Review Shopping Cart After Adding Products
    Login    standard_user    secret_sauce
    Add Multiple Products To Cart
    ...    sauce-labs-backpack
    ...    sauce-labs-bike-light
    Review Shopping Cart
    

