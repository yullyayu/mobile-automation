*** Settings ***
Library  AppiumLibrary
Variables   ../ENV.py
Variables   ../pages/homePage.py


*** Keywords ***
Apps Setup
    Sleep   5
    Open Application   ${REMOTE_URL}    platformName=${PLATFORM_NAME}   platformVersion=${PLATFORM_VERSION}    deviceName=${DEVICE_NAME}    app=${CURDIR}${APP}  useNewWDA=false     autoAcceptAlerts=true    fullReset=true   noReset=false     resetOnSessionStartOnly=true     userPrebuiltWDA=true     newCommandTimeout=200    automationName=XCUITest     waitForQuiescence=false     shouldWaitForQuiescence=false
    # Open Application    ${REMOTE_URL}   platformName=${PLATFORM_NAME}   platformVersion=${PLATFORM_VERSION}     deviceName=${DEVICE_NAME}   app=${CURDIR}${APP}     useNewWDA=false     autoAcceptAlerts=false  fullReset=true     noReset=false   resetOnSessionStartOnly=true    userPrebuiltWDA=true    newCommandTimeout=200   automationName=XCUITest     wdaLocalPort=${wdaLocalPort}    waitForQuiescence=true     shouldWaitForQuiescence=true

Close Appium Server
    Run Keyword And Ignore Error  Close All Applications
    Terminate All Processes   kill=True
    Sleep   5

Verify Home Page
    Wait Until Element Is Visible   ${textHeaderHomePage}
    Wait Until Element Is Visible   ${backBtn}
    Capture Page Screenshot
    Click Element   ${backBtn}
    Sleep   5
    Capture Page Screenshot

Verify Main Categories
    Page Should Contain Element    ${sectionControlsLabel}
    Wait Until Element Is Visible   ${iconSectionControls}
    Wait Until Element Is Visible   ${arrowBtnSection}
    Page Should Contain Element    ${sectionViewsLabel}
    Wait Until Element Is Visible   ${iconSectionViews}
    Page Should Contain Element    ${sectionPickersLabel}
    Wait Until Element Is Visible   ${iconSectionPickersLabel}
    Capture Page Screenshot