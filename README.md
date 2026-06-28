# AWS Cloud Lab - Começando em Cloud

Este repositório organiza a prática feita no curso **Começando em Cloud: usando a AWS e explorando os recursos da nuvem como serviço** (https://cursos.alura.com.br/course/cloud-usando-aws-explorando-recursos-nuvem-servico). 

O objetivo é documentar o aprendizado hands-on em **AWS (Amazon Web Services)**,
sem apresentar o material como experiência de produção.

## Evidências reunidas

- comandos e resultados registrados durante a execução das aulas
- script Bash criado e executado no lab
- diagramas dos componentes e do fluxo observado
- visualizações das páginas HTML publicadas
- separação explícita entre prática realizada, tentativa e erro e conteúdo
  apenas conceitual

## Conteúdo do curso

- Fundamentos de computação em nuvem (computação como serviço), provedores e modelo "Pay as You Go" (pagamento conforme o uso)
- Criação e acesso à conta AWS
- Escolha de região e noções de zonas de disponibilidade
- IAM e gerenciamento básico de acesso
- Criação de instância EC2 com Amazon Linux
- Configuração de Security Groups para HTTP, HTTPS e SSH
- Criação e uso de par de chaves para acesso SSH
- Instalação e ativação do Apache/httpd
- Publicação de páginas HTML simples em `/var/www/html`
- Instalação e configuração da AWS CLI
- Comandos básicos de EC2, reinício de instância e consulta de status
- Contato inicial com CloudWatch, VPC e AWS SDK

## Limites deste lab

- Ambiente de estudo, não produção

## Roteiro documentado

1. [Criação da conta e escolha da região](labs/01-criacao-conta-e-regiao.md)
2. [EC2, Security Group e acesso SSH](labs/02-ec2-security-group-ssh.md)
3. [Apache e site de teste](labs/03-apache-site-teste.md)
4. [AWS CLI, EC2 e introdução ao CloudWatch](labs/04-aws-cli-ec2-cloudwatch.md)
5. [Lições aprendidas](labs/05-licoes-aprendidas.md)

Os termos e siglas estão reunidos no [glossário](GLOSSARIO.md).

## Rastreabilidade

Este repositório foi elaborado a partir dos materiais disponibilizados pelo curso e anotações de aulas de resultados práticos das execuções dos exercícios.

| Documento | Base utilizada |
| --- | --- |
| Lab 01 | Módulos 01 e 02: registro da região utilizada |
| Lab 02 | Módulo 03: criação da EC2, regras e acesso SSH |
| Lab 03 | Módulo 04: comandos/resultados registrados para Apache e HTML |
| Lab 04 | Módulo 05: execução registrada da AWS CLI, CloudWatch e script |
| Lab 05 | Revisão e conclusão, confrontados com os resultados anotados |

As anotações originais não são distribuídas neste repositório. Os
arquivos publicados são uma documentação própria e higienizada da prática.

## Estrutura do repositório

- `README.md`: visão geral do lab
- `GLOSSARIO.md`: definições dos termos e siglas utilizados
- `labs/`: documentação por etapa
- `scripts/`: script criado e executado durante a prática
- `diagrams/`: diagramas dos componentes e comandos registrados
- `images/`: visualizações do terminal e das páginas testadas

## Higienização antes de publicar

- Não foram versionados materiais proprietários do curso
- Não versionado arquivos `.pem`, credenciais IAM, account IDs, IPs públicos reais ou saídas brutas com dados sensíveis
- Mascarado identificadores e credenciais em comandos, prints e exemplos
- Os artefatos publicados foram anonimizados

## Estado atual

- **[X] Etapa 1:** Este `README` foi elaborado para refletir o conteúdo do curso e o `.gitignore` criado para não versionar arquivos com dados reais e/ou sensíveis
- **[X] Etapa 2:** Os arquivos em `labs/` documentam as cinco etapas do lab
- **[X] Etapa 3:** O script de consulta de status e os diagramas do ambiente executado foram documentados
- **[X] Etapa 4:** Aderência dos artefatos revisada com materiais disponibilizados e as anotações de execução

---

## Autor

Desenvolvido por **Diná Andrade Lima**
- **LinkedIn:** https://www.linkedin.com/in/diná-andrade-lima/
- **E-mail:** dinalima.dal@gmail.com
- **GitHub:** [@dinalima1610](https://github.com/dinalima1610)