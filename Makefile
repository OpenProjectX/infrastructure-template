SHELL := /bin/bash
.PHONY: check
check:
	@set -euo pipefail; \
	tofu fmt -recursive -check; \
	dir=$$(mktemp -d); trap 'rm -rf -- "$$dir"' EXIT; \
	for env in dev uat prod; do \
	  root=environments/$$env; \
	  tofu -chdir=$$root init -backend=false -input=false; \
	  tofu -chdir=$$root validate; \
	  tofu -chdir=$$root plan -lock=false -input=false -out="$$dir/$$env.plan" >/dev/null; \
	  tofu -chdir=$$root show -json "$$dir/$$env.plan" | python3 verify.py "$$env"; \
	done
