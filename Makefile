.PHONY: install-make install-flake8 install-black format-py

install-make:
	sudo apt-get update && sudo apt-get install -y make

install-flake8:
	pip3 install --user flake8 || pip3 install --user --break-system-packages flake8

install-black:
	pip3 install --user black || pip3 install --user --break-system-packages black

format-py:
	python3 -m black . --line-length=120 --extend-exclude="migrations"
	python3 -m flake8 . --exclude=.git,__pycache__,.venv,venv,migrations --max-line-length=120 --extend-ignore=E203,W503
