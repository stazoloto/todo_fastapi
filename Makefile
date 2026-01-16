.PHONY: postgres-up postgres-down db-shell venv install run migrate

# Запуск PostgreSQL в Docker
postgres-up:
	docker-compose up -d postgres

postgres-down:
	docker-compose down

# Подключение к БД
db-shell:
	docker-compose exec postgres psql -U todo_user -d todo_db

# Работа с venv
venv:
	python -m venv venv

install:
	source venv/bin/activate && pip install -r requirements.txt

# Запуск приложения
run:
	source venv/Scripts/activate && uvicorn app.main:app --host localhost --port 8080 --reload

# Миграции
migrate:
	source venv/Scripts/activate && alembic upgrade head

# Полный запуск
start: postgres-up migrate run

# Остановка
stop: postgres-down