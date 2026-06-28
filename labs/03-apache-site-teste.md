# 03 Apache e site de teste

## Objetivo

Instalar o Apache HTTP Server na instância EC2, habilitar HTTP e HTTPS para
testes e publicar as páginas `index.html` e `sobre.html`.

Consulte os termos e siglas desta etapa no [glossário](../GLOSSARIO.md).

## Atualização do servidor

Após o acesso por SSH à instância Amazon Linux 2023, os pacotes foram
atualizados:

```console
~ % sudo yum update -y
Dependencies resolved.
Nothing to do.
Complete!
```

## Instalação do Apache

O Apache foi instalado pelo pacote `httpd`:

```console
~ % sudo yum install httpd -y
[... linhas intermediárias omitidas ...]
Complete!
```

O serviço foi iniciado e seu estado consultado:

```console
~ % sudo systemctl start httpd
~ % systemctl status httpd
● httpd.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/httpd.service; disabled; preset: disabled)
     Active: active (running)
```

Em seguida, o Apache foi habilitado para iniciar com o sistema:

```console
~ % sudo systemctl enable httpd
Created symlink /etc/systemd/system/multi-user.target.wants/httpd.service → /usr/lib/systemd/system/httpd.service.
```

## Configuração de HTTPS para teste

O primeiro acesso à porta 443 falhou porque ainda não havia serviço escutando
nessa porta. Para adicionar suporte SSL ao Apache, foi instalado o `mod_ssl`:

```console
~ % sudo yum install mod_ssl
[... linhas intermediárias omitidas ...]
Complete!
```

Após a instalação, o Apache foi reiniciado:

```console
~ % sudo systemctl restart httpd
```

A porta 443 foi confirmada em estado de escuta:

```console
~ % sudo netstat -tulnp | grep 443
tcp6       0      0 :::443                  :::*                    LISTEN      [PID]/httpd
```

O número do processo foi substituído por `[PID]` por ser variável entre
execuções.

O endereço HTTPS passou a retornar a página padrão `It works!`:

| Resultado | Página disponível |
| --- | --- |
| `It works!` | <img src="../images/apache-it-works.png" alt="Página padrão do Apache com a mensagem It works!" width="450"> |

No teste com `curl`, o certificado instalado para o ambiente de estudo não foi
reconhecido por uma cadeia de certificação confiável:

```console
~ % curl "https://ec2-x-x-x-x.us-east-2.compute.amazonaws.com/"
curl: (60) SSL certificate problem: self-signed certificate in certificate chain
```

O aviso era esperado no laboratório por se tratar de certificado autoassinado.

## Criação da página inicial

O diretório utilizado pelo Apache para servir os arquivos foi acessado:

```console
~ % cd /
~ % cd /var/www/html
```

O arquivo `index.html` foi criado com:

```console
~ % sudo nano index.html
```

Conteúdo registrado nas anotações:

```html
<!DOCTYPE html>
<html>
<head>
    <title>Mergulhe em tecnologia!</title>
</head>
<body>
    <h1>Boas-vindas ao site mais interessante de tecnologia da web!</h1>
    <p>Este é um site hospedado em uma instância EC2.</p>
</body>
</html>
```

A criação do arquivo foi confirmada, sua permissão foi ajustada e o Apache
reiniciado:

```console
~ % ls
index.html
~ % sudo chmod 644 index.html
~ % sudo systemctl restart httpd
```

Ao atualizar a página no navegador, `It works!` foi substituído pelo conteúdo
da página inicial:

| Resultado | Página disponível |
| --- | --- |
| **Boas-vindas ao site mais interessante de tecnologia da web!**<br><br>Este é um site hospedado em uma instância EC2. | <img src="../images/pagina-inicial.png" alt="Página inicial hospedada na instância EC2" width="450"> |


## Criação da página Sobre

No mesmo diretório, foi criado o arquivo `sobre.html`:

```console
~ % sudo nano sobre.html
```

Conteúdo registrado nas anotações:

```html
<!DOCTYPE html>
<html>
<head>
    <title>Tecnologia para todas as pessoas!</title>
</head>
<body>
    <h1>Sobre nossa página</h1>
    <p>Este site está em construção. Em breve, teremos uma página super interativa.</p>
    <a href="index.html">Voltar para a página inicial</a>
</body>
</html>
```

Os dois arquivos foram listados e a permissão da nova página foi ajustada:

```console
~ % ls
index.html  sobre.html
~ % sudo chmod 644 ./sobre.html
```

A página foi testada no navegador por um endereço público anonimizado:

```text
https://ec2-x-x-x-x.us-east-2.compute.amazonaws.com/sobre.html
```

Resultado exibido:

| Resultado | Página disponível |
| --- | --- |
| **Sobre nossa página**<br><br>Este site está em construção. Em breve, teremos uma página super interativa.<br><br>Voltar para a página inicial | <img src="../images/pagina-sobre.png" alt="Página Sobre hospedada na instância EC2" width="450"> |

## Resultado

O Apache ficou ativo na instância EC2, atendendo HTTP e HTTPS. As páginas
`index.html` e `sobre.html` foram publicadas em `/var/www/html` e acessadas pelo
navegador. O HTTPS permaneceu restrito ao teste com certificado autoassinado.

## Diagrama relacionado

Apache, `mod_ssl` e os arquivos HTML criados durante o curso aparecem em
[`diagrams/01-03-ambiente-executado.md`](../diagrams/01-03-ambiente-executado.md).

## Limites desta implementação

O site é uma validação estática composta por duas páginas HTML. Não foram
documentados back-end, banco de dados ou certificado emitido por uma autoridade
certificadora confiável.