#!/bin/bash

apt update && apt upgrade -y
apt install -y python3 python3-dev python3-pip python3-venv

cd /bloodhound || return

python3 -m venv .venv
source .venv/bin/activate
pip install .

pip install pyinstaller
pyinstaller --onefile --name=bloodhound-ce-python bloodhound.py

deactivate
