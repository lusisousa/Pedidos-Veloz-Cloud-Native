# 🚀 Pedidos Veloz - Cloud DevOps MVP

Projeto acadêmico de modernização da aplicação distribuída da **Loja
Veloz**, aplicando práticas modernas de Cloud DevOps, conteinerização e
orquestração com Kubernetes.

------------------------------------------------------------------------

## 🏗 Arquitetura

A aplicação é composta por:

-   API Gateway
-   Microsserviços (Pedidos, Pagamentos, Estoque)
-   PostgreSQL
-   Docker Compose (ambiente local)
-   Kubernetes (produção)
-   CI/CD (GitHub Actions)
-   Terraform (Infraestrutura como Código)

------------------------------------------------------------------------

## 🐳 Ambiente Local (Docker Compose)

Subir todos os serviços:

``` bash
docker compose up -d --build
```

Ver containers:

``` bash
docker ps
```

Acessar no navegador:

http://localhost:8080

------------------------------------------------------------------------

## ☸️ Kubernetes (Produção Simulada)

Aplicar todos os manifests:

``` bash
kubectl apply -f k8s/
```

Ver recursos criados:

``` bash
kubectl get pods
kubectl get deployments
kubectl get services
kubectl get hpa
```

------------------------------------------------------------------------

## 🔄 Estratégia de Deploy

Foi adotado **Rolling Update**, estratégia padrão do Kubernetes.

### Justificativa:

-   Zero downtime
-   Atualização gradual
-   Redução de risco durante deploys
-   Fácil rollback

------------------------------------------------------------------------

## 📈 Escalabilidade

Implementado **Horizontal Pod Autoscaler (HPA)**:

-   Escala entre 2 e 6 réplicas
-   Baseado em uso médio de CPU (70%)
-   Permite elasticidade durante picos de acesso

------------------------------------------------------------------------

## 🔐 Segurança

Boas práticas aplicadas:

-   Containers executando como usuário non-root
-   Resource requests e limits configurados
-   Uso de ConfigMaps para configurações
-   Uso de Secrets para dados sensíveis
-   Readiness e Liveness Probes configuradas

------------------------------------------------------------------------

## 🔍 Observabilidade (Proposta Arquitetural)

Para ambiente real em produção:

-   Prometheus → Métricas
-   Grafana → Dashboards
-   Loki → Logs centralizados
-   Jaeger → Tracing distribuído

------------------------------------------------------------------------

## 🏗 Infraestrutura como Código

Terraform preparado para provisionamento de cluster Kubernetes
gerenciado (ex: AWS EKS).

Benefícios: - Reprodutibilidade - Versionamento da infraestrutura -
Padronização entre ambientes

------------------------------------------------------------------------

## 🎯 Objetivo do Projeto

Reduzir risco de deploy, melhorar escalabilidade e aumentar a
confiabilidade da aplicação por meio de:

-   Automação
-   Orquestração com Kubernetes
-   CI/CD
-   Escalabilidade automática
-   Governança e boas práticas Cloud Native