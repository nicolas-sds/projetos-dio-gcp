# Deploy no App Engine com Instance Class e Auto Scaling - GCP

Resolução do desafio da DIO para deploy de uma aplicação no App Engine com customização de instâncias e escalonamento.

---

## Principais Pontos Considerados

- **Runtime** `python313` no ambiente padrão, com uma API Flask simples.
- **Instance class** `F2`, em vez da `F1` padrão.
- **Auto scaling** de 0 a 3 instâncias: sem tráfego não há instância ligada, e o teto limita o custo.

---

## Passo a Passo

```bash
cd app-engine
gcloud services enable appengine.googleapis.com cloudbuild.googleapis.com
gcloud app create --region=us-central   # apenas uma vez; a região não pode ser alterada depois
gcloud app deploy app.yaml
gcloud app browse
```

---

## Prints da Configuração

### 1. Deploy no Cloud Shell
![Deploy](print-1.png)

### 2. Versão com instance class F2
![Versão](print-2.png)

### 3. Aplicação respondendo
![Aplicação](print-3.png)

---

## Limpeza

Em **App Engine > Configurações**, desativar o aplicativo.
