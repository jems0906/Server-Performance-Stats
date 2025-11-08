# Server Performance Stats

## Architecture

This project is a Bash script designed to analyze and report basic server performance statistics on any Linux system. The script leverages standard Linux command-line utilities (such as `top`, `free`, `df`, `ps`, `uptime`, and `who`) to gather real-time information about system resources and activity. The output is formatted for easy reading, making it suitable for both quick checks and regular monitoring.

The script is designed to be portable and lightweight, requiring no external dependencies beyond standard Linux tools. It can be executed on most Linux distributions, including those running under Windows Subsystem for Linux (WSL).

## Functionality

The script provides the following server statistics:

- **System version info**: Displays kernel and OS details.
- **Uptime and load average**: Shows how long the server has been running and its current load.
- **Number of logged-in users**: Indicates how many users are currently logged in.
- **Failed login attempts (last 24h)**: Reports failed login attempts (if permissions allow).
- **Total CPU usage**: Shows the current CPU utilization percentage.
- **Total memory usage**: Displays used, total, and percentage of memory usage.
- **Total disk usage**: Reports used, total, and free disk space.
- **Top 5 processes by CPU usage**: Lists the most CPU-intensive processes.
- **Top 5 processes by memory usage**: Lists the most memory-intensive processes.

The script is modular and can be easily extended to include additional stats, such as network usage, process counts, or custom alerts.

## Usage

1. **Copy the script to your Linux server** (or WSL environment on Windows).
2. **Make the script executable:**
   ```bash
   chmod +x server-stats.sh
   ```
3. **Run the script:**
   ```bash
   ./server-stats.sh
   ```

If you see permission errors for failed login attempts, try running the script with `sudo`:
```bash
sudo ./server-stats.sh
```

## Testing

The script has been tested on Ubuntu (including WSL2) and should work on most modern Linux distributions. It relies only on standard utilities, but some features (like failed login attempts) may require elevated permissions or may not be available on all systems.

To verify the script's output, compare its results with the output of the individual commands (e.g., `top`, `free -m`, `df -h`, `ps`).

## Reflection

Building this script has provided valuable experience in Linux system administration and shell scripting. It demonstrates how powerful and flexible standard command-line tools can be for monitoring and troubleshooting server performance. The project also highlights the importance of modular, readable code and the value of automating routine monitoring tasks. By iteratively developing and testing the script, I have improved my skills in Bash scripting, system resource analysis, and cross-platform compatibility.

This project serves as a foundation for more advanced monitoring solutions and can be extended or integrated into larger automation workflows as needed.
