*** Settings ***
Resource    ../setting/setting.resource

*** Test Cases ***
TC_001 Verify that user can log in and complete a purchase successfully
    Login
    Add to cart
    Go to Shopping cart
    Validate cart get all of order
    Check out Order
    Fill in information  
    Click continue button 
    Validate Total amount
    Click finish button
    Validate Order Completed
    







