*** Settings ***
Resource    ../common/api_common.resource

*** Keywords ***
Get All Products
    [Documentation]    Sends GET request to retrieve all products.
    Create Grocery API Session
    ${response}=    GET On Session    ${SESSION_ALIAS}    /products
    RETURN    ${response}

Get Single Product
    [Documentation]    Retrieves a single product by ID.
    [Arguments]    ${product_id}
    Create Grocery API Session
    ${response}=    GET On Session    ${SESSION_ALIAS}    /products/${product_id}
    RETURN    ${response}

Get Products With Query Params
    [Documentation]    Retrieves products using query parameters.
    [Arguments]    ${category}    ${results}
    Create Grocery API Session
    ${params}=    Create Dictionary
    ...    category=${category}
    ...    results=${results}
    ${response}=    GET On Session
    ...    ${SESSION_ALIAS}
    ...    /products
    ...    params=${params}
    RETURN    ${response}