*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../locators/locators.resource
Resource    ${CURDIR}/../functions/login_function.resource

*** Keywords ***
Login
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login Button

