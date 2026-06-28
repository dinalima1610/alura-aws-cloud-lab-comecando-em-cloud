# 04 AWS CLI, EC2 e introdução ao CloudWatch

## Objetivo

Gerenciar e consultar recursos AWS pelo terminal, entendendo como comandos podem
servir de base para automações.

Consulte os termos e siglas desta etapa no [glossário](../GLOSSARIO.md).

## Instalação e configuração da AWS CLI

A AWS CLI foi instalada manualmente no Ubuntu/WSL2. A sequência abaixo resume a
execução registrada nas anotações.

### Download do instalador

```console
~ % curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 66.7M  100 66.7M    0     0  10.6M      0  0:00:06  0:00:06 --:--:-- 10.8M
```

### Instalação do descompactador

```console
~ % sudo apt install unzip
Reading package lists... Done
Building dependency tree... Done
Setting up unzip (6.0-28ubuntu4.1) ...
```

### Descompactação do instalador

A saída original possui milhares de linhas. Foram mantidas as três primeiras e
as três últimas linhas referentes aos arquivos extraídos:

```console
~ % unzip awscliv2.zip
Archive:  awscliv2.zip
   creating: aws/
   creating: aws/dist/
[... linhas intermediárias omitidas ...]
  inflating: aws/dist/prompt_toolkit-3.0.51.dist-info/INSTALLER
  inflating: aws/dist/prompt_toolkit-3.0.51.dist-info/licenses/AUTHORS.rst
  inflating: aws/dist/prompt_toolkit-3.0.51.dist-info/licenses/LICENSE
```

### Execução da instalação

```console
~ % sudo ./aws/install
You can now run: /usr/local/bin/aws --version
```

### Verificação da instalação

```console
~ % aws --version
aws-cli/2.34.41 Python/3.14.4 Linux/[versão do kernel omitida]-microsoft-standard-WSL2 exe/x86_64.ubuntu.24
```

### Configuração da chave de acesso

Uma chave de acesso foi criada no IAM e informada ao comando de configuração. Os
dois valores da credencial foram removidos porque não devem ser publicados:

```console
~ % aws configure
AWS Access Key ID [None]: [REDACTED]
AWS Secret Access Key [None]: [REDACTED]
Default region name [None]: us-east-2
Default output format [None]: json
```

### Verificação do acesso à EC2

A configuração foi validada consultando as instâncias:

```console
~ % aws ec2 describe-instances
{
    "InstanceId": "i-xxxxxxxxxxxxxxxxx",
    "State": {
        "Name": "running"
    },
    "Monitoring": {
        "State": "disabled"
    },
    "Placement": {
        "AvailabilityZone": "us-east-2c"
    }
}
```

A saída acima foi reduzida aos campos relevantes e teve o identificador da
instância anonimizado.

### Reinício da instância

Por fim, foi solicitado o reinício da instância:

```console
~ % aws ec2 reboot-instances --instance-ids i-xxxxxxxxxxxxxxxxx
```

Nenhuma saída foi registrada. O comando não retorna nenhuma resposta para o
console.

Esse procedimento foi manual. O único script criado e executado durante o curso
foi `get_instance_status.sh`, documentado mais adiante.

## Monitoramento e tentativas no CloudWatch

O CloudWatch foi apresentado como serviço de métricas, monitoramento e alarmes.
Na execução, primeiro foi solicitado o monitoramento detalhado da instância:

```console
~ % aws ec2 monitor-instances --instance-ids i-xxxxxxxxxxxxxxxxx
{
    "InstanceMonitorings": [
        {
            "InstanceId": "i-xxxxxxxxxxxxxxxxx",
            "Monitoring": {
                "State": "pending"
            }
        }
    ]
}
```

Em seguida, foi tentada uma consulta da média de utilização de CPU:

```console
~ % aws cloudwatch get-metric-statistics --metric-name CPUUtilization --namespace AWS/EC2 --statistics Average --period 300 --start-time 2026-05-03T17:00:00Z --end-time 2026-11-01T17:30:00Z --dimensions InstanceId=i-xxxxxxxxxxxxxxxxx
```

