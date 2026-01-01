*** Settings ***
Resource    ../setting/setting.resource
*** keyword ***
Login
    Open Browser    ${Link_Website}    edge
    Input Text    ${Input_Username_lc}    ${Username}
    Input Password    ${Input_Password_lc}    ${Password}
    wait and click    ${Login_button_lc}
    
Add to cart
     FOR    ${Product}    IN    @{List_Product_lc}
         wait and click    ${Product}
     END      

Go to Shopping cart
    wait and click    ${Shopping_cart_lc}