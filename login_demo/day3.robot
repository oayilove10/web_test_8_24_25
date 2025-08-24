*** Settings ***
Library  BuiltIn
Library  Collections
Resource    ${CURDIR}/../Keywords/demo_qa_keywords.resource
Resource    ${CURDIR}/../Repositories/demo_qa__repo.resource
Suite Setup    Open Web Browser


*** Test Cases ***
TC1 TEXT BOX
    Go To     https://demoqa.com/text-box     wait_until=load
    Input Text    xpath=${txt_full_name}    txt=Tong
    Input Text    xpath=${txt_email}    txt=Wktong1459@gmail.com
    Input Text With Options    xpath=${txt_address}    txt=ตึกจ้าตึก  delay=0.2s
    Input Text With Options    xpath=${txt_permanent_address}    txt=ชั้น16  delay=0.2s
    Take Screenshot    fullPage=True    
    Take Screenshot    selector=${txt_address}

TC2 Check Box    
    [Tags]     tc2
    Go To    https://demoqa.com/checkbox    wait_until=load
    #Click    //span[taxt()="Desktop"]
    #Click    //span[taxt()="Downloads"]

    Check Checkbox With Name  Downloads
    Check Checkbox With Name  Desktop
    Take Screenshot     fullPage=True

TC3 Radio    
    [Tags]    tc3
    Go To    https://demoqa.com/radio-button  wait_until=load
    Check Checkbox    //lable[@for="noRadio"]
    Take Screenshot     filename=True

TC4 Button
    [Tags]    tc4
    Go To    https://demoqa.com/buttons     wait_until=load
    Check With Option    id=doubleClickBtn    click
    Click    id=rightClickBtn right
    Take Screenshot     filename=True 
TC5 lINK
    [Tags]    tc5
    Go To    https://demoqa.com/links     wait_until=load
    Click    id=simpleLink
    Sleep    2s
    ${tabs}   Get Page Ids  
    Switch Page    ${tabs}
TC6 UPLOAD File
    [Tags]    tc6
    Go To    https://demoqa.com/upload-download    wait_until=load
    Upload File By Selector     id=uploadFile    path=data1.yaml    #path=${CURDIR}/../config
TC7_Date picker
    [Tags]   tc7
    Go To    https://demoqa.com/date-picker     wait_until=load
    Click    id=datePickerMonthYearInput
    Select Options By    //select[@class="react-datepicker__month-select"]    value    6
    Select Options By    //select[@class="react-datepicker__year-select"]     text    1993
    Click    //div[contains(@aria-label, 'July') and text()="30"]
    Get Text    id=datePickerMonthYearInput    ==   07/30/1993
#${value}    Get Text id=datePickerMonthYearInput 
Should Be Equal ${Value}    
    Take Screenshot

TC8_Slider
    [Tags]    tc8
    # Slider
    Go To     https://demoqa.com/slider    wait_until=load
    ${box}           Get Bounding Box    input[type="range"]
    ${width}         Set Variable        ${box['width']}

    # ลาก slider กลับไปซ้ายสุดก่อน (reset) 
    Drag And Drop Relative To       input[type="range"]    -${width}    0    steps=100
    Take Screenshot

    # ลากไปยังกึ่งกลาง
    Drag And Drop Relative To    css=input[type="range"]    ${width}    0    steps=100
    Take Screenshot    