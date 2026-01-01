#!/usr/bin/env bash
set -euo pipefail

echo "=== Testing python3 ==="
python3 -V

echo "=== Testing pip (python3-pip) ==="
python3 -m pip --version

echo "=== Testing venv (python3-venv) ==="
python3 -m venv venv_test

echo "Activating virtual environment..."
# For bash/zsh on Linux/macOS
source venv_test/bin/activate

echo "Python inside venv:"
python -V

echo "Pip inside venv:"
python -m pip --version

echo "Installing a tiny package in venv (requests)..."
python -m pip install --quiet requests
python -c "import requests; print('requests imported OK, version:', requests.__version__)"

echo "Deactivating venv..."
deactivate

echo "All tests completed successfully."
