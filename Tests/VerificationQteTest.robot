*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Vérification quantite produit panier

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/AffichageProduit.robot
Resource    ../Ressources/VerificationQte.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Verification Qte Panier
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    AffichageProduit.Vérifier Liste Produits Visible
    verificationqte.verification qte produit dans panier    ${QTE}