.PHONY:

.DEFAULT: help

## Help target
help: ## Show this help message
	@grep -E '^[a-z]+:.*##' $(MAKEFILE_LIST) \
		| sort \
		| awk 'BEGIN {FS=":.*##"}; { printf "\033[36m%-25s\033[0m %s\n", $$1, $$2 }'

## Install dependencies
install: ## Install Python dependencies
	pip install -r requirements.txt

## Run the application
run: ## Start the Flask application
	python app.py

## Run scraper directly
scrape: ## Run the scraper script
	python main.py

## Run tests
test: ## Run the test suite
	python -m pytest tests/ -v

## Lint
lint: ## Run flake8 linter
	flake8 . --count --statistics

## Format code
format: ## Format code with black
black .

## Clean caches
clean: ## Remove pyc files and __pycache__ directories
	find . -type f -name '*.pyc' -delete
	find . -type d -name '__pycache__' -exec rm -rf {} +


.PHONY: help install run scrape test lint format clean
