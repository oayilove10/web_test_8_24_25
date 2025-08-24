*** Settings ***
Library  BuiltIn
Library  Collections
Variables     ${CURDIR}/data.yaml

*** Variables ***
${firstname}     Kachain
${browser}     Chrome    
@{amanls}    Ant    Dog    Cat
&{profile}    firstname=Kachai    lastname=Anurit    nickname=Chain
${user}         {"name": "Alice", "age": 30, "roles": ["admin", "editor"]}
${USERNAME}   WASAN
${PASSWORD}   PASSWORD

*** Keywords ***
Log Message 
    Log    ${firstname}   console= True

Log Message With Argument
    [Arguments]    ${name}
    Log    Hi ${name}    console=True
log Message with Argument
    [Arguments]  ${Hello, Robot Framwork}
    Log    ${Hello, Robot Framwork}    console=True

Log Sum With Argument
    [Arguments]     ${a}     ${ex}  ${b}
    ${sum}  Evaluate  ${a}     ${ex}  ${b}
    Log     ผลรวม: ${sum}    console=True



    

*** Test Cases ***
TEST 1
    [Tags]     TEST1
    Log   USERNAME= ${USERNAME}    console=True
    Log   PASSWORD = ${PASSWORD}  console=True    

TC 1
    [Tags]    tc1
    [Documentation]    *Owner: Kachain*
    ...    _เทสเคสที่ 1 แสดงข้อมูล_
    ...    _1.เปิดเวป._

    Log    first name: ${\n} ${firstname}     console=True
    ${nickname}     Set Variable    Chain    
    Log    ${CURDIR}    console=True 
    Log    Run browser: ${browser}     console=True    
TC 2
    [Tags]    tc2
    Log    Animal: ${amanls}[1]    console=True
    @{colors}    Create List    red    yellow    green    
    Log    ${colors}[2]    console=True
    Append To List    ${colors}    blue
    Log    ${colors}    console=True
    
TC 3 
    [Tags]    tc3
    Log  profile ${profile}[nickname]    console=True
    log  profile ${profile.firstname}    console=True
    Log  Profile ${profile["nickname"]}     console=True
    
    ${user}    Create Dictionary    name=MJ     age=32
    Log  ${user.name}    console=True
TC 4
    [Tags]    tc4
    ${json_user}=       Evaluate    json.loads('${user}')    json
    Log      ${json_user["name"]}      console=yes 
    Log      ${json_user["age"]}      console=yes
    Log      ${json_user["roles"]}      console=yes
    Log      ${json_user["roles"][1]}      console=yes

TC 5
    [Tags]    tc5
    Log     ${value1}    console=True
    Log    ${list_value}    console=Ture
    Log    ${dict_var}    console=True


TC6 log Message
    [Tags]     TC6
    Log Message
    Log Message With Argument  name=Tong
    Log Message With Argument 
    Log Sum With Argument     a=80    ex=-    b=20
    Log Sum With Argument     a=20    ex=+    b=20
    Log Sum With Argument     a=5     ex=*    b=5

TC7 log Message 
    [Tags]     TC7
    Log    message
    Log Message With Argument    name= Hello, Robot Framwork

