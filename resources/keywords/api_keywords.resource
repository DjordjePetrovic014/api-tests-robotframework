*** Settings ***
Resource    ../common/api_common.resource
Library    Collections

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

Create New Cart
    [Documentation]    Creates a new shopping cart.
    Create Grocery API Session
    ${response}=    POST On Session    ${SESSION_ALIAS}    /carts
    RETURN    ${response}

Get Cart
    [Documentation]    Retrieves a cart by ID.
    [Arguments]    ${cart_id}
    Create Grocery API Session
    ${response}=    GET On Session    ${SESSION_ALIAS}    /carts/${cart_id}
    RETURN    ${response}

Add Item To Cart
    [Documentation]    Adds an item to an existing cart.
    [Arguments]    ${cart_id}    ${product_id}
    Create Grocery API Session
    ${body}=    Create Dictionary    productId=${product_id}
    ${response}=    POST On Session    ${SESSION_ALIAS}    /carts/${cart_id}/items    json=${body}
    RETURN    ${response}

Create Cart And Return Cart Id
    [Documentation]    Creates a new cart and returns cart id.
    ${response}=    Create New Cart
    Status Should Be    201    ${response}
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    cartId
    ${cart_id}=    Set Variable    ${json['cartId']}
    RETURN    ${cart_id}