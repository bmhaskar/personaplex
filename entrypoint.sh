#!/bin/bash

# Run the backend server without SSL
exec /app/moshi/.venv/bin/python -m moshi.server
