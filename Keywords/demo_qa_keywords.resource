*** Settings ***
Library    BuiltIn 
Library    Collections
Library    Browser
Resource   ${CURDIR}/../Variable/demo_qa_variables.resource

*** Keywords ***
Open Web Browser
    New Browser    ${browser}    headless=False
    New Context    viewport={"width":1200 , "height": 768}  ignoreHTTPSErrors=True
    # New Page    url=${url}
    New Page    ${url2}

Input Text
    [Arguments]   ${xpath}    ${txt} 
    Fill Text    ${xpath}    ${txt} 

Input Text With Options
    [Arguments]    ${xpath}    ${txt}    ${delay}    ${clear}=True
    Type Text    ${xpath}    ${txt}     ${delay}    ${clear}
Check Checkbox With Name    ${name}
    Check Checkbox    //span[taxt()="${name}"]