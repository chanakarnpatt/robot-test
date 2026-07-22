*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource

*** Keywords ***
Click Continue Shopping Button
    [Documentation]    Clicks the continue shopping button to return to the product selection page.
    Wait Until Element Is Visible    ${CONTINUE_SHOPPING_BUTTON}    timeout=3s
    Click Button    ${CONTINUE_SHOPPING_BUTTON}

Click Checkout Button
    [Documentation]    Clicks the checkout button to proceed to the checkout page.
    Wait Until Element Is Visible    ${CHECKOUT_BUTTON}    timeout=3s
    Click Element    ${CHECKOUT_BUTTON}

Enter Checkout Information
    [Documentation]    Enters the checkout information including first name, last name, and postal code.
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Input Text    ${FIRST_NAME_INPUT}    ${first_name}
    Input Text    ${LAST_NAME_INPUT}    ${last_name}
    Input Text    ${POSTAL_CODE_INPUT}    ${postal_code}

Click Cancel Button
    [Documentation]    Clicks the cancel button to return to the shopping cart page.
    Wait Until Element Is Visible    ${CANCEL_BUTTON}    timeout=3s
    Click Button    ${CANCEL_BUTTON}

Click Continue Button
    [Documentation]    Clicks the continue button to proceed to the next step in the checkout process.
    Wait Until Element Is Visible    ${CONTINUE_BUTTON}    timeout=3s
    Click Button    ${CONTINUE_BUTTON}


