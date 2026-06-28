# 01 Criação da conta e escolha da região

## Objetivo

Preparar uma conta de estudo na AWS e compreender os critérios básicos para
escolher onde os recursos serão executados.

Consulte os termos e siglas desta etapa no [glossário](../GLOSSARIO.md).

## Conceitos abordados

- computação em nuvem como fornecimento de recursos sob demanda
- modelo de cobrança *Pay as You Go*
- organização da infraestrutura da AWS em regiões e zonas de disponibilidade
- gerenciamento de identidades e acessos com o IAM
- modelo de responsabilidade compartilhada entre a AWS e o cliente

## Criação da conta

O cadastro de uma conta AWS exige confirmação de e-mail, informações de contato,
forma de pagamento e verificação de identidade. Esses dados não fazem parte deste repositório.

Após o primeiro acesso ao Console de Gerenciamento da AWS, foi possível localizar os serviços pelo campo de busca e alterar a região ativa pelo seletor do console.

## Região utilizada

Os exercícios foram realizados na região **US East (Ohio)**, identificada pela
AWS como:

```text
us-east-2
```

### Justificativa da escolha

O curso apresentou latência e custo como critérios para escolher uma região.
Embora a proximidade dos usuários possa reduzir o tempo de resposta, o material
comparou o custo de transferência de dados e apresentou Ohio com valor menor que
São Paulo. Também alertou que algumas regiões podem gerar custos adicionais
mesmo durante o período de gratuidade. No lab, foi mantida a região de Ohio; o
material não atribui essa escolha a um único motivo, mas apresenta o custo como
critério explícito.

A região determina a localização geográfica dos recursos. As zonas de
disponibilidade são locais isolados dentro de uma região e permitem projetar
soluções mais resilientes.

## IAM e responsabilidade pelo acesso

O IAM foi apresentado como o serviço responsável por identidades, credenciais e
permissões. A prática posterior com AWS CLI exigiu uma credencial de acesso, mas
nenhuma chave foi registrada nos arquivos deste projeto.

O conteúdo também apresentou grupos de usuários e o princípio de menor
privilégio: cada identidade deve receber apenas as permissões necessárias para
suas atividades.

## Cuidados adotados

- não registrar dados pessoais ou de pagamento
- não publicar o ID da conta
- não publicar chaves de acesso do IAM
- acompanhar custos e encerrar recursos que não estejam em uso

## Resultado

A conta ficou disponível para uso no laboratório e a região `us-east-2` foi
adotada nos labs seguintes.

## Diagrama relacionado

O ambiente efetivamente utilizado está representado em
[`diagrams/01-03-ambiente-executado.md`](../diagrams/01-03-ambiente-executado.md).

## Limites desta etapa

Esta etapa apresenta os fundamentos de conta, região, zonas de disponibilidade,
responsabilidade compartilhada e IAM.