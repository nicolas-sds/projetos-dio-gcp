# Pipeline de CI/CD com Cloud Build e Terraform - GCP

Resolução do desafio da DIO para provisionamento de infraestrutura como código através de um pipeline no Google Cloud Build.

Baseado no [repositório de referência do instrutor](https://github.com/digitalinnovationone/terraform-gcp/tree/main/terraform-exemplo2).

---

## Principais Pontos Considerados

- **Nome da máquina** alterado para `cloudbbuildterraform`, como pede o desafio.
- **Estado remoto** do Terraform salvo no Cloud Storage (`<PROJECT_ID>-tfstate`), com versionamento.
- **Pipeline em três etapas**: `init`, `plan` e `apply`.
- **Conta de serviço dedicada** ao gatilho, apenas com os papéis necessários.

---

## Passo a Passo

1. No Cloud Shell, executar [`preparar.sh`](preparar.sh) (APIs, bucket de estado e conta de serviço).
2. Em **Cloud Build > Gatilhos**, conectar este repositório do GitHub.
3. Criar o gatilho com:
   - Evento: push na branch `main`
   - Filtro de arquivos incluídos: `cicd-cloudbuild-terraform/**`
   - Arquivo de configuração: `cicd-cloudbuild-terraform/cloudbuild.yaml`
   - Conta de serviço: `cloudbuild-terraform@<PROJECT_ID>.iam.gserviceaccount.com`
4. Fazer um push nesta pasta (ou clicar em **Executar** no gatilho).
5. Conferir o histórico do build, a VM no Compute Engine e o estado no bucket.

---

## Prints da Configuração

### 1. Bucket do estado
![Bucket do estado](print-1.png)

### 2. Gatilho do Cloud Build
![Gatilho](print-2.png)

### 3. Build concluído
![Build concluído](print-3.png)

### 4. VM criada
![VM criada](print-4.png)

### 5. Arquivo de estado no Cloud Storage
![Estado no Storage](print-5.png)

---

## Limpeza

```bash
cd cicd-cloudbuild-terraform
export TF_VAR_project_id=$(gcloud config get-value project)
terraform init -backend-config="bucket=${TF_VAR_project_id}-tfstate"
terraform destroy
```
