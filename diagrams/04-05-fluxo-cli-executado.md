# Fluxo documentado com AWS CLI nos labs 04 e 05

Este diagrama diferencia resultados obtidos, solicitações sem saída registrada e
tentativas que retornaram erro.

```mermaid
flowchart TD
    CONFIG["aws configure<br/>região us-east-2 · saída JSON"]
    DESCRIBE["aws ec2 describe-instances"]
    REBOOT["aws ec2 reboot-instances"]
    MONITOR["aws ec2 monitor-instances"]
    METRIC["aws cloudwatch get-metric-statistics"]
    ALARM["aws cloudwatch create-alarm"]
    LIST["aws cloudwatch describe-alarms"]
    SCRIPT["get_instance_status.sh"]
    FILE["status_instancias.txt<br/>ID anonimizado · running"]

    CONFIG --> DESCRIBE
    DESCRIBE -->|"retornou os dados da instância"| REBOOT
    REBOOT -->|"sem saída registrada"| MONITOR
    MONITOR -->|"monitoramento: pending"| METRIC
    METRIC -->|"erro: dimensão sem Name e Value"| ALARM
    ALARM -->|"erro: subcomando create-alarm inexistente"| LIST
    LIST -->|"nenhum alarme encontrado"| SCRIPT
    SCRIPT -->|"describe-instance-status"| FILE

    classDef ok fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20;
    classDef error fill:#ffebee,stroke:#c62828,color:#7f0000;
    classDef output fill:#e3f2fd,stroke:#1565c0,color:#0d47a1;
    classDef neutral fill:#fff8e1,stroke:#f9a825,color:#5f4300;

    class CONFIG,DESCRIBE,MONITOR,LIST,SCRIPT ok;
    class METRIC,ALARM error;
    class FILE output;
    class REBOOT neutral;
```

## Leitura do resultado

- A AWS CLI foi instalada no Ubuntu/WSL2 e configurada para `us-east-2`.
- A instância foi consultada e o comando de reinício foi enviado; as anotações
  não registram uma saída para essa operação.
- O monitoramento detalhado foi solicitado e retornou o estado `pending`.
- A consulta de CPU falhou porque a dimensão não foi informada no formato
  `Name=InstanceId,Value=...`.
- A tentativa de criar o alarme falhou porque `create-alarm` foi rejeitado como
  operação.
- `describe-alarms` retornou listas vazias.
- O script consultou o estado da instância e gravou `running` em
  `status_instancias.txt`.