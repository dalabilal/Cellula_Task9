
#!/bin/bash

# Cellula Technologies - MLOps Internship
# Assignments 01-11

# ==========================================
# Assignment 01 - Company Directory Structure
# ==========================================

mkdir -p Company/HR/Recruitment
mkdir -p Company/HR/Payroll

mkdir -p Company/Engineering/Development
mkdir -p Company/Engineering/Testing

mkdir -p Company/Marketing/SocialMedia
mkdir -p Company/Marketing/Campaigns

touch Company/company_info.txt

# Display complete directory structure
find Company -print

# Display current working directory
pwd

# List all files including hidden files
ls -laR Company

# ==========================================
# Assignment 02 - Employee Files Management
# ==========================================

# Create five employee files
touch Company/employee1.txt Company/employee2.txt Company/employee3.txt Company/employee4.txt Company/employee5.txt

# Write employee information
printf "Name: Ahmad Ali\nDepartment: HR\n" > Company/employee1.txt
printf "Name: Sara Khaled\nDepartment: HR\n" > Company/employee2.txt
printf "Name: Omar Hassan\nDepartment: Engineering\n" > Company/employee3.txt
printf "Name: Lina Saleh\nDepartment: Marketing\n" > Company/employee4.txt
printf "Name: Yazan Adel\nDepartment: Management\n" > Company/employee5.txt

# Copy employee1 and employee2 into HR
cp Company/employee1.txt Company/HR/
cp Company/employee2.txt Company/HR/

# Move employee3 into Engineering
mv Company/employee3.txt Company/Engineering/

# Move employee4 into Marketing
mv Company/employee4.txt Company/Marketing/

# Rename employee5 to manager
mv Company/employee5.txt Company/manager.txt

# Delete employee2 from HR
rm Company/HR/employee2.txt

# ==========================================
# Assignment 03 - Reading and Analyzing Files
# ==========================================

# Create Reports directory
mkdir -p Reports

# Create monthly report files
touch Reports/january.txt Reports/february.txt Reports/march.txt

# Write January report
cat > Reports/january.txt << 'REPORT'
January Monthly Report
Total employees: 20
New employees hired: 3
HR completed recruitment activities
Engineering started a new project
Marketing launched a social media campaign
Five training sessions were conducted
Customer satisfaction increased
Monthly revenue reached 15000
Three technical issues were resolved
The HR department updated employee records
Engineering completed software testing
Marketing published ten promotional posts
Two new clients joined the company
Employee performance reviews were completed
January operations finished successfully
REPORT

# Write February report
cat > Reports/february.txt << 'REPORT'
February Monthly Report
Total employees: 23
New employees hired: 2
HR organized employee interviews
Engineering developed new features
Marketing launched an advertising campaign
Four training sessions were conducted
Customer feedback was collected
Monthly revenue reached 18000
Two technical issues were resolved
The HR department reviewed applications
Engineering completed integration testing
Marketing increased online engagement
Three new clients joined the company
Employee attendance was monitored
February operations finished successfully
REPORT

# Write March report
cat > Reports/march.txt << 'REPORT'
March Monthly Report
Total employees: 25
New employees hired: 2
HR completed recruitment activities
Engineering released a software update
Marketing launched a new campaign
Six training sessions were conducted
Customer satisfaction improved
Monthly revenue reached 20000
Four technical issues were resolved
The HR department updated employee records
Engineering completed system testing
Marketing published new promotional content
Two new clients joined the company
Employee performance was evaluated
March operations finished successfully
REPORT

# Display complete January report
cat Reports/january.txt

# Display first five lines of February
head -n 5 Reports/february.txt

# Display last seven lines of March
tail -n 7 Reports/march.txt

# Count lines, words, and characters
wc -l -w -m Reports/january.txt Reports/february.txt Reports/march.txt

# Combine monthly reports into quarterly report
cat Reports/january.txt Reports/february.txt Reports/march.txt > Reports/quarterly_report.txt

# Display quarterly report
cat Reports/quarterly_report.txt

# ==========================================
# Assignment 04 - Finding Specific Files
# ==========================================

mkdir -p ProjectFiles
cd ProjectFiles

# Create 20 files with different extensions
touch notes1.txt notes2.txt notes3.txt readme.txt todo.txt
touch app.log system.log error.log access.log debug.log
touch server.conf app.conf db.conf
touch deploy.sh backup.sh clean.sh
touch data1.csv data2.csv data3.csv data4.csv

# Create the three directories and distribute some files
mkdir -p Backup Config Scripts
mv deploy.sh backup.sh clean.sh Scripts/
mv app.conf db.conf Config/
cp server.conf Config/server.conf
cp server.conf Backup/server.conf
mv data2.csv data3.csv Backup/

# Put some content in the log files (used for the ERROR search)
printf "INFO Server started\nERROR Failed to connect to database\nINFO Request received\n" > app.log
printf "WARNING Disk almost full\nERROR Out of memory\n" > system.log
printf "ERROR Permission denied\nERROR File not found\n" > error.log
printf "INFO User logged in\n" > access.log
printf "DEBUG Variable x = 5\n" > debug.log

