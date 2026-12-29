# trigger-dev-api

An unofficial interface for the Trigger.dev API. Not affiliated with or endorsed by Trigger.dev.

Unofficial Swift interface to the Trigger.dev API, written by the generator of rule-codes/openapi.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/trigger-dev-api", branch: "main")`
- `.product(name: "Trigger Dev", package: "trigger-dev-api")`
- `.product(name: "Trigger Dev HTTP Client", package: "trigger-dev-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Trigger Dev Test Support", package: "trigger-dev-api")`

## Products

- `Trigger Dev` (library)
- `Trigger Dev HTTP Client` (library)
- `Trigger Dev Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `TriggerDevContracts.API.V1.Batches`

- `get(batchId:)`: `GET /api/v1/batches/{batchId}`

### `TriggerDevContracts.API.V1.Batches.Results`

- `get(batchId:)`: `GET /api/v1/batches/{batchId}/results`

### `TriggerDevContracts.API.V1.BulkActions`

- `list(_:)`: `GET /api/v1/bulk-actions`
- `create(_:)`: `POST /api/v1/bulk-actions`
- `get(bulkActionId:)`: `GET /api/v1/bulk-actions/{bulkActionId}`
- `abort(bulkActionId:)`: `POST /api/v1/bulk-actions/{bulkActionId}/abort`

### `TriggerDevContracts.API.V1.ConcurrencyLimits`

- `list(_:)`: `GET /api/v1/concurrency-limits`
- `get(name:_:)`: `GET /api/v1/concurrency-limits/{name}`
- `override(name:_:)`: `POST /api/v1/concurrency-limits/{name}/override`
- `pause(name:_:)`: `POST /api/v1/concurrency-limits/{name}/pause`
- `reset(name:_:)`: `POST /api/v1/concurrency-limits/{name}/reset`

### `TriggerDevContracts.API.V1.Deployments`

- `list(_:)`: `GET /api/v1/deployments`
- `get(deploymentId:)`: `GET /api/v1/deployments/{deploymentId}`
- `promote(version:)`: `POST /api/v1/deployments/{version}/promote`

### `TriggerDevContracts.API.V1.Deployments.Latest`

- `get()`: `GET /api/v1/deployments/latest`

### `TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold`

- `get()`: `GET /api/v1/deployments/skew-protection-threshold`
- `replace(_:)`: `PUT /api/v1/deployments/skew-protection-threshold`
- `delete(_:)`: `DELETE /api/v1/deployments/skew-protection-threshold`

### `TriggerDevContracts.API.V1.Errors`

- `list(_:)`: `GET /api/v1/errors`
- `get(errorId:)`: `GET /api/v1/errors/{errorId}`
- `resolve(errorId:_:)`: `POST /api/v1/errors/{errorId}/resolve`
- `ignore(errorId:_:)`: `POST /api/v1/errors/{errorId}/ignore`
- `unresolve(errorId:)`: `POST /api/v1/errors/{errorId}/unresolve`

### `TriggerDevContracts.API.V1.Projects.Envvars`

- `list(projectRef:env:)`: `GET /api/v1/projects/{projectRef}/envvars/{env}`
- `create(projectRef:env:_:)`: `POST /api/v1/projects/{projectRef}/envvars/{env}`
- `import(projectRef:env:_:)`: `POST /api/v1/projects/{projectRef}/envvars/{env}/import`
- `get(projectRef:env:name:)`: `GET /api/v1/projects/{projectRef}/envvars/{env}/{name}`
- `replace(projectRef:env:name:_:)`: `PUT /api/v1/projects/{projectRef}/envvars/{env}/{name}`
- `delete(projectRef:env:name:)`: `DELETE /api/v1/projects/{projectRef}/envvars/{env}/{name}`

### `TriggerDevContracts.API.V1.Projects.Runs`

- `list(projectRef:_:)`: `GET /api/v1/projects/{projectRef}/runs`

### `TriggerDevContracts.API.V1.Query`

- `execute(_:)`: `POST /api/v1/query`

### `TriggerDevContracts.API.V1.Query.Dashboards`

- `list()`: `GET /api/v1/query/dashboards`
- `create(_:)`: `POST /api/v1/query/dashboards`
- `get(dashboardId:)`: `GET /api/v1/query/dashboards/{dashboardId}`
- `replace(dashboardId:_:)`: `PUT /api/v1/query/dashboards/{dashboardId}`
- `update(dashboardId:_:)`: `PATCH /api/v1/query/dashboards/{dashboardId}`
- `delete(dashboardId:)`: `DELETE /api/v1/query/dashboards/{dashboardId}`

### `TriggerDevContracts.API.V1.Query.Dashboards.Widgets`

- `create(dashboardId:_:)`: `POST /api/v1/query/dashboards/{dashboardId}/widgets`
- `update(dashboardId:widgetId:_:)`: `PATCH /api/v1/query/dashboards/{dashboardId}/widgets/{widgetId}`
- `delete(dashboardId:widgetId:_:)`: `DELETE /api/v1/query/dashboards/{dashboardId}/widgets/{widgetId}`

### `TriggerDevContracts.API.V1.Query.Schema`

- `get()`: `GET /api/v1/query/schema`

### `TriggerDevContracts.API.V1.Queues`

- `list(_:)`: `GET /api/v1/queues`
- `get(queueParam:_:)`: `GET /api/v1/queues/{queueParam}`
- `pause(queueParam:_:)`: `POST /api/v1/queues/{queueParam}/pause`

### `TriggerDevContracts.API.V1.Queues.Concurrency.Override`

- `create(queueParam:_:)`: `POST /api/v1/queues/{queueParam}/concurrency/override`

### `TriggerDevContracts.API.V1.Queues.Concurrency.Reset`

- `create(queueParam:_:)`: `POST /api/v1/queues/{queueParam}/concurrency/reset`

### `TriggerDevContracts.API.V1.Runs`

- `replay(runId:_:)`: `POST /api/v1/runs/{runId}/replay`
- `tags(runId:_:)`: `POST /api/v1/runs/{runId}/tags`
- `reschedule(runId:_:)`: `POST /api/v1/runs/{runId}/reschedule`
- `list(_:)`: `GET /api/v1/runs`

### `TriggerDevContracts.API.V1.Runs.Events`

- `get(runId:)`: `GET /api/v1/runs/{runId}/events`

### `TriggerDevContracts.API.V1.Runs.Metadata`

- `replace(runId:_:)`: `PUT /api/v1/runs/{runId}/metadata`

### `TriggerDevContracts.API.V1.Runs.Result`

- `get(runId:)`: `GET /api/v1/runs/{runId}/result`

### `TriggerDevContracts.API.V1.Runs.Trace`

- `get(runId:_:)`: `GET /api/v1/runs/{runId}/trace`

### `TriggerDevContracts.API.V1.Schedules`

- `list(_:)`: `GET /api/v1/schedules`
- `create(_:)`: `POST /api/v1/schedules`
- `get(scheduleId:)`: `GET /api/v1/schedules/{scheduleId}`
- `replace(scheduleId:_:)`: `PUT /api/v1/schedules/{scheduleId}`
- `delete(scheduleId:)`: `DELETE /api/v1/schedules/{scheduleId}`
- `deactivate(scheduleId:)`: `POST /api/v1/schedules/{scheduleId}/deactivate`
- `activate(scheduleId:)`: `POST /api/v1/schedules/{scheduleId}/activate`

### `TriggerDevContracts.API.V1.Sessions`

- `list(_:)`: `GET /api/v1/sessions`
- `create(_:)`: `POST /api/v1/sessions`
- `get(session:)`: `GET /api/v1/sessions/{session}`
- `update(session:_:)`: `PATCH /api/v1/sessions/{session}`
- `close(session:_:)`: `POST /api/v1/sessions/{session}/close`

### `TriggerDevContracts.API.V1.Tasks`

- `trigger(taskIdentifier:_:)`: `POST /api/v1/tasks/{taskIdentifier}/trigger`
- `triggerBatch(taskIdentifier:_:)`: `POST /api/v1/tasks/{taskIdentifier}/batch`

### `TriggerDevContracts.API.V1.Tasks.Batch`

- `create(_:)`: `POST /api/v1/tasks/batch`

### `TriggerDevContracts.API.V1.Timezones`

- `get(_:)`: `GET /api/v1/timezones`

### `TriggerDevContracts.API.V1.Waitpoints.Tokens`

- `list(_:)`: `GET /api/v1/waitpoints/tokens`
- `create(_:)`: `POST /api/v1/waitpoints/tokens`
- `complete(waitpointId:_:)`: `POST /api/v1/waitpoints/tokens/{waitpointId}/complete`
- `get(waitpointId:)`: `GET /api/v1/waitpoints/tokens/{waitpointId}`

### `TriggerDevContracts.API.V1.Waitpoints.Tokens.Callback`

- `complete(waitpointId:callbackHash:_:)`: `POST /api/v1/waitpoints/tokens/{waitpointId}/callback/{callbackHash}`

### `TriggerDevContracts.API.V1.Webhooks.Deliveries`

- `list(_:)`: `GET /api/v1/webhooks/deliveries`
- `get(deliveryId:)`: `GET /api/v1/webhooks/deliveries/{deliveryId}`
- `replay(deliveryId:_:)`: `POST /api/v1/webhooks/deliveries/{deliveryId}/replay`

### `TriggerDevContracts.API.V1.Webhooks.Endpoints`

- `list(_:)`: `GET /api/v1/webhooks/endpoints`
- `get(endpointId:)`: `GET /api/v1/webhooks/endpoints/{endpointId}`
- `enable(endpointId:)`: `POST /api/v1/webhooks/endpoints/{endpointId}/enable`
- `disable(endpointId:)`: `POST /api/v1/webhooks/endpoints/{endpointId}/disable`
- `rotateSecret(endpointId:_:)`: `POST /api/v1/webhooks/endpoints/{endpointId}/rotate-secret`
- `waiters(endpointId:_:)`: `POST /api/v1/webhooks/endpoints/{endpointId}/waiters`

### `TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret`

- `replace(endpointId:_:)`: `PUT /api/v1/webhooks/endpoints/{endpointId}/secret`

### `TriggerDevContracts.API.V1.Webhooks.Waiters`

- `cancel(waiterId:)`: `POST /api/v1/webhooks/waiters/{waiterId}/cancel`

### `TriggerDevContracts.API.V2.Runs`

- `cancel(runId:)`: `POST /api/v2/runs/{runId}/cancel`

### `TriggerDevContracts.API.V3.Runs`

- `get(runId:)`: `GET /api/v3/runs/{runId}`

## Laws

- `TriggerDev.API.Laws.reads(_:)`

## Left out

- What Trigger.dev's description does not hold: among others realtime streams, input and session streams, idempotency-key resets, organizations, projects, deploys and prompts.
- Verifying the signature of a webhook that Trigger.dev sends.
- From an error reply, only the words and the first detail's code are kept; a detail's message and path, and the lists of refused environment variables, are not.

## Notice

`Tests/Fixtures/openapi.yaml` is Trigger.dev's own description of its API, 88 operations, copied unchanged from [triggerdotdev/trigger.dev](https://github.com/triggerdotdev/trigger.dev/blob/33ff850594f22d5bb0303c45cc9a5be500c6e039/docs/v3-openapi.yaml). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Trigger.dev, which neither makes nor endorses it.

`swift run --traits Generator "Trigger Dev Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
