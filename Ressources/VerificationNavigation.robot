*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Resource    ../Ressources/EnregistrementUtilisateur.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Verification boutton UP
    wait until element is visible   ${INPUT_ASSERT_HOME}
    scroll element into view    ${INPUT_AVERIFIER}
    wait until element is visible    ${INPUT_UP}
    click element   ${INPUT_UP}
    wait until page contains element    ${INPUT_ASSERT_TEXT_UP}
    log    Texte bien affiché


Scroll sans Boutton
    wait until element is visible   ${INPUT_ASSERT_HOME}
    scroll element into view    ${INPUT_AVERIFIER}
    scroll element into view    ${INPUT_ASSERT_TEXT_UP}
    log     tu es bien en haut de la page