# Make one file larger than 1KB
head -c 2048 /dev/zero | tr '\0' 'A' > notes1.txt

# Find all files ending with .txt
find . -type f -name "*.txt"

# Locate every file named server.conf
find . -type f -name "server.conf"

# Search for files larger than 1KB
find . -type f -size +1k

# Search for the word ERROR inside all log files and save results to errors.txt
grep -rn "ERROR" --include="*.log" . > errors.txt
cat errors.txt

cd ..

# ==========================================
# Assignment 05 - Permissions and Links Laboratory
# ==========================================

mkdir -p SecurityLab
cd SecurityLab

touch public.txt private.txt script.sh

# Set permissions
chmod 644 public.txt
chmod 600 private.txt
chmod 755 script.sh

# Display permissions in long listing format
ls -l

# Symbolic notation: owner read+write, others no access
chmod u=rw,g=,o= private.txt
ls -l private.txt

# Create a symbolic link and a hard link
ln -s script.sh script_link
ln public.txt public_backup

# Compare inode numbers and inspect the links
ls -li
stat public.txt public_backup
readlink script_link
ls -l script_link

cd ..

# ==========================================
# Assignment 06 - Redirection and Command Pipelines
# ==========================================

mkdir -p PipelineLab
cd PipelineLab

# Numbers from 1 to 100, one per line
seq 1 100 > numbers.txt

# Even and odd numbers
awk '$1 % 2 == 0' numbers.txt > even.txt
awk '$1 % 2 != 0' numbers.txt > odd.txt

# Count lines in both files and append to summary.txt
wc -l even.txt odd.txt >> summary.txt
cat summary.txt

# Redirect error messages of an invalid command into errors.log
invalidcommand 2> errors.log
cat errors.log

# Pipeline: the ten largest numbers
sort -nr numbers.txt | head -n 10

cd ..

# ==========================================
# Assignment 07 - Employee Database Processing
# ==========================================

mkdir -p DatabaseLab
cd DatabaseLab

cat > employees.csv << 'EOF'
ID,Name,Department,Salary
1,Ahmad Ali,HR,8500
2,Sara Khaled,HR,9200
3,Omar Hassan,Engineering,14000
4,Lina Saleh,Marketing,9800
5,Yazan Adel,Management,18000
6,Noor Haddad,Engineering,12500
7,Khaled Nasser,Engineering,10500
8,Rana Mansour,Marketing,7600
9,Tariq Samir,Finance,11000
10,Huda Younis,Finance,9900
11,Mazen Fares,HR,7200
12,Dina Rashed,Engineering,15500
13,Zaid Omar,Marketing,10200
14,Layla Karim,Management,20000
15,Fadi Jaber,Finance,8800
16,Maya Sabri,Engineering,9500
17,Hani Daoud,HR,8100
18,Reem Aziz,Marketing,8900
19,Samer Tamimi,Finance,13000
20,Aya Mahmoud,Engineering,10001
21,Basel Idris,Management,16500
EOF

# Extract only the names (skip the header)
cut -d',' -f2 employees.csv | tail -n +2 > names.txt
cat names.txt

# Sort employees alphabetically by name (header kept on top)
head -n 1 employees.csv
tail -n +2 employees.csv | sort -t',' -k2

# Display unique departments
cut -d',' -f3 employees.csv | tail -n +2 | sort -u

# Count employees in each department
cut -d',' -f3 employees.csv | tail -n +2 | sort | uniq -c

# Employees earning more than 10000 (complete records + header)
awk -F',' 'NR==1 || $4 > 10000' employees.csv > high_salary.csv
cat high_salary.csv

cd ..

# ==========================================
# Assignment 08 - Process Monitoring and Control
# ==========================================

mkdir -p ProcessLab
cd ProcessLab

# One script that prints its own name + timestamp every 5 seconds
cat > process1.sh << 'EOF'
#!/bin/bash
while true; do
    echo "$(basename "$0") - $(date '+%Y-%m-%d %H:%M:%S')"
    sleep 5
done
EOF

cp process1.sh process2.sh
cp process1.sh process3.sh
chmod +x process1.sh process2.sh process3.sh

# Run all three in the background and save their PIDs
./process1.sh > process1.log 2>&1 &
echo $! > processes.txt
./process2.sh > process2.log 2>&1 &
echo $! >> processes.txt
./process3.sh > process3.log 2>&1 &
echo $! >> processes.txt

cat processes.txt

# Display all running processes related to the scripts
ps aux | grep "[p]rocess[123].sh"
pgrep -af "process[123].sh"

# Inspect their resource consumption (CPU, memory, elapsed time)
ps -o pid,%cpu,%mem,etime,cmd -p $(paste -sd, processes.txt)

# Terminate process2.sh using its PID (2nd line in processes.txt)
PID2=$(sed -n 2p processes.txt)
kill $PID2
sleep 1

# Verify the remaining two are still running
ps -p $(sed -n 1p processes.txt),$(sed -n 3p processes.txt)
pgrep -af "process[123].sh"

