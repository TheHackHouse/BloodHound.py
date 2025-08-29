#!/bin/bash

python -m venv .venv
source .venv/bin/activate
pip install .

pip install pyinstaller
pyinstaller --onefile --name=bloodhound-ce-python bloodhound.py

deactivate
