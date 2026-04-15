*** Settings ***
Library    RequestsLibrary
Resource   ../../variables/api_variables.resource

*** Keywords ***
Create Grocery API Session
    ${headers}=    Create Dictionary
    ...    Accept=application/json
    ...    Content-Type=application/json
    Create Session    ${SESSION_ALIAS}    ${BASE_URL}    headers=${headers}