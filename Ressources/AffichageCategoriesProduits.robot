*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Verification de l'affichage du texte catégorie
    #Category Women
    wait until element is visible    ${INPUT_ASSERT_CATG}
    wait until element is visible    ${INPUT_LIEN_WOMEN}
    click element   ${INPUT_LIEN_WOMEN}
    wait until element is visible    ${INPUT_FIRST_CATG}
    click element    ${INPUT_FIRST_CATG}
    location should be    https://automationexercise.com/category_products/1
    wait until element is visible    ${INPUT_TEXT_ASSERT_CATG}
    log     le texte est bien affiché
    #Category men
    wait until element is visible    ${INPUT_LIEN_MEN}
    click element   ${INPUT_LIEN_MEN}
    wait until element is visible    ${INPUT_SUB_CATG_MEN}
    click element    ${INPUT_SUB_CATG_MEN}
    wait until element is visible    ${INPUT_TEXT_ASSERT_CATG_MEN}
    log     le texte est bien affiché



