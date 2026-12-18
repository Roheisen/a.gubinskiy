.PHONY: check dump
DB=a.gubinskiy
PSQL=psql -X -v ON_ERROR_STOP=1 -U postgres -d "$(DB)"
check:
	@set -e; for f in queries/*.sql; do echo "=== $$f ==="; cat "$$f" | $(PSQL); done
dump:
	pg_dump --no-owner --no-privileges --clean --if-exists --create -U postgres -d "$(DB)" > a.gubinskiy.sql
