*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Recherche Produit
    [Arguments]    ${Produit_Chercher}
    location should be    https://automationexercise.com/products
    wait until element is visible    ${INPUT_RECHERCHE}
    INPUT TEXT    ${INPUT_RECHERCHE}   ${Produit_Chercher}
    click button    ${INPUT_BOUTON_RECHERCHE}
    #Vérifier les produits afficher
    location should be    https://automationexercise.com/products?search=${Produit_Chercher}
    wait until element is visible    ${INPUT_PRODUCTS_RECHERCHER}
    sleep    2s
    #Verifcation de l'affichage
    location should be    https://automationexercise.com/products?search=${Produit_Chercher}
    Wait Until Page Contains Element    ${INPUT_CADRE_PRODUIT}
    ${products}=    Get WebElements    ${INPUT_CADRE_PRODUIT}
     FOR    ${product}    IN    @{products}
        ${text}=    Get Text    ${product}
        Should Contain    ${text}    ${Produit_Chercher}
    END
    log     les produits sont bien conformes










