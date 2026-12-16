# lab 5 · promotion

one image, built once, deployed twice.

image: `ghcr.io/sofiiachurikova/catshop-lab-05@sha256:ff6f825e1e4b6e4f986208c8d275fcab42dced8fe2637a317bbc0f01c18f7801`
digest: `sha256:ff6f825e1e4b6e4f986208c8d275fcab42dced8fe2637a317bbc0f01c18f7801`
commit: `cc4a20c62c1ceee98cff04abe7da8d8520954020`

run that put it in both: https://github.com/SofiiaChurikova/catshop-labs-churikova/actions/runs/49588729151

| environment | deployment | url |
|---|---|---|
| integration | https://github.com/SofiiaChurikova/catshop-labs-churikova/deployments/integration (id 8573882781) | https://grizik.tech/SofiiaChurikova/integration/ |
| prod | https://github.com/SofiiaChurikova/catshop-labs-churikova/deployments/prod (id 8573924916, approved by me) | https://grizik.tech/SofiiaChurikova/prod/ |

`/version`:
```
{"digest":"sha256:ff6f825e1e4b6e4f986208c8d275fcab42dced8fe2637a317bbc0f01c18f7801","env":"integration","sha":"cc4a20c62c1ceee98cff04abe7da8d8520954020"}
{"digest":"sha256:ff6f825e1e4b6e4f986208c8d275fcab42dced8fe2637a317bbc0f01c18f7801","env":"prod","sha":"cc4a20c62c1ceee98cff04abe7da8d8520954020"}
```

`/ready` config: integration `d8d2cbbdf7253ff7`, prod `bfddb82026090395`.

deployed from branch `lab-05` with a temporary rule (main stays as it is until review), the rule was removed after.
