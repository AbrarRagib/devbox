# Linux Cheatsheet

## Navigation

```bash
pwd                          # Print working directory
cd ~                         # Go home
cd -                         # Go to previous directory
ls -lahF                     # List with details, hidden, human-readable
tree -L 2                    # Directory tree, 2 levels deep
find . -name "*.log"         # Find files by name
find . -type f -mtime -7     # Files modified in last 7 days
find . -size +100M           # Files larger than 100MB
locate <filename>            # Fast file search (uses db, run updatedb first)
```

---

## Files & Directories

```bash
cp -r src/ dest/             # Copy directory recursively
mv old new                   # Move or rename
rm -rf dir/                  # Remove directory (no undo!)
mkdir -p a/b/c               # Create nested directories
touch file.txt               # Create empty file / update timestamp
ln -s /path/to/file link     # Create symlink
ln -s /path/to/dir link/     # Symlink to directory
realpath link                # Resolve symlink to absolute path
stat file.txt                # File metadata (size, timestamps, permissions)
```

---

## Viewing Files

```bash
cat file.txt                 # Print entire file
less file.txt                # Paginate (q to quit, / to search)
head -20 file.txt            # First 20 lines
tail -20 file.txt            # Last 20 lines
tail -f file.log             # Follow new lines (live logs)
wc -l file.txt               # Count lines
wc -w file.txt               # Count words
diff file1 file2             # Compare two files
```

---

## Searching

```bash
grep "pattern" file.txt      # Search in file
grep -r "pattern" ./         # Search recursively
grep -i "pattern" file.txt   # Case-insensitive
grep -n "pattern" file.txt   # Show line numbers
grep -l "pattern" ./**       # Only show matching filenames
grep -v "pattern" file.txt   # Invert match (lines that DON'T match)
grep -E "regex" file.txt     # Extended regex
grep -c "pattern" file.txt   # Count matches

# ripgrep (faster, respects .gitignore)
rg "pattern"                 # Search current dir
rg -i "pattern"              # Case-insensitive
rg "pattern" -t py           # Search only Python files
```

---

## Permissions

```bash
chmod 755 file               # rwxr-xr-x
chmod 644 file               # rw-r--r--
chmod +x script.sh           # Make executable
chmod -R 755 dir/            # Recursive
chown user:group file        # Change owner
chown -R user:group dir/     # Recursive

# Numeric: 4=read, 2=write, 1=execute
# 7 = rwx, 6 = rw-, 5 = r-x, 4 = r--
```

---

## Processes

```bash
ps aux                       # All processes
ps aux | grep <name>         # Find a process
top                          # Interactive process viewer
htop                         # Better interactive viewer (if installed)
kill <PID>                   # Send SIGTERM (graceful stop)
kill -9 <PID>                # Send SIGKILL (force stop)
killall <name>               # Kill by name
pkill -f <pattern>           # Kill by command pattern
nohup cmd &                  # Run command immune to hangup
disown                       # Detach background job from shell
jobs                         # List background jobs
fg %1                        # Bring job 1 to foreground
bg %1                        # Send job 1 to background
```

---

## Networking

```bash
curl -I https://example.com   # HTTP headers only
curl -L https://example.com   # Follow redirects
curl -o file.txt <url>        # Save output to file
curl -X POST -d '{"k":"v"}' -H 'Content-Type: application/json' <url>

wget <url>                    # Download file
wget -r <url>                 # Recursive download

ping -c 4 example.com         # ICMP ping (4 packets)
traceroute example.com        # Route to host
dig example.com               # DNS lookup
nslookup example.com          # DNS lookup (simple)
host example.com              # DNS lookup (simple)
whois example.com             # Domain info

ss -tulnp                     # Listening ports
netstat -tulnp                # Same (older systems)
lsof -i :3000                 # What's using port 3000
nc -zv host 80                # TCP port check
ssh user@host -p 22           # SSH connect
scp file user@host:/path      # Copy file via SSH
rsync -avz src/ user@host:/dst # Sync directory
```

---

## Disk Usage

```bash
df -h                         # Disk space by filesystem
du -sh *                      # Size of each item in current dir
du -sh /* 2>/dev/null         # Size of each root dir
du -sh dir/ | sort -rh        # Sorted by size
ncdu                          # Interactive disk usage (if installed)
```

---

## Text Processing

```bash
sort file.txt                 # Sort lines
sort -r file.txt              # Reverse sort
sort -n numbers.txt           # Numeric sort
sort -u file.txt              # Sort and deduplicate
uniq                          # Remove consecutive duplicates
uniq -c                       # Count occurrences
cut -d',' -f1,3 file.csv      # Extract columns 1 and 3
awk '{print $2}' file.txt     # Print second field
awk -F',' '{print $1}' a.csv  # CSV: first column
sed 's/old/new/g' file.txt    # Replace all occurrences
sed -i 's/old/new/g' file.txt # In-place replacement
tr '[:lower:]' '[:upper:]'    # Uppercase stdin
paste file1.txt file2.txt     # Merge files side by side
```

---

## Cron

```bash
crontab -e                    # Edit your crontab
crontab -l                    # List your crontab
crontab -r                    # Remove your crontab
```

### Cron syntax
```
┌─────── minute (0-59)
│ ┌───── hour (0-23)
│ │ ┌─── day of month (1-31)
│ │ │ ┌─ month (1-12)
│ │ │ │ ┌ day of week (0-7, 0 and 7 = Sunday)
│ │ │ │ │
* * * * * command

0 9 * * 1-5   /path/to/script.sh   # Weekdays at 9am
*/15 * * * *  /path/to/script.sh   # Every 15 minutes
0 0 1 * *     /path/to/script.sh   # First of every month
@reboot       /path/to/script.sh   # On system startup
```

---

## Archives

```bash
tar -czf archive.tar.gz dir/      # Create compressed tarball
tar -xzf archive.tar.gz           # Extract tarball
tar -tzf archive.tar.gz           # List contents
tar -xzf archive.tar.gz -C /path  # Extract to a directory
zip -r archive.zip dir/           # Create zip
unzip archive.zip                  # Extract zip
unzip -l archive.zip               # List contents
```

---

## Environment Variables

```bash
env                               # Show all env vars
printenv HOME                     # Print one variable
export MY_VAR=value               # Set for current session
echo $MY_VAR                      # Read a variable
unset MY_VAR                      # Remove variable
source .env                       # Load a .env file
```
