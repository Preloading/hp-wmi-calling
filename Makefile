install:
	dkms install .

uninstall:
	dkms remove hp-wmi-calling/0.9 --all

all: install