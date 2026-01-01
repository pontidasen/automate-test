*** Settings ***
Resource    ../setting/setting.resource
*** keyword ***
wait and click
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    10s
    Scroll Element Into View    ${locator}
    Click Element    ${locator}   