*** Settings ***
Documentation     Ações e elementos da pagina de tarefas

Library           Browser

*** Keywords ***
Submit task form

    [Arguments]    ${task}

    Fill Text                   css=input[placeholder$=tarefa]      ${task}[name]

    ${tags_elements}            Set Variable                css=input[name=tags] 

    FOR         ${tags}      IN      @{task}[tags]
        Fill Text                   ${tags_elements}               ${tags}
        Sleep               1
        Press Keys                  ${tags_elements}                Enter

    END
 
    Click                       css=button >> text=Cadastrar


