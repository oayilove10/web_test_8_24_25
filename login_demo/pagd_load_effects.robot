*** Settings ***
Library    Browser

*** Variables ***
${url}        https://tympanus.net/Development/PageLoadingEffects/index6.html
${Browser}    chromium


*** Keywords ***
Open Web Browser
    Set Browser Timeout    30s
    New Browser   ${Browser}    headless=False    
    New Context   viewport={"width": 1200, "height": 768 }    ignoreHTTPSErrors=True
    New Page      ${url}

For Loop Click Effects
    FOR    ${i}    IN RANGE    1    14
        Click      //a[contains(@href, 'index')][${i}]
        Click      //a[text()="Show Page Loader"]  
        Wait For Elements State    selector=//a[text()="Go back"]    state=visible    
        ...    timeout=15s    message=ฉันไม่ปุ่ม Go back
        Click      //a[text()="Go back"] 
    END

For IN Loop Click Effects
    [Arguments]    @{effects}
    FOR    ${value}    IN    @{effects}
        Click      //a[text()=${effects}]
        Click      //a[text()="Show Page Loader"]  
        Wait For Elements State    selector=//a[text()="Go back"]    state=visible      timeout=15s    message=ฉันไม่ปุ่ม Go back
        Click      //a[text()="Go back"] 
    END


*** Test Cases ***
TC1
    [Tags]    tc1
    Open Web Browser    
    Wait For Elements State    //a[text()="Wave"]    visible    315s
    Click         //a[text()="Wave"]
    Click     //a[text()="Show Page Loader"]
    Click     //a[text()="Go back"]

TC2
    [Tags]    tc2
    @{colors}    Create List    Red    Green    Blue    Yellow
    FOR    ${value}    IN    @{colors}
        IF    '${value}' == 'Blue'
            BREAK
        END
        Log    Color: ${value}    console=True
    END

TC3
    [Tags]    tc3
    @{colors}    Create List    Red    Greed    Blue    Yellow
    FOR    ${i}    ${value}    IN ENUMERATE   @{colors}
        Log    Color ${i + 1} : ${value}    console=True
    END

TC4
    [Tags]    tc4
    FOR    ${i}    IN RANGE    -11    -1
        Log    รอบที่: ${i}    console=True
    END

TC5
    [Tags]    tc5
    @{list}    Create List    1    2    3    4
    @{colors}    Create List    Red    Green    Blue    Yellow
    FOR    ${var_list}     ${var_colors}    IN ZIP    ${list}    ${colors}
        Log        ${var_list} : ${var_colors}    console=True
    END
TC6    
    [Tags] tc6
    WHILE    
    
        Log     user: วสันต์    console=True
    END
Test   
    [Tags]     Test1

    @{sudents}    Create List    มานี     ปีติ      ชูใจ  
    FOR    ${value}    IN    @{sudents}
        
        Log    ฉันชื่อ$: ${value}    console=True
        END
    
Test    
    [Tags]     Test2
     
    FOR    ${i}    IN RANGE    1    11
        Log    number: ${i}    console=True
    END

Test    
    [Tags]    Test5
    Open Web Browser
    For Loop Click Effects
    #For IN Loop Click Effects    Wave    Circle     Origami
    
    


#Test    
   # [Tags]     Test6



