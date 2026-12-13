.PHONY: publish

publish:
	@set -eu; \
	test -z "$$(git status --porcelain)" || { echo 'Commit or discard working-tree changes before deploying.' >&2; exit 1; }; \
	test "$$(git branch --show-current)" = main || { echo 'Deploy from the main branch.' >&2; exit 1; }; \
	git fetch --quiet origin main; \
	test "$$(git rev-parse HEAD)" = "$$(git rev-parse origin/main)" || { echo 'Push main before deploying.' >&2; exit 1; }; \
	commit=$$(git rev-parse HEAD); \
	gh workflow run deploy.yaml --ref main -f mode=deploy -f commit="$$commit"

.PHONY: preflight
preflight:
	@../platform-stack/scripts/preflight "$(CURDIR)"
