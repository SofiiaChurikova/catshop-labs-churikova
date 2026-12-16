# lab 6 · queries

run in https://grizik.tech/obs/vmui/ on 15 Dec ~20:00 UTC, after a few hundred requests to both environments (incl. one `/boom` and one 404 per round). my series are `{student="SofiiaChurikova"}`, two copies per env, so every query sums over `copy`.

## 1. error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="SofiiaChurikova"}[5m]))
  /
sum by (env) (rate(app_requests_total{student="SofiiaChurikova"}[5m]))
```

```
{env="integration"}  0.0114   (1.1 %)
{env="prod"}         0.0133   (1.3 %)
```

these are only my `/boom` 500s. the 404s (`route="unmatched"`) are not in it, a 404 is the client asking for something that doesnt exist, not the app failing.

## 2. p95 latency from the histogram

```promql
histogram_quantile(0.95,
  sum by (le, env) (rate(app_request_seconds_bucket{student="SofiiaChurikova"}[5m])))
```

```
{env="integration"}  0.0221   (22.1 ms)
{env="prod"}         0.0229   (22.9 ms)
```

the 95th request lands in the `le="0.025"` bucket (10–25 ms), so the number is interpolated inside a 15 ms wide bucket. prod being 0.8 ms "slower" is the bucket, not prod.

## 3. my own: which routes each environment actually serves

```promql
sum by (env, route) (rate(app_requests_total{student="SofiiaChurikova"}[5m]))
```

```
{env="integration", route="/cats"}      0.267
{env="integration", route="/health"}    0.133
{env="integration", route="/visits"}    0.133
{env="integration", route="/version"}   0.117
{env="integration", route="/ready"}     0.100
{env="integration", route="/whoami"}    0.100
{env="integration", route="/boom"}      0.013
{env="integration", route="unmatched"}  0.013
{env="prod", route="/cats"}             0.200
{env="prod", route="/whoami"}           0.120
{env="prod", route="/ready"}            0.107
{env="prod", route="/version"}          0.103
{env="prod", route="/health"}           0.100
{env="prod", route="/visits"}           0.100
{env="prod", route="/boom"}             0.013
{env="prod", route="unmatched"}         0.007
```

requests per second by route. `/cats?page=2` is still `/cats` and every wrong path is one `unmatched`, so this table cannot grow, whatever people type.
