DB_CONTAINER = pg_lab
DB_USER = dev_lab
DB_NAME = pg_lab

up:
	docker compose up -d

down:
	docker compose down

reset:
	docker compose down -v && docker compose up -d

migrate:
	for f in migrations/*.sql; do echo "Rodando $$f..."; docker exec -i $(DB_CONTAINER) psql -v ON_ERROR_STOP=1 -U $(DB_USER) -d $(DB_NAME) < "$$f" || exit 1; done

seed:
	for f in seeds/*.sql; do echo "Semeando $$f..."; docker exec -i $(DB_CONTAINER) psql -v ON_ERROR_STOP=1 -U $(DB_USER) -d $(DB_NAME) < "$$f"; done

psql:
	docker exec -it $(DB_CONTAINER) psql -U $(DB_USER) -d $(DB_NAME)
