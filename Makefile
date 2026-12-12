SHELL := /bin/bash
.PHONY: test rsa kem dsa tamper benchmark
test:
	bash tests/validate.sh
rsa:
	bash labs/01-rsa/run.sh
kem:
	bash labs/02-ml-kem/run.sh
dsa:
	bash labs/03-ml-dsa/run.sh
tamper:
	bash labs/04-tamper-detection/run.sh
benchmark:
	bash benchmarks/benchmark.sh
