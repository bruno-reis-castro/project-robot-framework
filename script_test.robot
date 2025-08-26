*** Settings ***
Documentation  Creating an automated workflow using Robot Framework.

Library        Browser
Library        FakerLibrary
Library        String
Library        Collections
Library    Dialogs

*** Variables ***
${BROWSER}        chromium
${HEADLESS}      false
${SCREEN_WIDTH}    1920
${SCREEN_HEIGHT}   1080
${USERNAME}
${PASSWORD}
${BASE_URL}     https://opensource-demo.orangehrmlive.com/web/index.php/auth/login

*** Test Cases ***
Add new user
    [Documentation]    Perform login and add a new user.
    Open Browser To Login Page
    Input Credentials And Submit
    Generate faker credentials
    Access the Admin/User Management section
    Add new user
    Check user exists

Edit user
    [Documentation]    Perform login and add a new user. Then edit the user.
    Open Browser To Login Page
    Input Credentials And Submit
    Generate faker credentials
    Access the Admin/User Management section
    Add new user
    Edit user
    Check user exists

Delete user
    [Documentation]     Perform login and add a new user. Then delete the user.
    Open Browser To Login Page
    Input Credentials And Submit
    Generate faker credentials
    Access the Admin/User Management section
    Add new user
    Delete user   
    Check user deleted 


*** Keywords ***
Open Browser To Login Page
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': ${SCREEN_WIDTH}, 'height': ${SCREEN_HEIGHT}}
    New Page       ${BASE_URL}
    Wait For Elements State    css=input[name="username"]    visible    timeout=10s


Input Credentials And Submit
    #This credentials are fixed as per the platform documentation.
    Fill Text    css=input[name="username"]    Admin
    Fill Text    css=input[name="password"]    admin123
    Click    css=button[type="submit"]

Generate faker credentials
    #Keywords to generate random username and password
    # Using String library to generate a random string for username and set it to have 5 characters.
    ${USERNAME}=    Generate Random String    5
    Set Test Variable    ${USERNAME} 
    # Using FakerLibrary to generate a password with 8 characters, including digits, upper and lower case letters and no special characters.
    ${PASSWORD}=    FakerLibrary.Password    8    digits=True    upper_case=True    lower_case=True    special_chars=False
    Set Test Variable    ${PASSWORD}

Access the Admin/User Management section
    Wait For Elements State    css=a[href="/web/index.php/admin/viewAdminModule"]    visible    timeout=10s
    Click    css=a[href="/web/index.php/admin/viewAdminModule"]

Add new user
    #wait for the Add button to be visible and click it to open the user creation form.   
    Wait For Elements State    css=button:has-text("Add")    visible    timeout=10s
    Click    css=button:has-text("Add")
    
    #wait for the user creation form to be visible and fill/select the fields.
    Wait For Elements State    css=div.oxd-input-group:has(label:has-text("User Role")) div.oxd-select-text-input    visible    timeout=10s
    Click    css=div.oxd-input-group:has(label:has-text("User Role")) div.oxd-select-text-input
    Wait For Elements State    css=div[role="option"]:has-text("Admin")    visible    timeout=10s
    Click    css=div[role="option"]:has-text("Admin")
    #Selecting Employee Name with autocomplete. Filling the input with "a" and selecting the first option that appears.
    Fill Text    css=input[placeholder="Type for hints..."]    a

    #TODO: Investigate why sometimes the wait for element state does not work here.
    #Wait For Elements State    css=div[role="option"]    visible    timeout=5s -> NOT WORKING
    Sleep    2s    #Sleep added to avoid issues with the next step not finding the element. It is not ideal.

    #Wait For Elements State    css=div[role="option"]    visible    timeout=15s
    Click    css=div[role="option"]:nth-child(1)

    Click    css=div.oxd-input-group:has(label:has-text("Status")) div.oxd-select-text-input
    Wait For Elements State    css=div[role="option"]:has-text("Enabled")    visible    timeout=10s
    Click    css=div[role="option"]:has-text("Enabled")

    
    Fill Text    css=div.oxd-input-group:has(label:has-text("Username")) input.oxd-input    ${USERNAME}
    #Fill password and confirm password fields using the same generated password
    ${password_fields}=    Get Elements    css=div.oxd-input-group:has(label:has-text("Password")) input.oxd-input
    Fill Text    ${password_fields}[0]    ${PASSWORD}
    Fill Text    ${password_fields}[1]    ${PASSWORD}
    Click    css=button[type="submit"]
    
    #Check if message indicating successful user creation appears   
    Wait For Elements State    css=div.oxd-toast-content    visible    timeout=10s
    ${mensagem}=    Get Text    css=div.oxd-toast-content
    Should Contain    ${mensagem}    Successfully Saved

