# ZvA Scalable Architecture

A highly available, containerized, and scalable web application showcasing a stateless backend architecture with load balancing.

## 📌 Overview

This project demonstrates a production-ready horizontal scaling implementation. It utilizes a centralized **Nginx Load Balancer** to evenly distribute incoming user traffic across multiple identical **Stateless Go Application Instances**.

By keeping the application instances stateless (the client maintains the game state), the system achieves seamless horizontal scaling and robust failover mechanisms, ensuring zero downtime even during node failures.

## 🏗️ Architecture

The system is built on three core pillars:

1. **Scalable**: Stateless backend application servers that can be scaled horizontally on demand.
2. **Reliable**: Automated failover routing handled by the load balancer. If an instance goes down, traffic is immediately redirected to healthy nodes.
3. **Secure**: Nginx serves as the single entry point, managing incoming traffic and isolating the internal application servers from direct public access.

## 🚀 Tech Stack

- **Web Server / Reverse Proxy:** Nginx (Alpine)
- **Backend Service:** Go (`net/http`)
- **Containerization:** Docker & Docker Compose
- **Frontend:** HTML/JS/CSS

## 📂 Project Structure

| File                 | Description                                                                 |
| -------------------- | --------------------------------------------------------------------------- |
| `main.go`            | The core stateless backend application built in Go.                         |
| `index.html`         | The frontend user interface that maintains the application state.           |
| `nginx.conf`         | Configuration file for the Nginx Load Balancer (Round Robin algorithm).     |
| `Dockerfile`         | Multi-stage build instructions for the Go application.                      |
| `docker-compose.yml` | Orchestrates the deployment of the Load Balancer and the backend instances. |

## 🛠️ How to Run

Ensure you have **Docker** and **Docker Compose** installed on your machine.

1. Navigate to the project directory in your terminal.
2. Build and start the containers in detached mode using Docker Compose:
   ```bash
   docker-compose up -d --build
   ```
3. Access the application by opening your browser and navigating to:
   ```text
   http://localhost:8080
   ```
4. As you interact with the application, you can observe the UI to see which specific backend instance (e.g., `instance-1`, `instance-2`) processed your current request, demonstrating the active traffic distribution.

## 🛑 Stopping the Application

To safely stop and remove the running containers, execute:

```bash
docker-compose down
```

---

_Developed by RASHAQA NASHWAN MOYA (103012300058)_
