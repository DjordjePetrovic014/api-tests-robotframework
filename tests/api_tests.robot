*** Settings ***
Resource    ../resources/keywords/api_keywords.resource

*** Test Cases ***
Get All Products Successfully
    [Documentation]    Verifies that all products can be retrieved successfully.
    [Tags]    api    products    smoke    positive
    ${response}=    Get All Products
    Status Should Be    200    ${response}
    Log    ${response.json()}
    Should Not Be Empty    ${response.json()}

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