*** Settings ***
Library  BuiltIn
Library  Collections
*** Test Cases ***
Simple IF
    ${random_number}    Evaluate    random.randint(0, 10)
    IF    ${random_number}>5
        Log    ได้ค่า 5     console=True
    END
    IF    ${random_number}==8    Log    ได้ค่า 5    console=True

IF ELSE

    [Tags]    if2
        ${random_number}    Evaluate    random.randint(0, 10)
    IF     ${random_number}>=5
        Log  คุณผ่าน!!     console=True    
    ELSE
        Log    คุณไม่ผ่าน    console=True
    END

IF ELSE IF ELSE
    [Tags]    if3
    ${random_letters}    Evaluate    random.choice(['A', 'B', 'C', 'D', 'E'])
    Log    >>>> ${random_letters}    console=True
    IF    '${random_letters}' == 'A'
        Log    เก่งมากจากได้ A    console=True
    ELSE IF    '${random_letters}' == 'B'
        Log    เก่งมากนะแต่ได้ B    console=True
    ELSE
        Log    คุณไม่ผ่าน!!    console=True
    END

Nested IF Example

    [Tags]     if4
    ${attendance}=    Set Variable     85
    ${score}=    Set Variable    45
    IF    ${attendance} >= 80

        IF    ${score} >= 80
        Log    ผ่านทั้งสองเงื่อนไข
        ELSE
            Log    ขาดคะแนน ไม่ผ่าน
            END  
    ELSE
        Log    ขาดเรียน ไม่เข้าเกณฑ์
    END
Pass If Score And Attendance OK
    [Tags]    if6
    ${score}=       Set Variable    50
    ${attendance}=  Set Variable    85
    IF    ${score} >= 60 and ${attendance} >= 80
        Log    ✅ ผ่านเกณฑ์ทั้งสอง
    ELSE
        Log    ❌ ไม่ผ่านเกณฑ์
    END
Check If No Error
    [Tags]    if7
    ${has_error}=    Set Variable    False
    IF    not ${has_error}
        Log    ✅ ทำงานสำเร็จ ไม่มีข้อผิดพลาด
    ELSE
        Log    ⚠️ พบข้อผิดพลาด
    END
Complex Condition Example
    [Tags]    if9
    ${is_member}=        Set Variable    True
    ${email_verified}=   Set Variable    False
    ${role}=             Set Variable    admin
    IF    (${is_member} and ${email_verified}) or '${role}' == 'admin'
        Log    ✅ เข้าระบบได้
    ELSE
        Log    ❌ ปฏิเสธการเข้าระบบ
    END

Check Grade Simple
    [Tags]     test1    
    ${score}=        Set Variable   50
    IF    ${score} >= 80
        Log    a
    ELSE
        Log    B
    END
Check Grade Simple
    [Tags]     test2   
    ${score}=        Set Variable   79
    IF    ${score} >= 80
        Log    a
    ELSE IF   ${score} >= 79
        Log    b
    ELSE IF   ${score} >= 69 
        Log    c
    ELSE IF   ${score} >= 59  
        Log    d
    ELSE IF   ${score} >= 49 
        Log    f
    END

Check Scholarship Eligibility
    [Arguments]    ${gpa}    ${income}
    IF    ${gpa} >= 3.5
        Log    GPA:${gpa} คุณผ่านเกณฑ์
        IF    ${income} >= 20000
            Log    ได้รับทุน 3000 บาท
        ELSE
            Log    ได้รับทุน 5000 บาท
        END
    ELSE
        Log    ไม่ได้รับทุน
    END
   
    
    
    
    