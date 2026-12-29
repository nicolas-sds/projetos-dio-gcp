# Primeira VPC e Máquina Virtual pelo Console - GCP

Resolução do desafio da DIO para criação de uma rede VPC e de uma máquina virtual no Compute Engine.

---

## Principais Pontos Considerados

- **VPC em modo personalizado**, com uma única sub-rede (`10.10.0.0/24`) em `us-central1`.
- **Firewall restrito**: SSH apenas pela faixa do IAP (`35.235.240.0/20`); HTTP liberado somente para a tag `http-server`.
- **VM pequena** (`e2-micro`) para manter o custo baixo.

---

## Passo a Passo (Console)

1. **Rede VPC > Redes VPC > Criar rede VPC**: nome `vpc-lab`, sub-rede `subnet-lab`, região `us-central1`, faixa `10.10.0.0/24`.
2. **Firewall**: criar `vpc-lab-allow-ssh-iap` (tcp:22) e `vpc-lab-allow-http` (tcp:80, tag `http-server`).
3. **Compute Engine > Criar instância**: `vm-lab`, zona `us-central1-a`, `e2-micro`, Debian 12, rede `vpc-lab`, tag `http-server`.
4. Instalar o Nginx pelo SSH (`sudo apt-get update && sudo apt-get install -y nginx`) e abrir o IP externo no navegador.

O equivalente por linha de comando está em [`criar.sh`](criar.sh).

---

## Prints da Configuração

### 1. VPC e sub-rede
![VPC](print-1.png)

### 2. Regras de firewall
![Firewall](print-2.png)

### 3. Máquina virtual
![VM](print-3.png)

### 4. Página do Nginx pelo IP externo
![Nginx](print-4.png)

---

## Limpeza

Executar [`limpar.sh`](limpar.sh).
