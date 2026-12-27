PARSER_PYX := "src/streaming_form_data/_parser.pyx"

# Produce an HTML file with annotated Cython code
annotate:
    uv run cython --annotate {{ PARSER_PYX }} --output build/annotation.html

# Compile Cython extension to C
compile:
    uv run cython {{ PARSER_PYX }}

# Run development server for printing client input to the console
server:
    uv run python utils/server.py

# Run all the linters
lint: lint-ruff lint-mypy

# Lint code using Ruff
lint-ruff:
    uv run ruff check src/ tests/ examples/ scripts/

# Lint code using Mypy
lint-mypy:
    uv run mypy src/

# Run tests
test:
    uv run pytest tests/

# Run benchmark script
benchmark:
    uv run python scripts/benchmark.py
