*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Ajout Review d'un produit
    [Arguments]
    #Bouton View product
    wait until element is visible     xpath=//a[normalize-space()='View Product']
    scroll element into view    xpath=//a[normalize-space()='View Product']
    Execute JavaScript
    ...    document.querySelectorAll("iframe[id^='aswift_'], iframe[id^='google_ads']").forEach(e => e.remove())
    Run Keyword And Ignore Error     Click Element    xpath=//a[normalize-space()='View Product']
    Run Keyword And Ignore Error     Execute JavaScript    document.querySelector("a[href='/product_details/8']").click()
    ${buttons}=    Get WebElements    xpath=//a[normalize-space()='View Product']
    #Remplir les inputs de review
    input text    ${INPUT_NAME_REVIEW}        ${NAME}
    input text    ${INPUT_EMAIL_REVIEW}        ${EMAIL}
    input text    ${INPUT_REVIEW}      ${MESSAGE_CONTACT}
    sleep    2s
    Run Keywords
    Page Should Contain Element    ${INPUT_BUTTON_REVIEW}   AND
    click button    ${INPUT_BUTTON_REVIEW}
    Page Should Contain     Thank you for your review.



