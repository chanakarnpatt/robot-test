*** Settings ***
Resource    ../keywords/features/login.resource
Resource    ../keywords/features/select_product.resource

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser Session

*** Test Cases ***
Add Products To Cart
    Login    standard_user    secret_sauce
    Add Multiple Products To Cart
    ...    sauce-labs-backpack
    ...    sauce-labs-bike-light
    ...    sauce-labs-bolt-t-shirt
    # ...    sauce-labs-fleece-jacket
    # ...    sauce-labs-onesie