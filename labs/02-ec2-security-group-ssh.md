# 02 EC2, Security Group e acesso SSH

## Objetivo

Criar uma máquina virtual com Amazon Linux, definir o tráfego permitido e
acessá-la remotamente por SSH.

Consulte os termos e siglas desta etapa no [glossário](../GLOSSARIO.md).

## Recursos utilizados

- Amazon EC2
- imagem Amazon Linux
- endereço IPv4 e DNS públicos da instância
- Security Group
- par de chaves SSH

Todos os identificadores e endereços apresentados abaixo estão anonimizados.

## Instância EC2 

Uma instância EC2 foi criada para hospedar o servidor web das etapas seguintes.
Depois da inicialização, o console passou a exibir informações como estado,
endereço IPv4 público, IPv4 privado e DNS público.

Exemplos de valores anonimizados:

```text
Instance ID: i-xxxxxxxxxxxxxxxxx
Public IPv4: x.x.x.x
Public DNS:  ec2-x-x-x-x.us-east-2.compute.amazonaws.com
```

## Regras de entrada

O Security Group funciona como um firewall associado à instância. Foram
estudadas e configuradas regras de entrada para os protocolos usados no
lab:

| Tipo  | Protocolo | Porta | Finalidade |
|-------|-----------|------:|------------|
| SSH   | TCP       | 22    | administração remota |
| HTTP  | TCP       | 80    | acesso ao site |
| HTTPS | TCP       | 443   | acesso web com TLS |

No lab, SSH, HTTP e HTTPS foram configurados com origem `0.0.0.0/0`, permitindo
acesso a partir de qualquer endereço IPv4. Essa exposição foi usada no ambiente
de estudo.

As regras de saída estavam configuradas para todos os protocolos, portas e
destinos. O material explica essas regras como o caminho das respostas enviadas
pela instância.

## Par de chaves

O acesso SSH usa criptografia de chave pública. O curso apresentou a criação de
pares RSA ou ED25519 e o armazenamento da chave privada em um arquivo `.pem`.

A chave privada:

- deve permanecer apenas com seu proprietário
- não deve ser enviada ao GitHub
- precisa ter permissões de arquivo restritas em sistemas Linux

Permissão aplicada durante a execução:

```console
~ % chmod 600 chave_instancia.pem
```

A primeira tentativa de conexão SSH retornou `Permission denied` porque a chave
pública correspondente ainda não estava autorizada na instância. Como o arquivo
disponível no computador era a chave privada, sua parte pública foi extraída com:

```console
~ % ssh-keygen -y -f chave_instancia.pem
```

O conteúdo gerado foi adicionado ao arquivo `~/.ssh/authorized_keys` do usuário
remoto, autorizando a autenticação com a chave privada correspondente. A chave
privada permaneceu no computador local e não foi copiada para a instância.

## Primeiro acesso pelo EC2 Instance Connect

Para realizar o primeiro acesso, foi usado o caminho:

```text
EC2 → Instâncias → selecionar servidor_web → Conectar
```

No EC2 Instance Connect, o nome de usuário informado foi `ec2-user`. A conexão
abriu um terminal no navegador e exibiu o banner do Amazon Linux 2023:

![Terminal do EC2 Instance Connect exibindo o banner do Amazon Linux 2023](../images/ec2-instance-connect-amazon-linux.png)

Esse primeiro terminal foi utilizado para abrir o arquivo que autoriza as chaves
públicas do usuário:

```console
~ % nano ~/.ssh/authorized_keys
```

A chave pública gerada com `ssh-keygen` foi inserida nesse arquivo. Depois disso,
o acesso passou a ser realizado pelo terminal local com a chave privada
correspondente.

## Conexão com a instância

Com a chave corretamente associada e a porta 22 autorizada, o acesso segue este
formato:

```console
~ % ssh -i chave_instancia.pem ec2-user@x.x.x.x
```

O usuário `ec2-user` corresponde à imagem Amazon Linux usada no lab. O
primeiro acesso solicita a confirmação da identidade do host.

O acesso HTTP ou HTTPS só passa a retornar uma página depois da instalação de um
servidor web, realizada no lab seguinte.

## Resultado

A instância ficou acessível por SSH e com regras de entrada preparadas para
receber requisições web.

## Diagrama relacionado

O caminho entre o terminal local, o Security Group e a instância está
representado em
[`diagrams/01-03-ambiente-executado.md`](../diagrams/01-03-ambiente-executado.md).

## Limites desta etapa

O lab utilizou uma instância pública e regras de entrada abertas para qualquer
endereço IPv4. Essa configuração foi temporária, utilizada somente para fins
didáticos durante o exercício, e não representa uma configuração de produção.