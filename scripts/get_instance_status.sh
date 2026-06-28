#!/bin/bash

# Script simples em Bash que utiliza a AWS CLI para obter o status das
# instâncias EC2 em execução e armazenar as informações em um arquivo de texto.
# Requer a AWS CLI configurada.

# Define o nome do arquivo de saída
output_file="status_instancias.txt"

# Usa o comando AWS CLI para obter o status das instâncias EC2
status=$(aws ec2 describe-instance-status \
  --query "InstanceStatuses[*].{ID:InstanceId,Status:InstanceState.Name}" \
  --output text)

# Verifica se houve algum erro ao obter o status das instâncias
if [ $? -eq 0 ]; then
    # Se não houve erro, salva o status das instâncias em um arquivo
    echo "$status" > "$output_file"
    echo "O status das instâncias foi salvo em $output_file"
else
    # Se houve erro, exibe uma mensagem de erro
    echo "Erro ao obter o status das instâncias EC2."
fi