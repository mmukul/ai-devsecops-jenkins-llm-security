pipeline {
    agent any

    environment {
        OLLAMA_MODEL = "llama3.2:3b"
        OLLAMA_URL = "http://localhost:11434/api/generate"
    }

    stages {

        stage('Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('Install Python Dependencies') {
            steps {
                sh '''
                python3 -m venv venv
                . venv/bin/activate
                pip install --upgrade pip
                pip install -r requirements.txt
                '''
            }
        }

        stage('SCA, Secret and Misconfig Scan with Trivy') {
            steps {
                sh '''
                trivy fs --scanners vuln,secret,misconfig \
                  --format table \
                  --output trivy-report.txt .
                '''
            }
        }

        stage('LLM Security Checks') {
            steps {
                sh '''
                . venv/bin/activate
                python llm-security/llm_security_check.py
                '''
            }
        }

        stage('Archive Security Reports') {
            steps {
                archiveArtifacts artifacts: 'trivy-report.txt,llm-security-report.txt', fingerprint: true
            }
        }
    }

    post {
        always {
            echo 'AI DevSecOps pipeline execution completed.'
        }

        failure {
            echo 'Pipeline failed. Review Trivy and LLM security reports.'
        }

        success {
            echo 'All security checks completed successfully.'
        }
    }
}
