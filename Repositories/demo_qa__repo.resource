
*** Variables ***
# === List prefix name of xpath ===
# Lable             lbl
# DropDownList      ddl
# TextBox           txt
# Table             tbl
# DateTimePicker    dtp
# Button            btn
# List              lst
# RadioButton       rdo
# Toggle (switch)   tgg
# MenuList          mnu
# CheckBox          cbx
# TabPage           tab
# Panel             pnl
# Image             img
# ProgressBar       prg
# Icon              icn
# PlaceHolder       phd
${txt_full_name}    id=userName
${txt_email}        id=userEmail
${txt_address}      id=currentAddress
${txt_permanent_address}    id=permanentAddress

========================================================
${Text_input}  id=my-text-id
${Password}    //input[@type="password"]
${Textarea}    //textarea[@class="form-control"]
${Disable input}  //input[@placeholder='Disabled input']
${Readonly input}     //input[@name='my-readonly']
${Dropdown select}    //select[@class="form-select"]
${Dropdown datalist}   //select[@class="form-select"]
${File input}
${Checked Checkbox}
${Default checkbox}
${Check radio}
${Color picker} 
${Date picker}
