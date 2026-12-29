# Utilizando o Cloud Shell - GCP

Resolução do desafio da DIO para uso do Cloud Shell e do Git dentro do Google Cloud Platform.

---

## Observação sobre o Git do Google

O repositório Git nativo do Google (*Cloud Source Repositories*) [deixou de ser oferecido a novos clientes em junho de 2024](https://cloud.google.com/source-repositories/docs/release-notes). Por isso, este projeto usa o Git já instalado no Cloud Shell, conectado ao GitHub.

---

## Passo a Passo

1. **Abertura do Cloud Shell** pelo ícone de terminal no topo do Console GCP.
2. **Conferência do contexto** (conta autenticada e projeto ativo).
3. **Uso do Git**: clone deste repositório e consulta do histórico.
4. **Operações com Cloud Storage**: criação de bucket, envio e listagem de arquivo.
5. **Limpeza** do bucket criado.

Todos os comandos estão em [`comandos.sh`](comandos.sh).

---

## Prints da Execução

### 1. Contexto do Cloud Shell
![Contexto do Cloud Shell](print-1.png)

### 2. Git no Cloud Shell
![Git no Cloud Shell](print-2.png)

### 3. Bucket e arquivo criados
![Bucket e arquivo](print-3.png)
