*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Verification de l'affichage des marques
       #VErif existante brand
    wait until element is visible    ${INPUT_ASSERT_BRANDS}
        #MArque POLO
    wait until element is visible    ${INPUT_MARQ_POLO}
    click element   ${INPUT_MARQ_POLO}
    location should be    https://automationexercise.com/brand_products/Polo
    wait until page contains element    //h2[text()='Brand - Polo Products']



        #MArque POLO
    wait until element is visible    ${INPUT_MARQ_HM}
    click element   ${INPUT_MARQ_HM}
    location should be    https://automationexercise.com/brand_products/H&M
    wait until page contains element    //h2[text()='Brand - H&M Products']







