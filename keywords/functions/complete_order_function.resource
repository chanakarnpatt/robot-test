*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource

*** Keywords ***
Click Finish Button
    [Documentation]    Clicks the finish button to complete the order.
    Scroll Element Into View    ${FINISH_BUTTON}
    Wait Until Element Is Visible    ${FINISH_BUTTON}    timeout=3s
    Click Element    ${FINISH_BUTTON}

Click Cancel Button
    [Documentation]    Clicks the cancel button to return to the product page.
    Scroll Element Into View    ${CANCEL_BUTTON}
    Sleep    2s
    Wait Until Element Is Visible    ${CANCEL_BUTTON}    timeout=3s
    Click Element    ${CANCEL_BUTTON}
