# GT-BYTE 🇬🇹
> Portal de noticias tecnológicas guatemaltecas — Tecnología con alma chapina

---

## 📋 Descripción
GT-BYTE es un portal web de noticias tecnológicas enfocado en la audiencia guatemalteca y centroamericana. Cubre temas de IA, hardware, gaming, software e innovación.

## 🛠️ Tecnologías
- **Frontend:** HTML5, CSS3, JavaScript
- **Servidor web:** Nginx (Alpine)
- **Contenedor:** Docker
- **Orquestación:** Kubernetes (GKE)
- **CI/CD:** GitHub Actions
- **Cloud:** Google Cloud Platform (GCP)

---

## 🚀 Correr localmente con Docker

### Requisitos
- Docker instalado
- Docker Compose instalado

### Pasos

```bash
# 1. Clonar el repositorio
git clone https://github.com/TU_USUARIO/gt-byte.git
cd gt-byte

# 2. Construir y levantar el contenedor
docker-compose up --build

# 3. Abrir en el navegador
http://localhost
```

### Comandos útiles

```bash
# Ver contenedores corriendo
docker ps

# Ver logs del contenedor
docker logs gt-byte-web

# Detener contenedores
docker-compose down

# Reconstruir imagen
docker-compose up --build -d
```

---

## 📁 Estructura del proyecto

```
gt-byte/
├── Dockerfile              # Imagen Docker con nginx
├── docker-compose.yml      # Configuración local
├── .dockerignore           # Archivos excluidos del build
├── nginx/
│   └── nginx.conf          # Configuración del servidor web
├── src/
│   ├── index.html          # Página principal GT-BYTE
│   └── *.png               # Logos e imágenes
├── k8s/
│   ├── deployment.yaml     # Deployment de Kubernetes
│   ├── service.yaml        # Service con LoadBalancer
│   └── ingress.yaml        # Ingress controller
└── .github/
    └── workflows/
        └── ci-cd.yml       # Pipeline CI/CD GitHub Actions
```

---

## ☸️ Despliegue en Kubernetes (GKE)

```bash
# Aplicar los manifiestos de Kubernetes
kubectl apply -f k8s/

# Ver el estado del despliegue
kubectl get pods
kubectl get services

# Obtener la IP del LoadBalancer
kubectl get service gt-byte-service
```

---

## 🔄 Pipeline CI/CD

El pipeline de GitHub Actions se ejecuta automáticamente al hacer `push` a la rama `main`:

1. **Build** — Construye la imagen Docker
2. **Test** — Verifica que el contenedor responde correctamente
3. **Push** — Sube la imagen a Google Container Registry
4. **Deploy** — Despliega automáticamente en GKE

---

## 👥 Equipo
Proyecto Final — Sistemas Operativos II  
Universidad — 2026
