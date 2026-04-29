#!/bin/bash
set -e

trivy fs --scanners vuln,secret,misconfig \
  --format table \
  --output trivy-report.txt .

echo "Trivy report generated: trivy-report.txt"
