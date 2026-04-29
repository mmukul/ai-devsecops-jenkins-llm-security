# Demo Commands

## Ollama

```bash
ollama pull llama3.2:3b
ollama serve
```

## Python Setup

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

## LLM Security Test

```bash
python llm-security/llm_security_check.py
cat llm-security-report.txt
```

## Trivy Scan

```bash
chmod +x scripts/run_trivy_scan.sh
./scripts/run_trivy_scan.sh
cat trivy-report.txt
```

## Jenkins

Create a Jenkins Pipeline job and use the Jenkinsfile from this repository.
