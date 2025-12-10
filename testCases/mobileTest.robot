*** Settings ***
Resource       ../resources/keywordBase.robot
Resource       ../resources/keywordSearchBar.robot
Test Setup  Apps Setup
Test Teardown    Close All Applications

*** Test Cases ***
Verify Main Categories On The Home Screen
    [Tags]  test1
    Verify Home Page
    Verify Main Categories

User Can Type Text In Default Search Bar
    [Documentation]    Validate user can type text in Default Search Bar
    [Tags]  test2
    Verify Home Page
    Verify Main Categories
    Navigate To Search Bars
    Tap Default Search Bar
    Input Text Into Default Search Bar      ${dataTest1}
    Verify Text Search Bar      ${dataTest1}

User Clears The Default Search Bar Text
    [Tags]  test3
    Verify Home Page
    Verify Main Categories
    Navigate To Search Bars
    Tap Default Search Bar
    Input Text Into Default Search Bar      ${dataTest1}
    Tap Clear Button On Search Bar