python3 scripts/harness/check_decision_records.py && echo "RECORDS OK"
mvn -B -q spotless:check -pl openmetadata-k8s-operator && echo "SPOTLESS OK"
