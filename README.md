# Log Analyzer Automation 🚀

A Bash-based DevOps tool designed to automatically parse, analyze, and extract insights from web server log files.

## Features
- **Sanity Checks:** Validates input arguments and ensures the log file exists before execution.
- **IP Traffic Analysis:** Identifies the most active IP addresses hitting the server.
- **Page Request Tracking:** Extracts and counts the most requested URLs.
- **HTTP Status Monitoring:** Summarizes HTTP response codes to monitor server health.

## How to Run
1. Make the script executable:
   ```bash
   chmod +x log_analyzer.sh```
2. Run the script by passing a log file as an argument:
   ```bash
   ./log_analyzer.sh <path_to_log_file>```
3. (Optional) Export the report to a text file using I/O redirection:
   ```bash
   ./log_analyzer.sh test.log > script_report.txt```

