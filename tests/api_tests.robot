*** Settings ***
Library    Collections
Resource    ../resources/keywords/api_keywords.resource

*** Test Cases ***
Get All Products Successfully
    [Documentation]    Verifies that all products can be retrieved successfully.
    [Tags]    api    products    smoke    positive
    ${response}=    Get All Products
    Status Should Be    200    ${response}
    Log    ${response.json()}
    ${json}=    Set Variable    ${response.json()}
    Should Not Be Empty    ${json}
    ${first_product}=    Set Variable    ${json}[0]
    Dictionary Should Contain Key    ${first_product}    id
    Dictionary Should Contain Key    ${first_product}    category
    Dictionary Should Contain Key    ${first_product}    name
    Dictionary Should Contain Key    ${first_product}    inStock

Get Single Product Successfully
    [Documentation]    Verifies that a single product can be retrieved by ID.
    [Tags]    api    product    smoke    positive
    ${response}=    Get Single Product    ${VALID_PRODUCT_ID}
    Status Should Be    200    ${response}
    Log    ${response.json()}
    ${json}=    Set Variable    ${response.json()}
    Should Be Equal As Integers    ${json['id']}    ${VALID_PRODUCT_ID}
    Should Not Be Empty    ${json['name']}
    Should Not Be Empty    ${json['category']}

Get Products By Category Successfully
    [Documentation]    Verifies filtering products by category.
    [Tags]    api    products    positive
    ${response}=    Get Products With Query Params    ${CATEGORY_COFFEE}    5
    Status Should Be    200    ${response}
    ${json}=    Set Variable    ${response.json()}
    Should Not Be Empty    ${json}
    Log    ${json}
    FOR    ${product}    IN    @{json}
        Should Be Equal    ${product}[category]    ${CATEGORY_COFFEE}
        Should Not Be Empty    ${product}[name]
    END

Create New Cart Successfully
    [Documentation]    Verifies that a new cart can be created successfully.
    [Tags]    api    cart    smoke    positive
    ${response}=    Create New Cart
    Status Should Be    201    ${response}
    Log    ${response.json()}
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    cartId
    ${cart_id}=    Set Variable    ${json['cartId']}
    Set Suite Variable    ${CART_ID}    ${cart_id}

Get Cart Successfully
    [Documentation]    Verifies that cart can be retrieved by ID.
    [Tags]    api    cart    positive
    ${response}=    Get Cart    ${CART_ID}
    Status Should Be    200    ${response}
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    items
    Dictionary Should Contain Key    ${json}    created
    Should Be Empty    ${json['items']}
    Should Not Be Empty    ${json['created']}

Add Item To Cart Successfully
    [Documentation]    Verifies that an item can be added to cart successfully.
    [Tags]    api    cart    positive
    ${cart_id}=    Create Cart And Return Cart Id
    ${response}=    Add Item To Cart    ${cart_id}    ${VALID_PRODUCT_ID}
    Status Should Be    201    ${response}
    Log    ${response.json()}
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    created
    Dictionary Should Contain Key    ${json}    itemId
    Should Be Equal    ${json['created']}    ${True}
    Should Be True    ${json['itemId']} > 0

Get Cart With Added Item Successfully
    [Documentation]    Verifies that cart contains items after adding a product.
    [Tags]    api    cart    positive
    ${cart_id}=    Create Cart And Return Cart Id
    ${add_response}=    Add Item To Cart    ${cart_id}    ${VALID_PRODUCT_ID}
    Status Should Be    201    ${add_response}
    ${response}=    Get Cart    ${cart_id}
    Status Should Be    200    ${response}
    Log    ${response.json()}
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    items
    Dictionary Should Contain Key    ${json}    created
    Should Not Be Empty    ${json['items']}
    ${first_item}=    Set Variable    ${json['items'][0]}
    Dictionary Should Contain Key    ${first_item}    productId
    Dictionary Should Contain Key    ${first_item}    id
    Dictionary Should Contain Key    ${first_item}    quantity
    Should Be Equal As Integers    ${first_item['productId']}    ${VALID_PRODUCT_ID}
    Should Be Equal As Integers    ${first_item['quantity']}    1