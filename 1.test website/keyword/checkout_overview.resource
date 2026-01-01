*** Settings ***
Resource    ../setting/setting.resource
*** keyword ***

Calculate total amount
    ${Get_Price_in_checkout}=    Get WebElements    //div[@class="inventory_item_price"]
    ${Count_Price_Order}=    Get Length    ${Get_Price_in_checkout}
    FOR    ${counter}    IN RANGE    0    ${Count_Price_Order}    1
        ${Price}    Get Text    (//div[@class="inventory_item_price"])[${counter+1}]
        ${Price_clean}=    Replace String    ${Price}    $    ${EMPTY}
        ${Total_amount_Cal}=    Evaluate    ${Total_amount_Cal} + ${Price_clean}
        
    END
    RETURN    ${Total_amount_Cal}
    
Validate Total amount
    ${Total_amount_Cal}    Calculate total amount
    ${Total_amount}    Get Text    //div[@class="summary_subtotal_label"]
    ${Total_amount}=    Replace String Using Regexp    ${Total_amount}    [^0-9.]    ${EMPTY}
    IF    "${Total_amount_Cal}" == "${Total_amount}"
        Log To Console    ${Total_amount_Cal}
        Log To Console    ${Total_amount}
    ELSE
        Fail
    END

Click finish button
    wait and click    ${Finish_button_lc}