A consulta falhou porque a dimensão informada não continha os campos `Name` e
`Value` exigidos pelo comando:

```text
Missing required parameter in Dimensions[0]: "Name"
Missing required parameter in Dimensions[0]: "Value"
Unknown parameter in Dimensions[0]: "InstanceId", must be one of: Name, Value
```

Também foi tentada a criação de um alarme:

```console
~ % aws cloudwatch create-alarm --alarm-name MyEC2Alarm --metric-name CPUUtilization --namespace AWS/EC2 --statistic Average --period 300 --evaluation-periods 2 --threshold 80 --comparison-operator GreaterThanThreshold --alarm-actions [ARN_DO_TOPICO_SNS]
```

Essa tentativa retornou erro porque `create-alarm` não foi aceito como operação:

```text
argument operation: Found invalid choice 'create-alarm'
```

Por fim, os alarmes foram consultados:

```console
~ % aws cloudwatch describe-alarms
{
    "MetricAlarms": [],
    "CompositeAlarms": []
}
```

Portanto, o monitoramento da instância foi solicitado, mas as anotações não
comprovam a obtenção da métrica de CPU nem a criação de um alarme.

## Automação apresentada no curso

O conteúdo discutiu scripts para iniciar ou parar instâncias em horários
definidos e o uso de métricas e alertas no CloudWatch. Essas automações não
aparecem como implementadas nas anotações. A automação efetivamente executada foi
o script de consulta de status descrito a seguir.

## Exemplo de script executado durante o curso

O script
[`get_instance_status.sh`](../scripts/get_instance_status.sh) foi criado no
terminal com o editor `nano`. Nas anotações, o comando de abertura do editor foi
registrado sem o nome do arquivo:

```console
~ % nano
```

Após salvar o conteúdo como `get_instance_status.sh`, o arquivo apareceu na
listagem do diretório:

```console
~ % ls
```

```text
get_instance_status.sh
```

Em seguida, foi concedida permissão de execução:

```console
~ % chmod +x get_instance_status.sh
```

O script foi executado diretamente pelo terminal:

```console
~ % ./get_instance_status.sh
```

Resultado informado pelo script:

```text
O status das instâncias foi salvo em status_instancias.txt
```

Uma nova listagem confirmou a criação do arquivo:

```console
~ % ls
```

```text
get_instance_status.sh
status_instancias.txt
```

O arquivo gerado foi aberto com:

```console
~ % nano status_instancias.txt
```

Seu conteúdo registrou o identificador e o estado da instância. O identificador
real foi anonimizado neste repositório:

```text
i-xxxxxxxxxxxxxxxxx    running
```

Portanto, nessa execução, `aws ec2 describe-instance-status` encontrou a
instância em execução e o script gravou o resultado em um arquivo de texto local.

## VPC e AWS SDK

Nesta etapa houve uma introdução conceitual a:

- **VPC:** isolamento de rede, roteamento e proteção de componentes da aplicação;
- **AWS SDK:** integração dos serviços AWS com aplicações em diferentes
  linguagens;
- **CloudWatch:** métricas e alarmes para observar desempenho, demanda e custos.

## Resultado

A AWS CLI foi instalada e configurada, a instância EC2 foi consultada e recebeu
solicitações de reinício e monitoramento. O script registrou o estado `running`
em um arquivo local. As tentativas de consultar CPU e criar um alarme retornaram
erro, e `describe-alarms` confirmou que nenhum alarme havia sido criado.

## Artefatos relacionados

- [`scripts/get_instance_status.sh`](../scripts/get_instance_status.sh):
  reprodução higienizada do script criado e executado durante o curso
- [`diagrams/04-05-fluxo-cli-executado.md`](../diagrams/04-05-fluxo-cli-executado.md):
  sequência dos comandos executados, incluindo os erros observados

## Limites desta etapa

Os comandos foram executados em ambiente de estudo. VPC e AWS SDK permaneceram
conceituais, e não houve automação de início ou parada de instâncias nem alarme
funcional no CloudWatch.