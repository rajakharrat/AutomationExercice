*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Affichege des list de produit et leurs details

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/AffichageProduit.robot
Resource    ../Ressources/AjoutProduitCart.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Ajout Produit Cart
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    AffichageProduit.Vérifier Liste Produits Visible
    AjoutProduitCart.Ajouter Produit Au Panier
    ajoutproduitcart.affichage produit dans le panier
    ajoutproduitcart.verfication nombre de produit dans le panier
   # ajoutproduitcart.vérification total produit panier