# 🧰 Capstone Project – Bash Scripting Suite for System Maintenance

### 👨‍💻 Student Details
**Name:** T.S.Kaushik  
**Course:** B.Tech, CSIT, 7th Semester  
**Subject:** Linux System Programming (Capstone Project)  
**Submission Date:** 09/11/2025  

---

## 🎯 Objective
In this project, I created a set of Bash scripts to automate common Linux system maintenance work like taking backups, running updates, cleaning temp files, and monitoring logs.  
All the scripts are integrated into one main menu so that each operation can be run easily from a single place.

---

## 🗂️ Files Included
| File Name | Description |
|------------|-------------|
| **backup.sh** | Creates a compressed backup of the Documents folder and saves it inside the Backups directory. |
| **update_cleanup.sh** | Updates the system, removes old packages, and cleans temporary files. |
| **log_monitor.sh** | Scans system logs for errors or warnings and stores results in `log_alerts.txt`. |
| **menu.sh** | Provides a menu-driven interface to run all scripts from one place. |

---

## 🧩 How to Run
### Step 1: Make all scripts executable
```bash
chmod +x *.sh
