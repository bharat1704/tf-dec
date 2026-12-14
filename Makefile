ENV ?= dev

.PHONY: fmt fmt-check validate plan apply

fmt:
	terraform fmt -recursive

fmt-check:
	terraform fmt -check -recursive

validate:
	@for dir in bootstrap environments/dev environments/prod modules/networking modules/security-iam modules/storage-rds modules/compute-ecs modules/observability modules/platform-stack; do \
		echo "==> Validating $$dir"; \
		terraform -chdir=$$dir init -backend=false -input=false >/dev/null && \
		terraform -chdir=$$dir validate; \
	done

plan:
	terraform -chdir=environments/$(ENV) plan

apply:
	terraform -chdir=environments/$(ENV) apply