# Terminate the remaining two
kill $(sed -n 1p processes.txt) $(sed -n 3p processes.txt)
sleep 1

# Confirm all three stopped (no output / "none running" means success)
pgrep -af "process[123].sh" || echo "All three processes have stopped"

cd ..

# ==========================================
# Assignment 09 - Automated Project Generator
# ==========================================

cat > project_generator.sh << 'EOF'
#!/bin/bash

read -p "Enter project name: " project_name
read -p "Enter number of required directories (minimum 4): " dir_count

# Reject empty project name
if [ -z "$project_name" ]; then
    echo "Error: project name cannot be empty."
    exit 1
fi

# Reject existing directory
if [ -d "$project_name" ]; then
    echo "Error: directory '$project_name' already exists."
    exit 1
fi

# Validate the number
if ! [[ "$dir_count" =~ ^[0-9]+$ ]] || [ "$dir_count" -lt 4 ]; then
    echo "Error: number of directories must be a number >= 4."
    exit 1
fi

# Main directory + the four required subdirectories
mkdir -p "$project_name"/{src,tests,docs,config}
created=4

# Extra directories if more than 4 were requested
for ((i = 5; i <= dir_count; i++)); do
    mkdir "$project_name/dir$i"
    created=$((created + 1))
done

# Required files
touch "$project_name/src/main.py"
touch "$project_name/tests/test_main.py"
touch "$project_name/docs/README.md"
touch "$project_name/config/settings.conf"

# Display the generated structure
echo "Generated structure:"
find "$project_name" | sort

echo "Success: project '$project_name' created with $created directories."
EOF

chmod +x project_generator.sh
./project_generator.sh

# ==========================================
# Assignment 10 - File Information Checker
# ==========================================

cat > file_checker.sh << 'EOF'
#!/bin/bash

read -p "Enter a file or directory path: " path

# Check that the path exists
if [ ! -e "$path" ]; then
    echo "Error: '$path' does not exist."
    exit 1
fi

if [ -f "$path" ]; then
    echo "Type: regular file"
    name=$(basename "$path")
    echo "Filename: $name"

    if [[ "$name" == *.* ]]; then
        echo "Extension: ${name##*.}"
    else
        echo "Extension: none"
    fi

    echo "Size: $(stat -c %s "$path") bytes"
    echo "Permissions: $(stat -c '%A (%a)' "$path")"
    echo "Number of lines: $(wc -l < "$path")"

elif [ -d "$path" ]; then
    echo "Type: directory"
    # find includes hidden entries
    files=$(find "$path" -mindepth 1 -maxdepth 1 -type f | wc -l)
    dirs=$(find "$path" -mindepth 1 -maxdepth 1 -type d | wc -l)
    echo "Number of files: $files"
    echo "Number of subdirectories: $dirs"
else
    echo "Type: other (not a regular file or directory)"
fi

# Readable / writable / executable checks
if [ -r "$path" ]; then echo "The path is readable."; else echo "The path is NOT readable."; fi
if [ -w "$path" ]; then echo "The path is writable."; else echo "The path is NOT writable."; fi
if [ -x "$path" ]; then echo "The path is executable."; else echo "The path is NOT executable."; fi
EOF

chmod +x file_checker.sh
./file_checker.sh

# ==========================================
# Assignment 11 - Automated File Organizer
# ==========================================

mkdir -p Downloads

# Create 24 files with different extensions
for ext in pdf jpg png txt mp3 mp4 zip sh; do
    touch Downloads/file1.$ext Downloads/file2.$ext
done
touch Downloads/notes.docx Downloads/photo.jpeg Downloads/song.wav Downloads/data.iso
touch Downloads/unknown.xyz Downloads/backup.tar Downloads/movie.mkv Downloads/README

cat > organizer.sh << 'EOF'
#!/bin/bash

target="Downloads"
cd "$target" || exit 1

# Create the destination directories
mkdir -p Documents Images Audio Videos Archives Scripts Others

declare -A count
for d in Documents Images Audio Videos Archives Scripts Others; do
    count[$d]=0
done

for file in *; do
    # Only regular files in the top level
    [ -f "$file" ] || continue

    if [[ "$file" == *.* ]]; then
        ext="${file##*.}"
        ext="${ext,,}"
    else
        ext=""
    fi

    case "$ext" in
        pdf|doc|docx|txt) dest="Documents" ;;
        jpg|jpeg|png|gif) dest="Images" ;;
        mp3|wav)          dest="Audio" ;;
        mp4|mkv|avi)      dest="Videos" ;;
        zip|tar|gz|rar)   dest="Archives" ;;
        sh)               dest="Scripts" ;;
        *)                dest="Others" ;;
    esac

    mv "$file" "$dest/"
    count[$dest]=$((count[$dest] + 1))
done

# Display counts and write the report
report="organization_report.txt"
{
    echo "File Organization Report"
    echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
    echo "------------------------"
    for d in Documents Images Audio Videos Archives Scripts Others; do
        echo "$d: ${count[$d]} files moved"
    done
} | tee "$report"
EOF

chmod +x organizer.sh
./organizer.sh

# Check the result
find Downloads | sort
