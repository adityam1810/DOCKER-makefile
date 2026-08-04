# 🐳 Docker Makefile Automation

A simple Makefile-based automation project for managing a Dockerized Django application using Docker Compose.

This repository demonstrates how a `Makefile` can simplify common Docker Compose commands such as building images, starting containers, stopping services, and cleaning up Docker resources.

Instead of repeatedly typing long Docker Compose commands, you can manage the application using simple commands like:

```bash
make BUILD
make UP
make DOWN
make CLEAN
```

---

## 📌 Overview

The Makefile defines reusable commands for managing the Docker environment of the `django-notes-app`.

The Docker Compose configuration used by the Makefile is located at:

```text
django-notes-app/docker-compose.yml
```

The Makefile automatically detects the operating system using:

```make
OS := $(shell uname)
```

Based on the detected operating system, it runs the appropriate Docker Compose commands.

---

## 📂 Project Structure

```text
DOCKER-makefile/
│
├── Makefile
│
├── README.md
│
└── django-notes-app/
    ├── docker-compose.yml
    └── ...
```

> The `django-notes-app` directory should contain the Docker Compose configuration and the application files required to build and run the project.

---

## ⚙️ Prerequisites

Before running this project, make sure the following tools are installed:

* Docker
* Docker Compose
* Make

Verify the installations using:

```bash
docker --version
docker-compose --version
make --version
```

---

## 🚀 Usage

Clone the repository and navigate into the project directory:

```bash
git clone <your-repository-url>
cd DOCKER-makefile
```

### 1. Build the Docker Images

```bash
make BUILD
```

This executes:

```bash
docker-compose -f django-notes-app/docker-compose.yml build
```

The Makefile currently supports build detection for:

* Linux
* macOS

---

### 2. Start the Application

```bash
make UP
```

This starts the Docker Compose services in detached mode:

```bash
docker-compose -f django-notes-app/docker-compose.yml up -d
```

The containers will continue running in the background.

---

### 3. Stop the Application

```bash
make DOWN
```

This executes:

```bash
docker-compose -f django-notes-app/docker-compose.yml down
```

It stops and removes the containers and networks created by Docker Compose.

---

### 4. Clean Docker Resources

```bash
make CLEAN
```

This executes:

```bash
docker-compose -f django-notes-app/docker-compose.yml rm -f
docker system prune -f
```

This removes stopped service containers and prunes unused Docker resources.

> ⚠️ **Note:** `docker system prune -f` removes unused Docker resources system-wide, not only resources associated with this project. Use the `CLEAN` command carefully.

---

## 🛠️ Makefile Commands

| Command      | Description                                                   |
| ------------ | ------------------------------------------------------------- |
| `make BUILD` | Builds Docker images using Docker Compose                     |
| `make UP`    | Starts the application containers in detached mode            |
| `make DOWN`  | Stops and removes the Docker Compose environment              |
| `make CLEAN` | Removes stopped containers and prunes unused Docker resources |

---

## 💻 Operating System Support

The Makefile uses the following command to detect the operating system:

```make
OS := $(shell uname)
```

### Linux

Linux is supported for:

* `BUILD`
* `UP`
* `DOWN`
* `CLEAN`

### macOS

macOS/Darwin is supported for:

* `BUILD`
* `UP`
* `DOWN`
* `CLEAN`

### Windows

Windows-specific logic is currently included as a placeholder in the `BUILD` target but is not fully implemented.

Users running the project through WSL can use the Linux workflow.

---
<img width="1366" height="768" alt="Screenshot (339)" src="https://github.com/user-attachments/assets/d2b5376e-ecc4-4eaf-b786-7a616c6742f0" />

## 🎯 Purpose of This Project

The goal of this repository is to demonstrate how Makefiles can be used alongside Docker and Docker Compose to:

* Reduce repetitive Docker commands
* Create simple shortcuts for development workflows
* Manage container lifecycle operations
* Provide a consistent command interface
* Detect the operating system for platform-specific execution

---

## 🔧 Technologies Used

* Docker
* Docker Compose
* GNU Make
* Django
* Linux / macOS shell commands

---

## 📖 Example Workflow

A typical development workflow looks like this:

```bash
# Build Docker images
make BUILD

# Start containers
make UP

# Stop containers
make DOWN

# Clean unused Docker resources
make CLEAN
```

---

## 🚧 Future Improvements

Potential improvements for this project include:

* Add complete Windows support
* Support Docker Compose V2 (`docker compose`)
* Add a `RESTART` target
* Add a `LOGS` target
* Add a `STATUS` target
* Improve OS detection
* Add environment variable support
* Add Makefile help documentation

---

## 🤝 Contributions

Contributions, suggestions, and improvements are welcome. Feel free to fork the repository and submit a pull request.


This project is intended for learning and educational purposes.
