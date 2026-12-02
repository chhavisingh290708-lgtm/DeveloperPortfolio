# Bash Scripts

Run from the repository's parent directory:

```bash
bash ShellScripts/hello.sh
bash ShellScripts/system_report.sh
mkdir -p sample_data
echo "portfolio demo" > sample_data/example.txt
bash ShellScripts/backup_demo.sh sample_data
```

The backup script copies a chosen directory into a new timestamped folder. Use it only on practice files while learning.
