# Cluster GKE e Microservices Demo - GCP

Resolução do desafio da DIO para criação de um cluster Kubernetes (GKE) e implantação dos microsserviços de exemplo.

Aplicação utilizada: [Online Boutique (microservices-demo)](https://github.com/GoogleCloudPlatform/microservices-demo).

---

## Principais Pontos Considerados

- **GKE Autopilot**, sem gerenciamento manual de nós.
- **Manifestos oficiais** do repositório do Google (`release/kubernetes-manifests.yaml`).
- **Exclusão do cluster** logo após os prints, para evitar custo.

---

## Passo a Passo

1. No Cloud Shell, executar [`deploy.sh`](deploy.sh).
2. Abrir no navegador o `EXTERNAL-IP` do serviço `frontend-external`.

---

## Prints da Configuração

### 1. Cluster criado
![Cluster](print-1.png)

### 2. Pods em execução
![Pods](print-2.png)

### 3. Loja no navegador
![Loja](print-3.png)

---

## Limpeza

Executar [`limpar.sh`](limpar.sh).
