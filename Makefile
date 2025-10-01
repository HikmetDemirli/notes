.PHONY: makemigrations migrate run test lint format shell

makemigrations:
	@echo "📦 Making migrations..."
	python manage.py makemigrations

migrate:
	@echo "🛠 Applying migrations..."
	python manage.py migrate

run:
	@echo "🚀 Running server..."
	python manage.py runserver 0.0.0.0:8000

test:
	@echo "🧪 Running tests..."
	python manage.py test

lint:
	@echo "🔍 Linting code..."
	ruff .

format:
	@echo "🎨 Formatting code..."
	black .

shell:
	@python manage.py shell
