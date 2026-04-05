# ☁️ Oracle Cloud Infrastructure as Code (IaC)

Este proyecto automatiza el despliegue de una infraestructura escalable en **Oracle Cloud (OCI)** utilizando **Terraform**. Se ha diseñado siguiendo las mejores prácticas de DevOps, manteniendo la seguridad de las credenciales y la modularidad del código.

## 🏗️ Estado del Proyecto: Fase 1 (Networking)
Se ha completado el despliegue de la capa de red base, que incluye:
- **Virtual Cloud Network (VCN):** Red privada virtual segmentada.
- **Internet Gateway:** Punto de acceso para conectividad externa.
- **Security & Routing:** Configuración de tablas de ruta y subredes públicas.

## 📂 Estructura del Proyecto
Basado en la organización actual de archivos:

- `.terraform/`: Binarios y proveedores instalados por Terraform.
- `keys/`: Almacén seguro para llaves API de Oracle (Ignorado por Git).
- `.gitignore`: Configuración de exclusión para archivos sensibles y temporales.
- `LICENSE`: Términos de uso del proyecto.
- `network.tf`: Configuración de conectividad (Internet Gateway, Route Tables).
- `vcn.tf`: Definición principal de la Red Virtual y Subredes.
- `outputs.tf`: Definición de salidas de datos técnicos.
- `variables.tf`: Definición de parámetros (OCIDs y regiones - Ignorado por Git).
- `terraform.tfstate`: Estado actual de la infraestructura gestionada.

## 🛠️ Tecnologías
- **Terraform v1.2.9**: Orquestación.
- **OCI Provider v8.8.0**: Driver de comunicación con Oracle Cloud.
- **Entorno Local**: macOS Catalina sobre iMac Late 2012.

## 🚀 Próximos Pasos
- **Fase 2:** Despliegue de Instancia de Cómputo (Compute VM).
- **Fase 3:** Automatización con **Ansible** para configuración de software.