*** Settings ***
Library  AppiumLibrary
Variables   ../ENV.py
Variables   ../pages/homePage.py
Variables   ../data/config.py


*** Keywords ***
Navigate To Search Bars
    Tap Controls Menu
    Verify Section Controls Page

Tap Controls Menu
    ${arrowBtnSectionControls}=    Get Webelements    ${arrowBtnSection}
    Wait Until Element Is Visible    ${arrowBtnSectionControls[0]}
    Click Element    ${arrowBtnSectionControls[0]}

Verify Section Controls Page
    Page Should Contain Element     ${buttonsMenuLabel}
    Wait Until Element Is Visible   ${iconBtnMenu}
    Wait Until Element Is Visible   ${arrowButtonMenu}
    Page Should Contain Element     ${pageControlsMenuLabel}
    Wait Until Element Is Visible   ${iconPageControlsMenu}
    Wait Until Element Is Visible   ${arrowPageControlsMenu}
    Page Should Contain Element     ${searchBarMenuLabel}
    Wait Until Element Is Visible   ${iconSearchBarMenu}
    Wait Until Element Is Visible   ${arrowSearchBarMenu}
    Page Should Contain Element     ${segmentControlsMenu}
    Page Should Contain Element     ${slidersMenu}
    Page Should Contain Element     ${switchesMenu}
    Page Should Contain Element     ${textFieldsMenu}
    Page Should Contain Element     ${steppersMenu}
    Capture Page Screenshot     

Tap Default Search Bar
    Click Element   ${arrowSearchBarMenu}
    Sleep   2
    Wait Until Element Is Visible   ${defaultSearchBarMenuLabel}
    Wait Until Element Is Visible   ${customSearchBarMenuLabel}
    Click Element   ${defaultSearchBarMenuLabel}
    Sleep   2
    Wait Until Element Is Visible   ${titleHeaderSearchBarPage}
    Capture Page Screenshot

Input Text Into Default Search Bar
    [Arguments]     ${inputTextSearch}
    Wait Until Element Is Visible   ${iconSearchPage}
    Wait Until Element Is Visible   ${textFieldSearchBarPage}
    Wait Until Element Is Visible   ${cancelBtnSearchBarPage}
    Click Element   ${iconSearchPage}
    Input Text  ${textFieldSearchBarPage}   ${inputTextSearch}
    Click Element   ${searchBtnSearchBarPage}
    Sleep   2
    Capture Page Screenshot

Verify Text Search Bar
    [Arguments]    ${expected}
    ${value}=   Get Text    ${textFieldSearchBarPage}
    Should Be Equal    ${value}    ${expected}

Tap Clear Button On Search Bar
    Wait Until Element Is Visible    ${clearTextSearchBarPage}    5
    Click Element    ${clearTextSearchBarPage}
    Wait Until Element Is Visible   ${cancelBtnSearchBarPage}
    Click Element   ${cancelBtnSearchBarPage}
    Sleep   2
    Capture Page Screenshot
    Verify Search Bar Should Be Empty

Verify Search Bar Should Be Empty
    ${value}=    Get Text    ${textFieldSearchBarPage}
    Should Be Empty    ${value}