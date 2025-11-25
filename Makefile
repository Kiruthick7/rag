# -----------------------------------------
#   RAG PROJECT MAKEFILE
#   Python 3.11.13
# -----------------------------------------

PYTHON = python3.11
VENV = .venv
ACTIVATE = source $(VENV)/bin/activate

# -----------------------------------------
# Create Virtual Environment
# -----------------------------------------
venv:
	$(PYTHON) -m venv $(VENV)
	@echo "Virtual environment created at $(VENV)."
	$(ACTIVATE) && pip install --upgrade pip
	@echo "Pip upgraded in virtual environment."
	@echo "To activate the environment, run: "source $(VENV)/bin/activate""

# -----------------------------------------
# Install Dependencies
# -----------------------------------------
install:
	$(ACTIVATE) && pip install -r requirements.txt
	@echo "All dependencies installed."

# -----------------------------------------
# Run Ingestion Script
# -----------------------------------------
ingest:
	$(ACTIVATE) && python ingest.py
	@echo "Ingestion complete."

# -----------------------------------------
# Run Streamlit App
# -----------------------------------------
run:
	$(ACTIVATE) && streamlit run app.py

# -----------------------------------------
# Format Code Using Black
# -----------------------------------------
format:
	$(ACTIVATE) && black .

# -----------------------------------------
# Clean Environment, Cache, and Chroma DB
# -----------------------------------------
clean:
	rm -rf $(VENV)
	rm -rf __pycache__
	rm -rf docs/chroma
	@echo "Cleaned environment and cache."

# -----------------------------------------
# Full Setup: Create venv + Install + Ingest
# -----------------------------------------
setup: venv install ingest
	@echo "Setup complete. Use 'make run' to start app."
