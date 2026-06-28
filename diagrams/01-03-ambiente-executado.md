# Ambiente executado nos labs 01 a 03

O diagrama representa somente os componentes e acessos realizados nos labs 01 a 03. Identificadores, endereços públicos e dados da conta foram omitidos.

```mermaid
flowchart LR
    subgraph LOCAL["Computador local — Ubuntu/WSL2"]
        TERMINAL["Terminal<br/>local Ubuntu/WSL2"]
        BROWSER["Navegador e curl"]
        KEY["Chave privada<br/>chave_instancia.pem"]
        KEY --> TERMINAL
    end

    subgraph AWS["AWS — região us-east-2 (Ohio)"]
        CONSOLE["Console AWS /<br/>EC2 Instance Connect"]

        subgraph SG["Security Group — origem 0.0.0.0/0"]
            SSH["SSH<br/>TCP 22"]
            HTTP["HTTP<br/>TCP 80"]
            HTTPS["HTTPS<br/>TCP 443"]
        end

        subgraph EC2["Instância servidor_web — Amazon Linux 2023"]
            AUTH["ec2-user<br/>~/.ssh/authorized_keys"]
            APACHE["Apache HTTP Server<br/>httpd"]
            SSL["mod_ssl +<br/>certificado autoassinado"]
            SITE["/var/www/html<br/>index.html e sobre.html"]

            APACHE --> SITE
            SSL --> APACHE
        end

        CONSOLE -->|"conexão inicial"| AUTH
    end

    TERMINAL -->|"SSH"| SSH
    SSH --> AUTH
    BROWSER -->|"HTTP"| HTTP
    HTTP --> APACHE
    BROWSER -->|"HTTPS"| HTTPS
    HTTPS -->|"aviso de certificado"| SSL
```

## Leitura do resultado

- O ambiente local utilizado foi Ubuntu em WSL2, com acesso pelo terminal,
  navegador e `curl`.
- A chave privada `chave_instancia.pem` permaneceu no computador local e foi
  usada pelo cliente SSH.
- O primeiro acesso à instância ocorreu pelo EC2 Instance Connect. Nele, a chave
  pública foi adicionada ao arquivo `~/.ssh/authorized_keys` do usuário
  `ec2-user`.
- Depois dessa configuração, o terminal local conseguiu acessar a instância pela
  porta 22 usando SSH.
- O Security Group permitiu tráfego de qualquer endereço IPv4 (`0.0.0.0/0`) nas
  portas 22 para SSH, 80 para HTTP e 443 para HTTPS.
- A instância `servidor_web`, localizada na região `us-east-2`, executou Amazon
  Linux 2023.
- Dentro da instância, o Apache HTTP Server utilizou `httpd` e `mod_ssl` para
  atender às requisições HTTP e HTTPS.
- Os arquivos `index.html` e `sobre.html`, armazenados em `/var/www/html`, foram
  entregues pelo Apache ao navegador.
- O acesso HTTPS chegou ao Apache pela porta 443, mas o certificado autoassinado
  produziu o aviso de validação registrado no teste com `curl`.