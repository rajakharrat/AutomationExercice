*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Verification Souscription
    [Arguments]    ${Email_Contact}
    wait until element is visible   ${INPUT_ASSERT_HOME}
    scroll element into view    ${INPUT_AVERIFIER}
    wait until element is visible    ${INPUT_EMAIL_SOUSCRIPTION}
    input text  ${INPUT_EMAIL_SOUSCRIPTION}  ${Email_Contact}
    click button    ${INPUT_SUBMIT_SOUSCRIPTION}
    sleep    2s
  #  wait until element is visible    ${INPUT_ASSERT_SUCCES_SOUSCRIPTION}