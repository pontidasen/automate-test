*** Settings ***
Resource    ../setting/setting.resource
*** keyword ***

Validate cart get all of order
    ${Get_element_in_cart}=    Get WebElements    //div[@class="inventory_item_name"]
    ${Count_order1}=       Get Length        ${Get_element_in_cart}
    ${Count_order2}=    Get Length    ${List_Product_lc}
    IF    ${Count_order1} == ${Count_order2}
        Log    Order in Cardt page is equal to Order in Oder page
    ELSE
        Fail
    END

Check out Order
    wait and click    ${Check_out_button_lc}