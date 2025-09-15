*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Verification qte Produit dans panier
    [Arguments]    ${QTE}
    wait until element is visible     xpath=//a[normalize-space()='View Product']
    scroll element into view    xpath=//a[normalize-space()='View Product']
    Execute JavaScript
    ...    document.querySelectorAll("iframe[id^='aswift_'], iframe[id^='google_ads']").forEach(e => e.remove())
    Run Keyword And Ignore Error     Click Element    xpath=//a[normalize-space()='View Product']
    Run Keyword And Ignore Error     Execute JavaScript    document.querySelector("a[href='/product_details/8']").click()
    ${buttons}=    Get WebElements    xpath=//a[normalize-space()='View Product']
   # Execute JavaScript    arguments[0].click()${buttons}[0]
    wait until element is visible    //div[@class='product-information']
    log    les details sont bien affichés
    input text    ${INPUT_QTE}  ${QTE}
    click button    ${INPUT_ADD_CART}
    #Clique bouton view card
    wait until page contains element    ${INPUT_TEXT_VIEW_CART}
    Wait Until Element Is Visible    xpath=//div[@id='cartModal']//a[@href='/view_cart']    10s
    Scroll Element Into View         xpath=//div[@id='cartModal']//a[@href='/view_cart']
    Click Element                    xpath=//div[@id='cartModal']//a[@href='/view_cart']
    #Verif qte
    ${qty}=    Get Text    xpath=//button[@class='disabled']
    Should Be Equal As Integers    ${qty}    ${QTE}
    log     la quantité est bien la même

