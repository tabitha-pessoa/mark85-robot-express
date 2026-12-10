*** Settings ***

Library           libs/database.py
Library           Browser
Library           JSONLibrary

Resource            env.resource
Resource            pages/SignupPage.resource
Resource            pages/LoginPage.resource
Resource            pages/components/Notice.resource
Resource            pages/components/Alert.resource
Resource            pages/components/Header.resource
Resource            pages/TaskCreatePage.resource
Resource            pages/TasksPage.resource
Resource            services.resource



*** Keywords ***
Start Session

    New Browser     browser=${BROWSER}    headless=False
    New Page        ${BASE_URL}

#Helpers
Get fixture
    [Arguments]     ${file_name}        ${scenario}

    ${data}    Load Json From File     
    ...     ${EXECDIR}/resources/fixtures/${file_name}.json
    ...     encoding=UTF-8

    RETURN    ${data}[${scenario}]

Short password

    [Arguments]     ${short_pass}

    ${user}         Create Dictionary
    ...     name=Alvo Dumbledore
    ...     email=alvo.dumbledore@hogwarts.com
    ...     password=${short_pass}

    Go To Signup Page
    Submit signup form    ${user}

    Alert should be     Informe uma senha com pelo menos 6 digitos

Reset user from database

    [Arguments]         ${user}
    Clear User From Database        ${user}[email]
    Insert User Into Database       ${user}

Create a new task from API

    [Arguments]         ${data}

    POST user session               ${data}[user]
    POST a new task                 ${data}[task]

Login

    [Arguments]         ${user}

    Submit login form               ${user}
    User should be logged in        ${user}[name]