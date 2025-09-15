*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Suppression produit du panier

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/AffichageProduit.robot
Resource    ../Ressources/SuppressionProduit.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Register before Checkout
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    AffichageProduit.Vérifier Liste Produits Visible
    SuppressionProduit.Suppression d'un produit du panier
