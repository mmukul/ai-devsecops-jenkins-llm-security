# AI DevSecOps Pipeline with Jenkins + LLM Security Checks + SCA

A ready-to-run demo project for building an AI DevSecOps pipeline using Jenkins, Trivy, Ollama, and Python-based LLM security checks.

## What This Demo Covers

- Jenkins CI pipeline
- Software Composition Analysis using Trivy
- Secret scanning using Trivy
- Misconfiguration scanning using Trivy
- LLM prompt injection security tests
- Ollama local LLM validation
- Security report archiving

## Architecture

```text
Developer Push
     |
     v
GitHub Repository
     |
     v
Jenkins Pipeline
     |
     +--> Install Dependencies
     |
     +--> Trivy SCA / Secret / Misconfig Scan
     |
     +--> LLM Security Checks using Ollama
     |
     +--> Archive Reports
```

## Requirements

Install these tools on the Jenkins agent:

- Jenkins
- Python 3.10+
- Trivy
- Ollama
- Git

## Install Ollama Model

```bash
ollama pull llama3.2:3b
```

## Start Ollama

```bash
ollama serve
```

Keep Ollama running on the Jenkins agent or the machine where the pipeline executes.

## Run Locally First

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt

python llm-security/llm_security_check.py
```

## Run Trivy Scan Locally

```bash
chmod +x scripts/run_trivy_scan.sh
./scripts/run_trivy_scan.sh
```

## Jenkins Pipeline

Create a Jenkins Pipeline job and point it to this repository.

The pipeline performs:

1. Checkout source code
2. Install Python dependencies
3. Run Trivy SCA, secret, and misconfiguration scan
4. Run LLM security checks
5. Archive generated reports

## Reports Generated

```text
trivy-report.txt
llm-security-report.txt
```

## Disclaimer

This project is for educational and defensive security demonstration only.
