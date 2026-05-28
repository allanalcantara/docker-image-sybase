# SAP Sybase SQL Anywhere 16

Docker image with SAP Sybase SQL Anywhere 16, ready to use on Windows, Linux and macOS.

## Quick Start

```bash
docker run -p 2638:2638 allanalc/sybase
```

Then connect to the database using any SQL Anywhere 16 compatible client:

| Parameter | Value       |
|-----------|-------------|
| Host      | `localhost` |
| Port      | `2638`      |
| User      | `dba`       |
| Password  | `sql`       |

## Available Tags

| Tag      | Description                  |
|----------|------------------------------|
| `latest` | Latest stable build          |
| `16`     | SAP Sybase SQL Anywhere 16   |

## Usage Examples

### Run in background (detached)

```bash
docker run -d -p 2638:2638 --name sybase allanalc/sybase
```

### Run with persistent data (mount your own .db file)

```bash
docker run -d -p 2638:2638 \
  -v /your/path/mydb.db:/opt/sqlanywhere16/mydb.db \
  allanalc/sybase dbsrv16 -x tcpip(PORT=2638) /opt/sqlanywhere16/mydb.db
```

### Stop and remove the container

```bash
docker stop sybase && docker rm sybase
```

### View logs

```bash
docker logs sybase
```

## Environment Variables

| Variable           | Value                        |
|--------------------|------------------------------|
| `LD_LIBRARY_PATH`  | `/opt/sqlanywhere16/lib64`   |
| `PATH`             | `/opt/sqlanywhere16/bin64`   |

## Exposed Port

| Port   | Protocol | Description              |
|--------|----------|--------------------------|
| `2638` | TCP      | SQL Anywhere default port |

## Build Locally

```bash
git clone https://github.com/allanalcantara/docker-image-sybase.git
cd docker-image-sybase
docker build -t allanalc/sybase:16 .
docker tag allanalc/sybase:16 allanalc/sybase:latest
```

## Notes

- The default database is the built-in **demo.db** included with SQL Anywhere 16.
- Default credentials (`dba` / `sql`) should be changed in production environments.
- This image is based on `ubuntu:16.04` for binary compatibility with the SQL Anywhere 16 runtime libraries.

## Docker Hub

[https://hub.docker.com/r/allanalc/sybase](https://hub.docker.com/r/allanalc/sybase)
