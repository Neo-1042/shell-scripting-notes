#!/bin/bash -ex

# GREP EXERCISES
# File = shell-scripting-notes.git/file_samples/SystemOut.log
cd ~/GIT/Notes/shell-scripting-notes/file_samples

# EXERCISE 1: Basic Counting & Case Sensitivity
# Task: count how many times the word 'error' appears in the log file, ignoring case sensitivity:
grep -i "error" SystemOut.log
grep -ci "error" SystemOut.log
# Equivalent, but slower and uses more CPU because of the piping:
grep -i "error" SystemOut.log | wc -l
# PREFERRED:
grep -c -i "error" SystemOut.log

# EXERCISE 2: Searching with Line Numbers & Context
# Task: Locate the 'OutOfMemoryError' occurrence, display its line number, and print 3 lines of context after the match to view the stack trace snippet.
# grep -n -i "OutOfMemoryError" SystemOut.log -> -n : show the line number
# -A 3 ---> Show 3 lines After the match
# -B 3 ---> Show 3 lines Before the match
# -C 3 ---> Show 3 lines before + after the match
# Preffered Solution:
grep -n -i -A 3 "OutOfMemoryError" SystemOut.log

# EXERCISE 3: Exact Word Search
# Task: Search for lines containing the exact word "user" without matching words like "User", "user_temp" or "username"
# -w: forces the pattern to match only whole, isolated words bounded by word boundary characters.
grep -n -w "user" SystemOut.log

# EXERCISE 4: Extended Regex with OR logic
# Task: Search for lines that contain either WebSphere thread hung warnings (WSVR0605W)
# 	OR Database deadlock errors (ORA-00060)
grep -n -i -E "WSVR0605W|ORA-00060" SystemOut.log

# EXERCISE 5: Inverted Search (Filtering Out Noise)
# Task: Filter the log to display all entries EXCEPT standard [INFO] log lines.
# -v: invert match. Return the lines that do NOT match with the given pattern.
grep -n -v "\[INFO\]" SystemOut.log
# !!! Escape the brackets \[ \] so that regex won't interpret these as character class (wildcards).

# EXERCISE 6: Regex Anchors (Finding Stack Traces)
# Task: Find all lines in the log that are Java stack trace execution lines (lines starting with a tab or spaces followed by `at `).

grep -i -n -E "^\s*at" SystemOut.log
# ^ is an anchor matching the beginning of a line.
# \s* matches zero or more whitespace characters (tabs or spaces)
# (que empiece con cero o más espacios (tabs o espacios))
# at matches the literal phrase "at "

# EXERCISE 7: Extracting Patterns (-o flag)
# Task: Extract ONLY the IPv4 addresses from the log file (one IP per line), ignoring the rest of the surrounding log content.
# -o = --only-matching (descarta el resto de la línea)
# Cada coincidencia se muestra en una línea nueva por separado

grep -E -o "([0-9]{1,3}\.){3}[0-9]{1,3}" SystemOut.log
grep -E --only-matching "([0-9]{1,3}\.){3}[0-9]{1,3}" SystemOut.log

# EXERCISE 8: Matching Specific WAS Error Codes
# Task: Match all lines containing WebSphere error/warning message IDs that
# end with the letter E
# (indicating an Error level WAS message ID, such as SRVE0068E, SECJ0056E or CWWIM4001E).
# Pattern: [A-Z] (4 times) [0-9] (4 times) E

grep -i -n -E "[A-Z]{4}[0-9]{4}E" SystemOut.log

# Nice practice.