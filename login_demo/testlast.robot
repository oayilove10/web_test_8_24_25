*** Settings ***
Library  BuiltIn
Library  Collections
Resource    ${CURDIR}/../Keywords/demo_qa_keywords.resource
Resource    ${CURDIR}/../Repositories/demo_qa__repo.resource
Suite Setup    Open Web Browser

*** Variables ***
txt_full_name
Password
Textarea

*** Test Cases ***
Test
    [Tags]    t1
    Go To     https://www.selenium.dev/selenium/web/web-form.html    wait_until=load
    Input Text    xpath=${Text_input}    txt=Hello Robot
    Take Screenshot    fullPage=True
    Input Text    xpath=${Password}    txt=MySecret1234
    Take Screenshot    fullPage=True
    Input Text    xpath=${Textarea}     txt= This is a test textarea inpput
    Take Screenshot   fullPage=True

test1    
    [Tags]    t2
    Wait For Elements State     xpath=${Disable input}    Disabled     timeout=5
    Take Screenshot   fullPage=True


test2
    [Tags]    t3
    Wait For Elements State    xpath=${Readonly input}    readonly    timeout=5

    Take Screenshot    filename=True