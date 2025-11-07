# Bash Scripting Suite for System Maintenance

Objective
---------
A simple suite of Bash scripts to automate system maintenance tasks like backups, updates, and log monitoring.

Run with Docker
---------------
1. Build the Docker image:
   ```
   docker build -t bash-suite .
   ```

2. Run the container:
   ```
   docker run -it --rm bash-suite
   ```

3. Inside the container run:
   ```
   ./menu.sh
   ```

Notes
-----
- This setup stores backups and logs inside the container's `/scripts` directory.
- If you want logs/backups to persist on your Windows host, run the container with a bind mount (see README adjustments in earlier chat).
