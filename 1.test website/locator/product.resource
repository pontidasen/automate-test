*** Variables ***
# Product Page
${Suace_lab}    add-to-cart-sauce-labs-
${Backpack_lc}    //button[@id="${Suace_lab}backpack"]
${Bike_light_lc}    //button[@id="${Suace_lab}bike-light"]
${T_shirt_lc}    //button[@id="${Suace_lab}bolt-t-shirt"]
${Fleece_jacket_lc}    //button[@id="${Suace_lab}fleece-jacket"]
${Onesie_lc}    //button[@id="${Suace_lab}onesie"]
${Red_T_shirt}    //button[@id = "add-to-cart-test.allthethings()-t-shirt-(red)"]

@{List_Product_lc}    
...    ${Backpack_lc}    
...    ${Bike_light_lc}    
...    ${T_shirt_lc}    
...    ${Fleece_jacket_lc}    
...    ${Onesie_lc}    
...    ${Red_T_shirt}    

${Shopping_cart_lc}    //a[@class="shopping_cart_link"]