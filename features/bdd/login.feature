#language: pt

Funcionalidade: Sistema de login
Para ter acesso ao sistema
O usuario do Linkedin
deseja logar no site

@loginSucesso
Cenario: Login com sucesso
Dado que o usuario queira logar
Quando ele digitar as credenciais validas
Entao deve acessar o site com sucesso

@usuarioInvalido
Cenario: usuario invalido
Dado que o usuario tente logar
Quando ele digitar as credenciais invalidas
Entao deve falhar em acessar o site 

