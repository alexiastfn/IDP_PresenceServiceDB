# UserService Database

## Tables

| username | status_id | last_changed_timestamp |
| -------- | --------- | ---------------------- |


| status_id | status_description |
| --------- | ------------------ |
|    0      |        ON          |
|    1      |        OFF         |


## Cmds

```bash
docker build -t presenceservice-db .
docker run -d -p 5432:5432 --name presenceservice-db presenceservice-db
```

TODO: change port to avoid colision