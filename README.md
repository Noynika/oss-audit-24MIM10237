# OSS Audit — Python
### Open Source Software Capstone Project | VITyarthi

| Field | Details |
|-------|---------|
| **Student Name** | Noynika Asrani|
| **Registration Number** | 24MIM10237|
| **Slot** | B22|
| **Chosen Software** | Python (PSF License) |
| **Course** | Open Source Software — Units 1–5 |

---

## About This Project

This repository contains the five shell scripts for the **Open Source Audit** capstone project. The chosen software for analysis is **Python** — a programming language born from community collaboration, governed by the Python Software Foundation, and licensed under the permissive PSF License v2.

---

## Repository Contents

```
oss-audit-[rollnumber]/
├── script1_system_identity.sh       # System info welcome screen
├── script2_package_inspector.sh     # FOSS package checker with case statement
├── script3_disk_auditor.sh          # Directory permissions and disk usage auditor
├── script4_log_analyzer.sh          # Log file keyword scanner
├── script5_manifesto_generator.sh   # Interactive open source manifesto generator
└── README.md                        # This file
```

---

## Script Descriptions

### Script 1 — System Identity Report
Displays a formatted welcome screen showing the Linux distribution name, kernel version, logged-in user, home directory, system uptime, current date/time, and the license covering both the OS and Python.

**Concepts used:** Variables, `echo`, command substitution `$()`, output formatting.

---

### Script 2 — FOSS Package Inspector
Checks whether the `python3` package is installed on the system. Detects whether the system uses RPM or DEB package management and queries accordingly. Uses a `case` statement to print a philosophy note about the package.

**Concepts used:** `if-then-else`, `case` statement, `rpm -qi` / `dpkg -l`, `grep` with pipe.

---

### Script 3 — Disk and Permission Auditor
Loops through a set of important system directories and Python installation paths, reporting their permissions, owner/group, and disk usage. Flags directories that don't exist and locates the Python binary.

**Concepts used:** `for` loop, arrays, `ls -ld`, `du -sh`, `awk`, `cut`.

---

### Script 4 — Log File Analyzer
Reads a log file line by line and counts occurrences of a keyword (default: `error`). Includes a do-while style retry mechanism if the specified file is not found. Prints the last 5 matching lines.

**Concepts used:** `while read` loop, `if-then`, counter variables, command-line arguments `$1`, `tail`, `grep`.

---

### Script 5 — Open Source Manifesto Generator
An interactive script that asks the user three questions and composes a personalised open source philosophy statement, saving it to a `.txt` file named after the current user.

**Concepts used:** `read` for user input, string concatenation, writing to file with `>` and `>>`, `date` command, alias concept demonstrated via a shell function.

---

## How to Run Each Script on Linux

### Prerequisites
- A Linux system (Ubuntu, Fedora, Debian, CentOS, or similar)
- Bash shell (version 4.0 or higher recommended)
- `python3` installed (for Script 2 and Script 3 to detect it)

### Step 1 — Clone the repository
```bash
git clone https://github.com//oss-audit-24MIM10237.git
cd oss-audit-24MIM10237
```

### Step 2 — Make all scripts executable
```bash
chmod +x *.sh
```

### Step 3 — Run each script

**Script 1 — System Identity Report**
```bash
./script1_system_identity.sh
```

**Script 2 — FOSS Package Inspector**
```bash
./script2_package_inspector.sh
```

**Script 3 — Disk and Permission Auditor**
```bash
./script3_disk_auditor.sh
```
> Note: Some directories like `/var/log` may require `sudo` for accurate size readings.
> ```bash
> sudo ./script3_disk_auditor.sh
> ```

**Script 4 — Log File Analyzer**
```bash
# Basic usage (searches for 'error' by default)
./script4_log_analyzer.sh /var/log/syslog

# With custom keyword
./script4_log_analyzer.sh /var/log/syslog warning

# On RPM-based systems (e.g., Fedora/CentOS)
./script4_log_analyzer.sh /var/log/messages error
```

**Script 5 — Open Source Manifesto Generator**
```bash
./script5_manifesto_generator.sh
```
Follow the three interactive prompts. Your manifesto will be saved as `manifesto_<yourusername>.txt` in the current directory.

---

## Dependencies

| Dependency | Purpose | Install (Ubuntu/Debian) | Install (Fedora/RHEL) |
|-----------|---------|------------------------|----------------------|
| `bash` | Run all scripts | Pre-installed | Pre-installed |
| `python3` | Detected by Scripts 2 & 3 | `sudo apt install python3` | `sudo dnf install python3` |
| `coreutils` | `du`, `df`, `date`, `cut` | Pre-installed | Pre-installed |
| `grep` | Log keyword search | Pre-installed | Pre-installed |

---

## Notes
- Scripts are tested on Ubuntu 22.04 LTS and Fedora 38.
- Script 2 auto-detects the package manager (RPM or DEB).
- Script 4 has a fallback mechanism — if the given log file is not found, it tries `/var/log/syslog` and `/var/log/messages` automatically.
- All scripts include inline comments explaining each section.

---

*Open Source Software Capstone Project — VITyarthi*
