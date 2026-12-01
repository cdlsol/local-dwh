TARGET ?= dev
DBT_DIR := local_warehouse
DBT := uv run dbt
DBT_FLAGS = --project-dir $(DBT_DIR) --target $(TARGET)

.PHONY: init setup deps build bronze silver gold

init: setup
	$(DBT) deps --project-dir $(DBT_DIR)

setup:
	uv sync --locked

deps:
	$(DBT) deps --project-dir $(DBT_DIR)

build:
	$(DBT) build $(DBT_FLAGS)

bronze:
	$(DBT) build $(DBT_FLAGS) --select bronze

silver:
	$(DBT) build $(DBT_FLAGS) --select silver

gold:
	$(DBT) build $(DBT_FLAGS) --select gold