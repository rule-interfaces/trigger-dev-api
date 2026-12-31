# Notice

`openapi.yaml` in this folder is Trigger.dev's description of its REST API, copied from
https://github.com/triggerdotdev/trigger.dev, where it is `docs/v3-openapi.yaml`. The weekly update (`.github/workflows/update.yml`)
copies it again, from the address in `source.json`, so the history of the file says when its copy was made. It is
licensed under the Apache License 2.0, the text of which is in `LICENSE`, unchanged, with its copyright line
(Trigger.dev); the update stops when that text changes. The repository holds no NOTICE file of its own.

The file was not changed by us.

## Names

`profile.json` states no correction of the description. It only gives names: the chain of calls starts after
`/api`, the steps that end in an identifier are named after what they identify, lists are named `list`, and a few
calls are named after what they do (`execute`, `create`, `complete`, `triggerBatch`).
