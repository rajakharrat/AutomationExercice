*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Affichage marque produit

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/AffichageProduit.robot
Resource    ../Ressources/AffichageBrandsProduits.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Verification de la catégorie produit
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    AffichageProduit.Vérifier Liste Produits Visible
    AffichageBrandsProduits.Verification de l'affichage des marques
