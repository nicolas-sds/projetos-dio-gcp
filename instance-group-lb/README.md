# Instance Template, Instance Group e Load Balancer - GCP

Resolução do desafio da DIO para criação de um grupo gerenciado de instâncias atrás de um Load Balancer HTTP.

---

## Principais Pontos Considerados

- **Instance Template** com Nginx instalado na inicialização; cada VM responde com o próprio nome.
- **Managed Instance Group** com autoscaling de 2 a 3 VMs (alvo de 60% de CPU) e health check.
- **Load Balancer HTTP externo global**.
- **Firewall restrito**: as VMs aceitam tráfego apenas das faixas do Load Balancer e do health check.

---

## Passo a Passo

1. No Cloud Shell, executar [`criar.sh`](criar.sh).
2. Aguardar os backends ficarem íntegros em **Serviços de rede > Balanceamento de carga**.
3. Acessar o IP do Load Balancer e atualizar a página para ver VMs diferentes respondendo.

---

## Prints da Configuração

### 1. Instance Template
![Instance Template](print-1.png)

### 2. Instance Group
![Instance Group](print-2.png)

### 3. Load Balancer com backends íntegros
![Load Balancer](print-3.png)

### 4. Resposta no navegador
![Resposta](print-4.png)

---

## Limpeza

O Load Balancer é cobrado enquanto existir. Executar [`limpar.sh`](limpar.sh) após os prints.
