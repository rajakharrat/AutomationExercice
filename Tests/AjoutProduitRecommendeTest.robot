*** Settings ***
Library    SeleniumLibrary
Documentation       Test case  : ajout le review au detail produit

Resource    ../Ressources/ConnexionNavigateur.robot

Resource    ../Ressources/AjoutProduitRecommende.robot

Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Ajout produit recommende au panier
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    ajoutproduitrecommende.ajouter produit recommendé
