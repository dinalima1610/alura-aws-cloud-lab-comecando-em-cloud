# Glossário

Definições dos termos utilizados neste repositório, considerando o contexto do
curso e dos labs executados.

## A

**Access Key — Chave de acesso**  
Credencial composta por identificador e chave secreta, usada na configuração da
AWS CLI para autenticar chamadas aos serviços AWS.

**Amazon Linux 2023**  
Distribuição Linux da AWS utilizada como sistema operacional da instância EC2.

**Apache HTTP Server**  
Servidor web instalado na instância para entregar as páginas HTML. No Amazon
Linux, o serviço e o pacote são identificados como `httpd`.

**ARN — Amazon Resource Name**  
Identificador padronizado de um recurso AWS. Apareceu no parâmetro destinado ao
tópico de notificação durante a tentativa de criar um alarme.

**AWS — Amazon Web Services**  
Plataforma de computação em nuvem utilizada no curso.

**AWS CLI — AWS Command Line Interface**  
Ferramenta de linha de comando usada para consultar e operar serviços AWS pelo
terminal.

**AWS SDK — AWS Software Development Kit**  
Conjunto de bibliotecas para integrar serviços AWS a aplicações escritas em
linguagens de programação.

**Availability Zone — Zona de disponibilidade**  
Local isolado dentro de uma região AWS. A instância do lab foi executada na zona
`us-east-2c`.

## B

**Bash**  
Interpretador de comandos usado para executar `get_instance_status.sh`.

## C

**Certificado autoassinado**  
Certificado assinado pela própria entidade que o utiliza, sem validação por uma
autoridade certificadora reconhecida. Por isso o teste HTTPS apresentou um
aviso.

**CIDR — Classless Inter-Domain Routing**  
Notação usada para representar intervalos de endereços IP. `0.0.0.0/0`
representa todos os endereços IPv4.

**CloudWatch**  
Serviço AWS apresentado para métricas, monitoramento e alarmes.

**Computação em nuvem**  
Fornecimento de recursos computacionais como serviços acessados sob demanda.

## D

**DNS — Domain Name System**  
Sistema que associa nomes a endereços de rede. A instância recebeu um DNS
público usado nos testes de acesso.

## E

**EC2 — Elastic Compute Cloud**  
Serviço AWS de capacidade computacional no qual foi criada a máquina virtual do
servidor web.

**EC2 Instance Connect**  
Forma de conexão à instância pelo console AWS. Foi usada no primeiro acesso para
autorizar a chave pública.

## F

**Free Tier**  
Oferta da AWS com serviços gratuitos dentro de limites ou períodos determinados.
O curso orientou verificar a cobertura da gratuidade em cada região.

## H

**HTML — HyperText Markup Language**  
Linguagem de marcação utilizada para criar `index.html` e `sobre.html`.

**HTTP — HyperText Transfer Protocol**  
Protocolo de acesso web sem criptografia, normalmente associado à porta 80.

**HTTPS — HyperText Transfer Protocol Secure**  
HTTP protegido por TLS/SSL, normalmente associado à porta 443.

**httpd**  
Nome do pacote e do serviço do Apache HTTP Server no Amazon Linux utilizado.

## I

**IAM — Identity and Access Management**  
Serviço AWS para administrar identidades, grupos, políticas, credenciais e
permissões.

**Instância EC2**  
Máquina virtual executada pelo serviço EC2.

**IPv4 — Internet Protocol version 4**  
Versão do protocolo de endereçamento usada nos endereços públicos e privados
observados no lab.

## J

**JSON — JavaScript Object Notation**  
Formato de saída selecionado na configuração da AWS CLI.

## M

**Métrica**  
Medida numérica observada ao longo do tempo. A utilização de CPU foi a métrica
tentada no CloudWatch.

**mod_ssl**  
Módulo instalado no Apache para habilitar o atendimento por HTTPS.

## P

**Par de chaves SSH**  
Conjunto formado por chave privada e chave pública usado na autenticação SSH.

**Pay as You Go**  
Modelo em que o uso dos serviços é cobrado conforme os recursos consumidos.

**Porta de rede**  
Número que identifica um serviço de rede. O lab utilizou 22 para SSH, 80 para
HTTP e 443 para HTTPS.

**Princípio de menor privilégio**  
Prática de conceder a uma identidade somente as permissões necessárias para suas
atividades.

## R

**Região AWS**  
Área geográfica que agrupa zonas de disponibilidade. O lab utilizou
`us-east-2`, correspondente a Ohio.

## S

**Security Group**  
Firewall virtual associado à instância EC2, composto por regras de entrada e
saída.

**SNS — Simple Notification Service**  
Serviço AWS de notificações mencionado no parâmetro da tentativa de criação do
alarme.

**SSH — Secure Shell**  
Protocolo usado para acessar e administrar remotamente a instância pela porta
22.

**SSL/TLS — Secure Sockets Layer / Transport Layer Security**  
Tecnologias relacionadas à proteção das conexões HTTPS. O material e os comandos
do lab utilizam a denominação SSL.

## T

**TCP — Transmission Control Protocol**  
Protocolo de transporte utilizado pelas regras de entrada SSH, HTTP e HTTPS do
Security Group.

## V

**VPC — Virtual Private Cloud**  
Rede virtual isolada na AWS, apresentada conceitualmente no curso.

## W

**WSL2 — Windows Subsystem for Linux 2**  
Ambiente Linux executado no Windows e utilizado para os comandos locais do lab.