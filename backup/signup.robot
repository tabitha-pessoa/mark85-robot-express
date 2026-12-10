*** Settings ***
Documentation     Cenários de testes de cadastro de usuários


Resource          ../resources/base.resource


Test Setup        Start Session
Test Teardown     Take Screenshot


*** Test Cases ***
Deve poder cadastrar um novo usuário

    ${user}         Create Dictionary
    ...     name=Voldemort
    ...     email=voldemort@hogwarts.com
    ...     password=123456

    Remove User From Database    ${user}[email]

    Go To Signup Page
    Submit signup form    ${user}
    Notice should be      Boas vindas ao Mark85, o seu gerenciador de tarefas.


Não deve permitir o cadastro com email duplicado

    [Tags]    dup

    ${user}         Create Dictionary
    ...     name=Bellatrix Lestrange
    ...     email=bellatrixt@hogwarts.com
    ...     password=123456

    Remove User From Database    ${user}[email]
    Insert User Into Database    ${user}

    Go To Signup Page
    Submit signup form    ${user}
    Notice should be      Oops! Já existe uma conta com o e-mail informado.

Campos Obrigatórios

    [Tags]    required

    ${user}         Create Dictionary
    ...     name=${EMPTY}
    ...     email=${EMPTY}
    ...     password=${EMPTY}

    Go To Signup Page
    Submit signup form    ${user}

    Alert should be     Informe seu nome completo
    Alert should be     Informe seu e-email
    Alert should be     Informe uma senha com pelo menos 6 digitos


Não deve cadastrar com email incorreto

    [Tags]    inv_email

    ${user}         Create Dictionary
    ...     name=Harry Potter
    ...     email=harrypotterhogwarts.com
    ...     password=123456

    Go To Signup Page
    Submit signup form      ${user}
    Alert should be         Digite um e-mail válido

Não deve cadastrar com senhas muito curtas

    [Tags]    temp

    @{passwords_list}   Create List    1    12    123    1234    12345

    FOR     ${password}    IN    @{passwords_list}
                ${user}         Create Dictionary
                ...     name=Alvo Dumbledore
                ...     email=alvo.dumbledore@hogwarts.com
                ...     password=${password}
            Go To Signup Page
            Submit signup form    ${user}
            Alert should be     Informe uma senha com pelo menos 6 digitos
    END

Não deve cadastrar com senha de 1 dígito

    [Tags]    short_pass
    [Template]
    Short password      1

Não deve cadastrar com senha de 2 dígito

    [Tags]    short_pass
    [Template]
    Short password      12

Não deve cadastrar com senha de 3 dígito

    [Tags]    short_pass
    [Template]
    Short password      123

Não deve cadastrar com senha de 4 dígito

    [Tags]    short_pass
    [Template]
    Short password      1234

Não deve cadastrar com senha de 5 dígito

    [Tags]    short_pass
    [Template]
    Short password      12345

*** Keywords ***
Short password

    [Arguments]     ${short_pass}

    ${user}         Create Dictionary
    ...     name=Alvo Dumbledore
    ...     email=alvo.dumbledore@hogwarts.com
    ...     password=${short_pass}

    Go To Signup Page
    Submit signup form    ${user}

    Alert should be     Informe uma senha com pelo menos 6 digitos
