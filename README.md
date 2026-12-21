[![CI](https://github.com/MahediMRifat/devops-intern-final/actions/workflows/ci.yml/badge.svg)](https://github.com/MahediMRifat/devops-intern-final/actions/workflows/ci.yml)

# Task 2 Output
## sysinfo.sh
=== Host Environment ===
User: rifat (EUID: 1000)
Hostname: ubuntu1.myguest.virtualbox.org
Kernelrelease: 6.8.0-149-generic
Date (ISO-8601): 2026-12-21T03:26:50+06:00

--- Disk Usage ---
Filesystem      Size  Used Avail Use% Mounted on
tmpfs           197M  1.6M  196M   1% /run
/dev/sda3        24G   13G   10G  57% /
tmpfs           985M     0  985M   0% /dev/shm
tmpfs           5.0M  4.0K  5.0M   1% /run/lock
/dev/sda2       512M  6.1M  506M   2% /boot/efi
tmpfs           197M  104K  197M   1% /run/user/1000
/dev/sr0         51M   51M     0 100% /media/rifat/VBox_GAs_7.2.22

--- Memory Usage ---
               total        used        free      shared  buff/cache   available
Mem:           1.9Gi       1.3Gi       336Mi        24Mi       330Mi       492Mi
Swap:          2.6Gi       679Mi       2.0Gi

--- Docker Daemon Status ---
active
## healthcheck.sh

## Task 3 — Containerisation

### Build & Run
```bash
docker build --build-arg BUILD_SHA=291ac42 -t devops-nginx:task3 app
docker run -d --name devops-nginx-test -p 8080:8080 devops-nginx:task3
```

### Image Size
```text
IMAGE                ID             DISK USAGE   CONTENT SIZE   EXTRA
devops-nginx:task3   666fdd35cf64       73.7MB           21MB   U    
```

### curl /
```text
HTTP/1.1 500 Internal Server Error
Server: nginx/1.27.5
Date: Sun, 20 Dec 2026 23:14:46 GMT
Content-Type: text/html
Content-Length: 177
Connection: close
X-Build-Sha: 291ac42

<html>
<head><title>500 Internal Server Error</title></head>
<body>
<center><h1>500 Internal Server Error</h1></center>
<hr><center>nginx/1.27.5</center>
</body>
</html>
```

### curl /healthz
```text
HTTP/1.1 200 OK
Server: nginx/1.27.5
Date: Sun, 20 Dec 2026 23:14:46 GMT
Content-Type: application/octet-stream
Content-Length: 3
Connection: keep-alive
Content-Type: text/plain

ok
```

## Task 5 — Orchestration with Nomad

Resource note: `cpu = 100` and `memory = 64` match the task specification. Note: Consul was not running on `127.0.0.1:8500` during local dev testing.

### `nomad job validate`
```text
Job validation successful
```

### `nomad job plan`
```text
Job: "nginx-app"
Task Group: "web" (1 ignore)
  Task: "nginx"

Scheduler dry-run:
- All tasks successfully allocated.

Job Modify Index: 11
To submit the job with version verification run:

nomad job run -check-index 11 -var="image_tag=5afbeb333c56fbe40cf828049325ebd783ee7f75" nomad/nginx-app.nomad.hcl

When running the job with the check-index flag, the job will only be run if the
job modify index given matches the server-side version. If the index has
changed, another user has modified the job and the plan's results are
potentially invalid.
```

### `nomad job run`
```text


==> View this job in the Web UI: http://127.0.0.1:4646/ui/jobs/nginx-app@default

==> 2026-12-21T19:48:49+06:00: Monitoring evaluation "6ae14946"
    2026-12-21T19:48:49+06:00: Evaluation triggered by job "nginx-app"
    2026-12-21T19:48:49+06:00: Evaluation within deployment: "72d14be7"
    2026-12-21T19:48:49+06:00: Evaluation status changed: "pending" -> "complete"
==> 2026-12-21T19:48:49+06:00: Evaluation "6ae14946" finished with status "complete"
==> 2026-12-21T19:48:49+06:00: Monitoring deployment "72d14be7"
    
2026-12-21T19:48:49+06:00
ID          = 72d14be7
Job ID      = nginx-app
Job Version = 0
Status      = successful
Description = Deployment completed successfully

Deployed
Task Group  Auto Revert  Desired  Placed  Healthy  Unhealthy  Progress Deadline
web         true         1        1       1        0          2026-12-21T19:53:13+06:00
```

### `nomad job status`
```text
ID            = nginx-app
Name          = nginx-app
Submit Date   = 2026-12-21T19:42:53+06:00
Type          = service
Priority      = 50
Datacenters   = dc1
Namespace     = default
Node Pool     = default
Status        = running
Periodic      = false
Parameterized = false

Summary
Task Group  Queued  Starting  Running  Failed  Complete  Lost  Unknown
web         0       0         1        0       0         0     0

Latest Deployment
ID          = 72d14be7
Status      = successful
Description = Deployment completed successfully

Deployed
Task Group  Auto Revert  Desired  Placed  Healthy  Unhealthy  Progress Deadline
web         true         1        1       1        0          2026-12-21T19:53:13+06:00

Allocations
ID        Node ID   Task Group  Version  Desired  Status   Created  Modified
3fa2da53  10720a39  web         0        run      running  6m ago   5m39s ago


==> View job details and metrics in the Web UI: http://127.0.0.1:4646/ui/jobs/nginx-app@default
```
