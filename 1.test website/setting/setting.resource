*** Settings ***
Resource    ../variable/global_variable.resource
Library    SeleniumLibrary
Library    String
Resource    ../keyword/global.resource
Resource    ../locator/login.resource
Resource    ../locator/product.resource
Resource    ../locator/cart.resource
Resource    ../locator/checkout_information.resource
Resource    ../locator/checkout_overview.resource
Resource    ../locator/checkout_completed.resource

Resource    ../keyword/Login.resource
Resource    ../keyword/product.resource
Resource    ../keyword/checkout_information.resource
Resource    ../keyword/checkout_overview.resource
Resource    ../keyword/checkout_completed.resource