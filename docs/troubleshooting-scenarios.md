# Troubleshooting Scenarios & SRE Use Cases

This document contains simulated failure scenarios that a Site Reliability Engineer (SRE) or DevOps Engineer might face when managing WSO2 infrastructure on Linux. You can use these scenarios to practice your troubleshooting and bash automation skills.

---

## Scenario 1: WSO2 Unresponsive (High Memory / OOM Kill)

**Symptom:** You receive an alert from Grafana or a monitoring system that WSO2 is unresponsive. The `docker ps` command shows the container as `Exited (137)`.

**Investigation:**
1. Check the Linux system logs for Out of Memory (OOM) kills.
   ```bash
   sudo dmesg -T | grep -i oom
   ```
2. Alternatively, look at Docker's inspection.
   ```bash
   docker inspect wso2mi --format='{{.State.OOMKilled}}'
   ```

**Root Cause:** The Java process inside the WSO2 container exceeded the memory limits allocated to it by the host or the JVM ran out of heap space.

**Resolution:**
1. Use the provided automation script to restart the service safely:
   ```bash
   ./scripts/restart-wso2.sh
   ```
2. **Long Term Fix:** Adjust the JVM heap settings in the Docker compose file via the `JAVA_OPTS` environment variable, or increase the container's memory limit.

---

## Scenario 2: Disk Space Alert

**Symptom:** You receive an alert that the host's `/var/log` or the application's `/logs` directory is 95% full.

**Investigation:**
1. Check the disk space on the host machine.
   ```bash
   df -h
   ```
2. Find the largest files or directories.
   ```bash
   du -sh * | sort -rh | head -n 10
   ```

**Root Cause:** Application logs (like `wso2carbon.log`) have not been rotated and have grown infinitely.

**Resolution:**
1. Run the cleanup automation script to delete or compress old logs.
   ```bash
   ./scripts/cleanup-logs.sh /path/to/wso2-linux-devops-lab/logs 7
   ```
   *(This removes logs older than 7 days)*
2. **Long Term Fix:** Ensure Log4j properties inside WSO2 are set up for proper log rolling, or use Docker's `json-file` logging driver with `max-size` and `max-file` options.

---

## Scenario 3: Port Conflict (Address Already in Use)

**Symptom:** When attempting to run `docker compose up -d`, the NGINX or WSO2 container fails to start, throwing a `Bind for 0.0.0.0:80 failed: port is already allocated` error.

**Investigation:**
1. Check which process is binding the port (e.g., port 80).
   ```bash
   sudo lsof -i :80
   # OR
   sudo netstat -tulpn | grep :80
   ```

**Root Cause:** Another service (perhaps Apache or a previous orphaned Docker container) is already using the port required by the new stack.

**Resolution:**
1. Kill the offending process if it is not needed.
   ```bash
   sudo kill -9 <PID>
   ```
2. Or change the port mappings in your `docker-compose.yml` to use an alternative port on the host (e.g., `8080:80`).

---

## Scenario 4: NGINX Bad Gateway (502)

**Symptom:** When users hit the reverse proxy, they receive a `502 Bad Gateway` error instead of the expected API response.

**Investigation:**
1. Check the NGINX logs.
   ```bash
   docker logs nginx
   ```
   *You might see: `connect() failed (111: Connection refused) while connecting to upstream`*
2. Check if the upstream WSO2 service is healthy using the provided `health-check.sh` script.
   ```bash
   ./scripts/health-check.sh
   ```

**Root Cause:** NGINX is unable to communicate with the WSO2 Micro Integrator container. This could be because WSO2 crashed, the container name changed, or the Docker network has issues.

**Resolution:**
1. Start or restart the upstream WSO2 container.
   ```bash
   ./scripts/restart-wso2.sh
   ```
2. Verify NGINX can resolve the WSO2 container hostname.

---

## Practical Exercises

- **Log Parsing:** Open `logs/wso2carbon-example.log` and use `grep`, `awk`, and `sed` to extract only the lines that contain `ERROR`. 
- **Automated Mitigation:** Create a cron job on your Linux machine that runs `scripts/monitor-memory.sh` every 5 minutes.
