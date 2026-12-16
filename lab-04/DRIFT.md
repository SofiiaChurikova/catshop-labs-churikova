# Drift

Run: https://github.com/SofiiaChurikova/catshop-labs-churikova/actions/runs/49160683782
(`lab 4 manual`, what = drift)

## What I did

`docker stop web-1` through the Docker API of my space, not through Terraform. So the state still
says web-1 is running.

```
db     Up 7 minutes
proxy  Up 7 minutes
web-0  Up 7 minutes
web-1  Exited (0) 4 seconds ago
```

## What users saw while web-1 was down

20 requests to `/health`, all 200:
```
200 200 200 200 200 200 200 200 200 200 200 200 200 200 200 200 200 200 200 200
```
`/whoami` 6 times: `web-0` every time. The proxy sends the request to the other copy because of
`proxy_next_upstream error timeout http_502 http_503;` and `proxy_connect_timeout 1s;` in
`nginx.conf.tftpl`.

## What plan said

```
docker_container.web[1]: Refreshing state... [id=e611846c4ca3...]
  # docker_container.web[1] will be created
Plan: 1 to add, 0 to change, 0 to destroy.
```

## What apply did

```
docker_container.web[1]: Creating...
docker_container.web[1]: Creation complete after 5s [id=93cbf9e07540...]
Apply complete! Resources: 1 added, 0 changed, 0 destroyed.
health: ok
distinct copies answering: 2 (need 2)
```

## Why Terraform knew

On every plan Terraform refreshes each resource in the state by its id through the Docker API, and
the docker provider treats a container that is not running (`must_run = true` by default) as gone, so
web-1 dropped out of the state and plan wanted to create it again, while the network, the volume,
the database and the other copy were read back as they are.
