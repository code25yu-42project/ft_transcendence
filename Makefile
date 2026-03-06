# Makefile definition
NAME=ft_transcendence

# Read .env file
include ./.env
export $(shell sed 's/=.*//g' .env)

# Default target
all: setup up

# Create a directory in the user's home directory to store WordPress data
# Create a directory in the user's home directory to store MariaDB data
# Build and run containers defined by Docker Compose (using ./docker-compose.yml and ./.env)
up:
	@echo "🐳 Starting Docker containers"
	@echo "Ports: frontend=${FRONTEND_PORT}, backend=${BACKEND_PORT}"
	mkdir -p ${DATA_PATH}
	docker compose -f ./docker-compose.yml --env-file ./.env up --build

game-cli:
	@docker-compose exec backend npx tsx scripts/game-cli.ts $(ARGS)

# -f ./docker-compose.yml : Specify the Compose file path (default: ./docker-compose.yml)
# --env-file ./.env : Specify the path to the .env file.
# up : Command to create and start containers.
# --build : Rebuild images even if they already exist (needed when Dockerfile changes)
# -d : Run in detached mode.

# Stop containers started by Docker Compose (stops all running containers)
down:
	docker compose -f ./docker-compose.yml down

# Remove containers and volumes started by Docker Compose
clean:
	docker compose -f ./docker-compose.yml down -v
	rm -rf ${DATA_PATH}

# Remove all unused data, images, and containers from Docker
fclean: clean
	docker system prune -af

re: fclean all

# Environment setup and file validation
setup:
	@echo "🔧 ft_transcendence environment setup"
	@echo "================================"
	@echo "Project: ${PROJECT_NAME}"
	@echo "User: ${LOGIN}"
	@echo "Environment: ${NODE_ENV}"
	@echo "================================"
	@echo ""
	@echo "📝 Validating environment variable files:"
	@if [ -f ".env" ]; then \
		echo "  ✅ ./.env (Docker & Makefile settings)"; \
	else \
		echo "  ❌ ./.env file is missing!"; \
		exit 1; \
	fi
	@if [ -f "backend/.env" ]; then \
		echo "  ✅ backend/.env (Backend settings)"; \
	else \
		echo "  ❌ backend/.env file is missing!"; \
		echo "     Please create backend/.env."; \
		exit 1; \
	fi
	@if [ -f "frontend/.env" ]; then \
		echo "  ✅ frontend/.env (Frontend settings)"; \
	else \
		echo "  ❌ frontend/.env file is missing!"; \
		echo "     Please create frontend/.env."; \
		exit 1; \
	fi
	@echo ""
	@echo "📂 Creating required directories:"
	@mkdir -p ${DATA_PATH}
	@echo "  ✅ Data directory: ${DATA_PATH}"
	@echo ""
	@echo "✅ Environment setup complete!"

# Check environment status
status:
	@echo "📋 ft_transcendence status check"
	@echo "================================"
	@echo ""
	@echo "🔧 Environment variables:"
	@echo "  Project name: ${PROJECT_NAME}"
	@echo "  User: ${LOGIN}"
	@echo "  Environment mode: ${NODE_ENV}"
	@echo "  Data path: ${DATA_PATH}"
	@echo ""
	@echo "🌐 Port settings:"
	@echo "  Frontend: ${FRONTEND_PORT} (HTTP), ${FRONTEND_SSL_PORT} (HTTPS)"
	@echo "  Backend: ${BACKEND_PORT}"
	@echo ""
	@echo "📁 Environment files:"
	@if [ -f ".env" ]; then echo "  ✅ ./.env"; else echo "  ❌ ./.env"; fi
	@if [ -f "backend/.env" ]; then echo "  ✅ backend/.env"; else echo "  ❌ backend/.env"; fi
	@if [ -f "frontend/.env" ]; then echo "  ✅ frontend/.env"; else echo "  ❌ frontend/.env"; fi
	@echo ""
	@echo "🐳 Docker status:"
	@docker compose ps 2>/dev/null || echo "  🛑 No containers are running"

# Development environment guide
dev-guide:
	@echo "🚀 Development environment run guide"
	@echo "================================"
	@echo ""
	@echo "1️⃣ Environment validation:"
	@echo "   make status"
	@echo ""
	@echo "2️⃣ Run local development:"
	@echo "   Terminal 1 (Backend): cd backend && npm run dev"
	@echo "   Terminal 2 (Frontend): cd frontend && npm run dev"
	@echo ""
	@echo "3️⃣ Run Docker:"
	@echo "   make all"
	@echo ""
	@echo "🌐 Access URLs:"
	@echo "   Development mode:"
	@echo "     - Frontend: http://localhost:5173"
	@echo "     - Backend: http://localhost:3000"
	@echo "   Docker mode:"
	@echo "     - Frontend: http://localhost:${FRONTEND_PORT} (HTTP), https://localhost:${FRONTEND_SSL_PORT} (HTTPS)"
	@echo "     - Backend: http://localhost:${BACKEND_PORT}"

# Help
help:
	@echo "📚 ft_transcendence Makefile usage"
	@echo "===================================="
	@echo ""
	@echo "🏗️  Build & run:"
	@echo "   make all       - Run Docker after environment setup"
	@echo "   make up        - Build and run Docker containers"
	@echo "   make down      - Stop Docker containers"
	@echo ""
	@echo "🧹 Cleanup:"
	@echo "   make clean     - Remove containers and volumes"
	@echo "   make fclean    - Clean all Docker data"
	@echo "   make re        - Full rebuild"
	@echo ""
	@echo "⚙️  Management:"
	@echo "   make setup     - Environment setup and validation"
	@echo "   make status    - Check current status"
	@echo "   make dev-guide - Development environment guide"
	@echo ""
	@echo "❓ Other:"
	@echo "   make help      - Show this help"

.PHONY: all setup up down clean fclean re status dev-guide help game-cli