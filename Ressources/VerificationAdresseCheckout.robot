*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Resource    ../Ressources/EnregistrementUtilisateur.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Ajout d'un produit au panier
    mouse over    ${INPUT_TEXT_ADD1}
    scroll element into view    ${INPUT_TEXT_ADD1}
    Execute JavaScript    document.querySelectorAll("iframe[id^='aswift_']").forEach(e => e.style.display='none')
    Execute JavaScript    document.querySelector("a[data-product-id='1']").click()
    scroll element into view    ${INPUT_TEXT_ADD1}
    wait until element is visible     ${INPUT_TEXT_ADD1}
    Execute JavaScript
    ...    document.querySelectorAll("iframe[id^='aswift_'], iframe[id^='google_ads']").forEach(e => e.remove())
    Run Keyword And Ignore Error     Click Element    ${INPUT_TEXT_ADD1}
    Run Keyword And Ignore Error     Execute JavaScript    document.querySelector("a[data-product-id='a[data-product-id='1']']").click()
     #Clique bouton cart
    wait until element is visible    ${INPUT_VISIBILITY_COUNT}
    log    l'utilisateur est bien connecté
     Execute JavaScript
    ...    document.querySelectorAll("iframe[id^='aswift_'], iframe[id^='google_ads']").forEach(e => e.remove())
   Run Keywords
    ...    Page Should Contain Element    xpath=//a[@href="/view_cart"]    AND
    ...    Element Should Contain         xpath=//a[@href="/view_cart"]    Cart
    #Affichage panier
    wait until page contains element    ${INPUT_TEXT_VIEW_CART}
    Wait Until Element Is Visible    xpath=//div[@id='cartModal']//a[@href='/view_cart']    10s
    Scroll Element Into View         xpath=//div[@id='cartModal']//a[@href='/view_cart']
    Click Element                    xpath=//div[@id='cartModal']//a[@href='/view_cart']
    sleep    2s
    click element    ${INPUT_TEXT_CHECK}
     #Vérification de l'affichage des données
    element text should be  ${INPUT_ADRS_A_VERIF}   ${Company}
    log     L'adresse est correcte
     #Suppression COUNT
    wait until element is visible    //a[@href='/delete_account']
    click element    //a[@href='/delete_account']