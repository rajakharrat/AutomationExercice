*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Recherche produit

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/AffichageProduit.robot
Resource    ../Ressources/RechercheProduit.robot
Resource    ../Ressources/RechercheProduitVerifCart.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Rechercher un produit
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    AffichageProduit.Vérifier Liste Produits Visible
    RechercheProduit.Recherche Produit    ${Produit_Chercher}
    RechercheProduitVerifCart.Ajout produit recherché au panier
    RechercheProduitVerifCart.Verification panier


