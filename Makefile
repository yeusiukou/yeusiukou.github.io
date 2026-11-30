# Loads .env (HUGO_PARAMS_RESUMEDOCID) before running Hugo.
ENV = set -a; [ -f .env ] && . ./.env; set +a;

.PHONY: serve build
serve:
	@$(ENV) hugo server --disableFastRender

build:
	@$(ENV) hugo --minify --gc
