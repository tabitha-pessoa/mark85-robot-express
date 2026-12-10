*** Settings ***
Documentation     Cenários de autenticação de usuários

Library           Collections

Resource          ../resources/base.resource

Test Setup        Start Session
Test Teardown     Take Screenshot

*** Test Cases ***
Deve poder logar com um usuário pré-cadastrado

        ${user}     Create Dictionary
        ...     name=Draco Malfoy
        ...     email=dracomalfoy@hogwarts.com
        ...     password=123456

        Remove User From Database    ${user}[email]
        Insert User Into Database    ${user}

        Submit login form               ${user}
        User should be logged in        ${user}[name]


Não deve logar com senha incorreta

        ${user}     Create Dictionary
        ...     name=Gina Weasley
        ...     email=ginaweasley@hogwarts.com
        ...     password=123456

        Remove User From Database    ${user}[email]
        Insert User Into Database    ${user}

        Set to Dictionary           ${user}         password=654321

        Submit login form               ${user}
        Notice should be                Ocorreu um erro ao fazer login, verifique suas credenciais.      
