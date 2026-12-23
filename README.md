# Evaluación Solemne II - DevOps Automatizado y Observable (Azure for Students)

Implementación de un flujo DevOps completo para el aprovisionamiento, configuración, despliegue continuo y monitoreo de una aplicación web en Python (Flask) sobre Microsoft Azure.

## Arquitectura y Stack Tecnológico
- **Nube:** Microsoft Azure (*Azure for Students*, región `chilecentral`, VM Ubuntu 22.04 LTS `Standard_B2ats_v2`).
- **Infraestructura como Código (IaC):** Terraform (`terraform/`).
- **Gestión de Configuración:** Ansible (`ansible/`), configurando entorno virtual Python, servicio `systemd` y Docker.
- **CI/CD:** GitHub Actions (`.github/workflows/ci-cd.yml`) con pruebas automatizadas (`pytest`) y despliegue continuo vía SSH utilizando *Repository Secrets*.
- **Monitoreo Open Source:** Prometheus, Node Exporter y Grafana desplegados con Docker Compose (`monitoring/`).

## Estrategia de Branching
- `main`: Rama productiva; cada integración dispara el pipeline completo de CI/CD.
- `develop`: Rama de integración previa a producción.
- `feature/*` y `docs/*`: Ramas de trabajo por componente integradas mediante Pull Requests.

## Seguridad y Buenas Prácticas
- Sin credenciales ni identificadores de suscripción hardcodeados en el repositorio.
- Archivos sensibles y de estado (`*.tfstate`, `.terraform/`, `ansible/inventory.ini`) excluidos mediante `.gitignore`.
- Llave SSH privada y datos de acceso gestionados exclusivamente como *Secrets* en GitHub (`AZURE_SSH_KEY`, `AZURE_VM_HOST`, `AZURE_VM_USER`).
