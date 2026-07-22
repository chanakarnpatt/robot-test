*** Settings ***
Resource    ../keywords/features/login.resource


Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser Session

*** Test Cases ***
Login With Valid Credentials
    Login    standard_user    secret_sauce
