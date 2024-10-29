help:
	@egrep -h '\s##\s' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m  %-30s\033[0m %s\n", $$1, $$2} '


##########
# Testing
##########
test-setup: ## setup env for testing
	@which parallel > /dev/null || brew install parallel
	@which helm > /dev/null || brew install helm

lint-helm: test-setup ## lint all helm charts
	@cd helm && ls . | grep -v ".md" | parallel "helm lint {} --quiet || (echo '\033[0;31m error \033[0m \n' && exit 1)"

test-helm: lint-helm ## run tests against helm charts