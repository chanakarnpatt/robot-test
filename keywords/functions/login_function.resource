*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource

*** Keywords ***
Open Browser To Login Page
    ${options}=    Evaluate    __import__('selenium.webdriver').webdriver.ChromeOptions()
    Call Method    ${options}    add_argument    --incognito

    Open Browser    ${URL}    ${BROWSER}    options=${options}
    Maximize Browser Window
    Wait Until Page Contains Element    id:login-button    timeout=5s
    
Close Browser Session
    Sleep    5s
    Close Browser

Enter Username
    [Documentation]    Inputs the username into the username field.
    [Arguments]    ${username}
    Click Element    ${USERNAME_INPUT}
    Input Text    ${USERNAME_INPUT}    ${username}

Enter Password
    [Documentation]    Inputs the password into the password field.
    [Arguments]    ${password}
    Click Element    ${PASSWORD_INPUT}
    Input Text    ${PASSWORD_INPUT}    ${password}

Click Login Button
    [Documentation]    Clicks the login button to submit the login form.
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    timeout=5s
    Click Button    ${LOGIN_BUTTON}
    Wait Until Page Contains Element    id=inventory_container    timeout=5s