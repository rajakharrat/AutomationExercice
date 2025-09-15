*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***

Vérifier Liste Produits Visible
    wait until element is visible    ${INPUT_PRODUIT}
    CLICK ELEMENT   ${INPUT_PRODUIT}
    wait until element is visible    ${INPUT_ASSERT_PRODUCTS}
    log     je suis dans la page de listing produits
    Wait Until Page Contains Element    ${INPUT_LIST_PRODUCTS}
    ${produits}=    Get WebElements    ${INPUT_LIST_PRODUCTS}
   # length should be    Greater than    ${produits}    0
    Log    La liste des produits s'affiche
    sleep    2s

Pointer le premier element de la liste
    #Selectionner le premier element
    wait until element is visible    ${INPUT_FIRST_PRODUCT}
    Wait Until Element Is Enabled    ${INPUT_FIRST_PRODUCT}
    Wait Until Page Contains Element    xpath=//iframe[contains(@id,'aswift_')]

    Scroll Element Into View     ${INPUT_FIRST_PRODUCT}
    Execute JavaScript    document.getElementById('aswift_3').style.display='none';
   # click element    ${INPUT_FIRST_PRODUCT}
    #Verifier le detail du produit
    location should be      https://automationexercise.com/product_details/1
    wait until element is visible    ${INPUT_NAME_PRODUCTS}
    wait until element is visible    ${INPUT_CATEGORY_PRODUCTS}
    wait until element is visible    ${INPUT_PRICE_PRODUCTS}
    wait until element is visible    ${INPUT_AVAIBILITY_PRODUCTS}
    wait until element is visible    ${INPUT_CONDITION_PRODUCTS}
    wait until element is visible    ${INPUT_BRAND_PRODUCTS}





