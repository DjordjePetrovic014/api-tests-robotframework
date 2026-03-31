*** Settings ***
Library    RequestsLibrary
Resource   ../../variables/api_variables.resource

*** Keywords ***
Create Grocery API Session
    [Documentation]    Creates API session for Simple Grocery Store API.
    Create Session    ${SESSION_ALIAS}    ${BASE_URL}