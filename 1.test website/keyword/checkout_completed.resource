*** Settings ***
Resource    ../setting/setting.resource
*** keyword ***
Validate Order Completed
    ${message}    Get Text    ${Complete_Message_lc}
    IF    "${message}" == "${Complete_Message}"
        Log To Console    Buying success
    ELSE
        Fail
    END