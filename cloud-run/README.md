# Deploy de Container no Cloud Run - GCP

Resolução do desafio da DIO para compilação e deploy de uma aplicação em container no Cloud Run, configurando CPU e memória.

---

## Principais Pontos Considerados

- **Imagem** `python:3.13-slim`, executada com usuário sem privilégios.
- **Compilação** no Cloud Build e armazenamento no Artifact Registry.
- **Recursos**: 1 vCPU e 512 MiB, de 0 a 2 instâncias.
- **Acesso público** (`--allow-unauthenticated`), apenas para demonstração.

---

## Passo a Passo

No Cloud Shell, executar [`deploy.sh`](deploy.sh).

---

## Prints da Configuração

### 1. Build da imagem
![Build](print-1.png)

### 2. CPU e memória do serviço
![Recursos](print-2.png)

### 3. Aplicação respondendo
![Aplicação](print-3.png)

---

## Limpeza

```bash
gcloud run services delete app-cloud-run --region=us-central1
gcloud artifacts repositories delete dio-lab --location=us-central1
```
