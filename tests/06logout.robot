*** Settings ***
Resource    ../keywords/features/login.resource
Resource    ../keywords/features/select_product.resource
Resource    ../keywords/features/shopping_cart.resource
Resource    ../keywords/features/checkout.resource
Resource    ../keywords/features/logout.resource
Resource    ../keywords/features/complete_order.resource

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser Session

*** Test Cases ***
Logout From Website
    Login    standard_user    secret_sauce
    Add Multiple Products To Cart
    ...    sauce-labs-backpack
    ...    sauce-labs-bike-light
    Review Shopping Cart
    Sleep    2s
    Checkout Products In Cart    John    Doe    12345
    Sleep    2s
    Complete Order
    Sleep    2s
    Logout From Website