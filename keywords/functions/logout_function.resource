*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource

*** Keywords ***
Click Burger Menu Button
    [Documentation]    Clicks the burger menu button to open the navigation menu.
    Wait Until Element Is Visible    ${BURGER_MENU_BUTTON}    timeout=3s
    Click Element    ${BURGER_MENU_BUTTON}

Click Logout Button
    [Documentation]    Clicks the logout button to log out of the application.
    Wait Until Element Is Visible    ${LOGOUT_LINK}    timeout=3s
    Click Element    ${LOGOUT_LINK}