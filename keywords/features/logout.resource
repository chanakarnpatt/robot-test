*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource
Resource    ${CURDIR}/../functions/logout_function.resource

*** Keywords ***
Logout From Website
    [Documentation]    Logs out from the website by clicking the burger menu and then the logout button.
    Click Burger Menu Button
    Sleep    1s
    Click Logout Button