Edit user
    #wait for the search button to be visible, fill the username field and click search.
    Wait For Elements State    css=button:has-text("Search")    visible    timeout=10s
    Fill Text    css=div.oxd-input-group:has(label:has-text("Username")) input.oxd-input    ${USERNAME}
    Click    css=button:has-text("Search")
    
    #wait for the results table to be visible and click the edit icon for the created user.
    Wait For Elements State    css=div.oxd-table    visible    timeout=10s
    Click    css=div.oxd-table-row:has(div:has-text("${USERNAME}")) i.oxd-icon.bi-pencil-fill
    #TODO: Investigate why sometimes the wait for element state does not work here.
    Sleep    2s    #Sleep added to avoid issues with the next step not finding the element. It is not ideal. 
    
    #Edit and update the username to a new value
    ${USERNAME}=    Set Variable    ${USERNAME}_edited
    Set Test Variable    ${USERNAME}
    
    Fill Text   css=div.oxd-input-group:has(label:has-text("Username")) input.oxd-input     ${USERNAME}
    Click    css=button:has-text("Save")
    
    #Check if message indicating successful update appears
    Wait For Elements State    css=div.oxd-toast-content    visible    timeout=10s
    ${mensagem}=    Get Text    css=div.oxd-toast-content
    Should Contain    ${mensagem}    Successfully Updated

Delete user
    #wait for the search button to be visible, fill the username field and click search.
    Wait For Elements State    css=button:has-text("Search")    visible    timeout=10s
    Fill Text    css=div.oxd-input-group:has(label:has-text("Username")) input.oxd-input    ${USERNAME}
    Click    css=button:has-text("Search")
    
    #wait for the results table to be visible and click the delete icon for the created user.
    Wait For Elements State    css=div.oxd-table    visible    timeout=10s
    Click    css=div.oxd-table-row:has(div:has-text("${USERNAME}")) i.oxd-icon.bi-trash
    
    #Confirm the deletion in the dialog message.
    Wait For Elements State    css=div.oxd-sheet    visible    timeout=10s
    Click    css=button:has-text("Yes, Delete")
    
    #Check if message indicating deletion success appears.
    Wait For Elements State    css=div.oxd-toast-content    visible    timeout=10s
    ${mensagem}=    Get Text    css=div.oxd-toast-content
    Should Contain    ${mensagem}    Successfully Deleted

Check user exists
    #wait for the search button to be visible, fill the username field and click search.
    Wait For Elements State    css=button:has-text("Search")    visible    timeout=10s
    Fill Text    css=div.oxd-input-group:has(label:has-text("Username")) input.oxd-input    ${USERNAME}
    Click    css=button:has-text("Search")
    
    #wait for the results table to be visible and get all rows.
    Wait For Elements State    css=div.oxd-table-row >> nth=0    visible    timeout=10s
    ${rows}=    Get Elements    css=div.oxd-table-body div.oxd-table-row

    #Step to filter visible rows, initially it was returning more rows than expected because of hidden rows.
    ${visible_rows}=    Create List
    FOR    ${row}    IN    @{rows}
        ${states}=    Get Element States    ${row}
        Run Keyword If    'visible' in ${states}    Append To List    ${visible_rows}    ${row}
    END
    
    #check if only one row with the created user is displayed and if it contains the expected username.
    Should Be Equal As Integers    ${visible_rows.__len__()}    1
    ${row_text}=    Get Text    ${visible_rows}[0]
    Should Contain    ${row_text}    ${USERNAME}

Check user deleted
    #wait for the search button to be visible, fill the username field and click search.
    Wait For Elements State    css=button:has-text("Search")    visible    timeout=10s
    Fill Text    css=div.oxd-input-group:has(label:has-text("Username")) input.oxd-input    ${USERNAME}
    Click    css=button:has-text("Search")
    
    #wait for the results table to be visible and get all rows.
    Wait For Elements State    css=div.oxd-table-row >> nth=0    visible    timeout=10s
    ${rows}=    Get Elements    css=div.oxd-table-body div.oxd-table-row
 
    #Step to filter visible rows, initially it was returning more rows than expected because of hidden rows.
    ${visible_rows}=    Create List
    FOR    ${row}    IN    @{rows}
        ${states}=    Get Element States    ${row}
        Run Keyword If    'visible' in ${states}    Append To List    ${visible_rows}    ${row}
    END
    
    #check if no rows are displayed after deletion.
    Should Be Equal As Integers    ${visible_rows.__len__()}    0
