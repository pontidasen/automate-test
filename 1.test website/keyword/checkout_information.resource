*** Settings ***
Resource    ../setting/setting.resource
*** keyword ***
Fill in information
    Input Text    ${First_name_lc}    ${First_name}
    Input Text    ${Last_name_lc}    ${Last_name}
    Input Text    ${Postal_Code_lc}    ${Postal_Code}
Click continue button
    wait and click    ${Continue_button_lc}