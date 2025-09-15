*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Resource    ../Ressources/EnregistrementUtilisateur.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Suppression d'un produit du panier
    location should be    https://automationexercise.com/products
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

    wait until page contains element    ${INPUT_TEXT_VIEW_CART}
    Wait Until Element Is Visible    xpath=//div[@id='cartModal']//a[@href='/view_cart']    10s
    Scroll Element Into View         xpath=//div[@id='cartModal']//a[@href='/view_cart']
    Click Element                    xpath=//div[@id='cartModal']//a[@href='/view_cart']
    location should be    https://automationexercise.com/view_cart
    Click Element    xpath=//a[@class='cart_quantity_delete' and @data-product-id='1']

    log    le produit est supprimé
    #verif la suppression

    # Attendre que le produit disparaisse
    Wait Until Page Does Not Contain Element    xpath=//tr[@id='product-1']    timeout=10s
    log    le produit n'appartient plus au panier
    # Vérifier qu'il ne reste plus que 2 produits dans le panier
   # ${products}=    Get WebElements    xpath=//tbody/tr[starts-with(@id,'product-')]
    #Length Should Be    ${products}     2