.PHONY: BUILD UP DOWN CLEAN
DOCKER_COMPOSE := docker-compose -f django-notes-app/docker-compose.yml
OS := $(shell uname)
SERVICE_NAME := web
BUILD:
ifeq ($(OS),Linux)
	@echo "Building for Linux"
	$(DOCKER_COMPOSE) build
endif
ifeq ($(OS),darwin)
	@echo "buiding on darwin"
	$(DOCKER_COMPOSE) build   
endif
ifeq ($(OS),windows_NT)
	@echo "building on windows"
	# SHELL := cmd.exe 
endif

UP:

ifeq  ($(OS),Linux) 
	@echo "running for Linux"
	$(DOCKER_COMPOSE) up -d
endif

ifeq ($(OS),darwin)
	@echo "running for MacOS"
	$(DOCKER_COMPOSE) up -d
endif

DOWN:
	$(DOCKER_COMPOSE) down

CLEAN:
	$(DOCKER_COMPOSE) rm -f
	docker system prune -f
       	 

