.PHONY: db check dump down
DB=a.gubinskiy
PSQL=docker compose exec -T db psql -X -v ON_ERROR_STOP=1 -U postgres -d "$(DB)"
db:
	docker compose up -d --wait db
check:
	@set -e; for f in queries/*.sql; do echo "=== $$f ==="; cat "$$f" | $(PSQL); done
dump:
	docker compose exec -T db pg_dump --no-owner --no-privileges --clean --if-exists --create -U postgres -d "$(DB)" > a.gubinskiy.sql
down:
	docker compose down
