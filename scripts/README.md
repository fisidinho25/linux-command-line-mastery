# Automation Scripts

## 1. multiply.sh — Interactive Multiplication Script
Prompts the user for two integers, calculates their product using Bash arithmetic expansion (**$((...))**), and prints the formatted result.

**Usage:**
~~~bash
chmod +x scripts/multiply.sh
./scripts/multiply.sh
~~~

**Example Output:**
~~~text
Enter First Number - 5
Enter Second Number - 4
The product of the two numbers 5 * 4 = 20
~~~

**Key Concepts Practiced:**
* **User Input (**read -p**):** Capturing interactive input into variables (**first**, **second**).
* **Variable Case Sensitivity:** Matching variable casing (**second** vs. **Second**) so parameter expansion resolves properly.
* **Arithmetic Expansion (**$((...))**):** Performing integer multiplication natively in Bash without backticks or single-quoted literal strings.
* **File Permissions (**chmod +x**):** Granting execute permission before running **./scripts/multiply.sh**.
## 2. setup_workspace.sh — Idempotent Workspace Setup
Creates nested workspace directories and a timestamped manifest file safely, allowing repeated runs without errors.

## 3. system_health.sh — System Health Monitor
Captures disk, memory, and process metrics into variables, compares them against thresholds, and returns exit codes.
