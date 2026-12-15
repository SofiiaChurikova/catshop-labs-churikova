# lab 6 · queries

run in https://grizik.tech/obs/vmui/, my series are `{student="SofiiaChurikova"}`. every query sums over `copy`, two copies per env.

## 1. error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="SofiiaChurikova"}[5m]))
  /
sum by (env) (rate(app_requests_total{student="SofiiaChurikova"}[5m]))
```

```
TODO
```

## 2. p95 latency from the histogram

```promql
histogram_quantile(0.95,
  sum by (le, env) (rate(app_request_seconds_bucket{student="SofiiaChurikova"}[5m])))
```

```
TODO
```

## 3. my own: which routes each environment actually serves

```promql
sum by (env, route) (rate(app_requests_total{student="SofiiaChurikova"}[5m]))
```

```
TODO
```
