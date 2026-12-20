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
