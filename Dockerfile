FROM python:3.12-slim as builder

ENV POETRY_NO_INTERACTION=1 \
    POETRY_VIRTUALENVS_IN_PROJECT=true \
    POETRY_HOME="/opt/poetry" \
    VENV_PATH="/opt/pysetup/.venv" \
    PATH="$POETRY_HOME/bin:$VENV_PATH/bin:$PATH"

WORKDIR /app

RUN curl -sSL https://install.python-poetry.org | python3 -

COPY pyproject.toml poetry.lock* ./

COPY --from=builder /opt/pysetup/.venv /opt/pysetup/.venv

ENV VENV_PATH="/opt/pysetup/.venv" \
    PATH="$VENV_PATH/bin:$PATH"

WORKDIR /app

COPY . .

CMD ["python", "app.py"]