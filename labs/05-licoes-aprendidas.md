# 05 Lições aprendidas

## Síntese

O lab percorreu um fluxo básico de publicação na AWS: preparação da conta,
criação de uma instância EC2, configuração de rede e acesso, instalação do
servidor Apache, publicação de HTML e gerenciamento inicial pelo terminal.

Consulte os termos e siglas desta etapa no [glossário](../GLOSSARIO.md).

## O que foi praticado

- navegação no Console de Gerenciamento da AWS
- seleção da região `us-east-2`
- criação e inspeção de uma instância EC2 com Amazon Linux 2023
- regras de Security Group para SSH, HTTP e HTTPS
- criação de um par de chaves, associação da chave pública e conexão SSH
- atualização de pacotes e instalação de `httpd` e `mod_ssl`
- criação de `index.html` e `sobre.html` em `/var/www/html`
- instalação e configuração da AWS CLI 
- consulta e solicitação de reinício da instância pela AWS CLI
- solicitação de monitoramento detalhado da instância
- execução de um script Bash para gravar o estado da instância em arquivo

## Tentativas que não foram concluídas

- a consulta de `CPUUtilization` retornou erro no formato da dimensão
- `aws cloudwatch create-alarm` retornou operação inválida
- `aws cloudwatch describe-alarms` retornou listas vazias

Esses registros demonstram o diagnóstico obtido durante o exercício, mas não
comprovam uma métrica consultada com sucesso nem um alarme funcional

## O que foi apenas apresentado conceitualmente

- organização de identidades e permissões com grupos e políticas do IAM
- integração de aplicações com serviços AWS por meio do AWS SDK
- isolamento e roteamento de rede com VPC
- uso de métricas e alarmes do CloudWatch para avaliar desempenho, demanda e
  custos
- scripts para iniciar ou parar instâncias em horários definidos

## Aprendizados técnicos

### Rede e acesso

Executar uma aplicação na instância não a torna automaticamente acessível. O
serviço precisa escutar na porta esperada e o Security Group precisa autorizar o
tráfego. No lab, as portas 22, 80 e 443 foram liberadas para qualquer endereço
IPv4.

### Credenciais

A chave SSH e a chave de acesso do IAM tiveram finalidades diferentes:

- a chave SSH autenticou o acesso ao sistema operacional da instância
- a chave de acesso do IAM autenticou os comandos da AWS CLI

Os valores reais dessas credenciais não fazem parte deste repositório.

### Operação

Console e CLI permitiram operar os mesmos recursos por interfaces diferentes. A
CLI foi usada manualmente para consultar e operar a instância; a consulta de
status por script foi a automação efetivamente executada.

### Custos

A conclusão do curso orientou acompanhar o painel de custos, utilizar os recursos gratuitos dentro do período aplicável e desligar a instância após o lab.

## Escopo comprovado pelo repositório

Este conteúdo documenta familiaridade prática inicial com EC2, Security Groups,
SSH, Apache e AWS CLI. IAM, VPC, CloudWatch e AWS SDK aparecem com o limite
correspondente ao que foi praticado, tentado ou apenas apresentado.

## Artefatos relacionados

- [`diagrams/01-03-ambiente-executado.md`](../diagrams/01-03-ambiente-executado.md):
  componentes comprovados pelos registros dos labs
- [`diagrams/04-05-fluxo-cli-executado.md`](../diagrams/04-05-fluxo-cli-executado.md):
  diferencia resultados obtidos e tentativas com erro
- [`scripts/get_instance_status.sh`](../scripts/get_instance_status.sh):
  único script cuja criação e execução constam nas anotações