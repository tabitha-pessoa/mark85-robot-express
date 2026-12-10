*** Settings ***
Documentation     Cenários de testes de atualização de tarefas

Library         JSONLibrary

Resource          ../../resources/base.resource

Test Setup       Start Session
Test Teardown    Take Screenshot


*** Test Cases ***
Deve poder apagar uma tarefa indesejada

    ${data}         Get fixture        tasks       delete

    Reset user from database        ${data}[user]

    Create a new task from API      ${data}

    Login                           ${data}[user]

    Request Removal                 ${data}[task][name]
    Task should removed             ${data}[task][name]
