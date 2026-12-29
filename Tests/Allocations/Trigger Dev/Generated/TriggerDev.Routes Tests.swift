#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Trigger_Dev

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TriggerDevContracts.API.V1.Schedules.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Schedules.List.route) }
            Self.record("TriggerDevContracts.API.V1.Schedules.Create.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Schedules.Create.route) }
            Self.record("TriggerDevContracts.API.V1.Schedules.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Schedules.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Schedules.Replace.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Schedules.Replace.route) }
            Self.record("TriggerDevContracts.API.V1.Schedules.Delete.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Schedules.Delete.route) }
            Self.record("TriggerDevContracts.API.V1.Schedules.Deactivate.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Schedules.Deactivate.route) }
            Self.record("TriggerDevContracts.API.V1.Schedules.Activate.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Schedules.Activate.route) }
            Self.record("TriggerDevContracts.API.V1.Timezones.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Timezones.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Runs.Trace.Get.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Runs.Trace.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Runs.Events.Get.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Runs.Events.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Runs.Metadata.Replace.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Runs.Metadata.Replace.route) }
            Self.record("TriggerDevContracts.API.V1.Runs.Result.Get.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Runs.Result.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Runs.Replay.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Runs.Replay.route) }
            Self.record("TriggerDevContracts.API.V1.Runs.Tags.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Runs.Tags.route) }
            Self.record("TriggerDevContracts.API.V1.Runs.Reschedule.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Runs.Reschedule.route) }
            Self.record("TriggerDevContracts.API.V1.Runs.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Runs.List.route) }
            Self.record("TriggerDevContracts.API.V1.Deployments.Latest.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Deployments.Latest.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Get.route", expected: 3) {
                Benchmark.consume(TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Get.route)
            }
            Self.record("TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Replace.route", expected: 3) {
                Benchmark.consume(TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Replace.route)
            }
            Self.record("TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Delete.route", expected: 3) {
                Benchmark.consume(TriggerDevContracts.API.V1.Deployments.SkewProtectionThreshold.Delete.route)
            }
            Self.record("TriggerDevContracts.API.V1.Deployments.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Deployments.List.route) }
            Self.record("TriggerDevContracts.API.V1.Deployments.Get.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Deployments.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Deployments.Promote.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Deployments.Promote.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Schema.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Schema.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Create.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Create.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Update.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Update.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Delete.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Delete.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Dashboards.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Dashboards.List.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Dashboards.Create.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Dashboards.Create.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Dashboards.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Dashboards.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Dashboards.Replace.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Dashboards.Replace.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Dashboards.Update.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Dashboards.Update.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Dashboards.Delete.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Dashboards.Delete.route) }
            Self.record("TriggerDevContracts.API.V1.Query.Execute.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Query.Execute.route) }
            Self.record("TriggerDevContracts.API.V1.BulkActions.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.BulkActions.List.route) }
            Self.record("TriggerDevContracts.API.V1.BulkActions.Create.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.BulkActions.Create.route) }
            Self.record("TriggerDevContracts.API.V1.BulkActions.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.BulkActions.Get.route) }
            Self.record("TriggerDevContracts.API.V1.BulkActions.Abort.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.BulkActions.Abort.route) }
            Self.record("TriggerDevContracts.API.V1.Projects.Runs.List.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Projects.Runs.List.route) }
            Self.record("TriggerDevContracts.API.V1.Projects.Envvars.List.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Projects.Envvars.List.route) }
            Self.record("TriggerDevContracts.API.V1.Projects.Envvars.Create.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Projects.Envvars.Create.route) }
            Self.record("TriggerDevContracts.API.V1.Projects.Envvars.Import.route", expected: 4) { Benchmark.consume(TriggerDevContracts.API.V1.Projects.Envvars.Import.route) }
            Self.record("TriggerDevContracts.API.V1.Projects.Envvars.Get.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Projects.Envvars.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Projects.Envvars.Replace.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Projects.Envvars.Replace.route) }
            Self.record("TriggerDevContracts.API.V1.Projects.Envvars.Delete.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Projects.Envvars.Delete.route) }
            Self.record("TriggerDevContracts.API.V1.Tasks.Batch.Create.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Tasks.Batch.Create.route) }
            Self.record("TriggerDevContracts.API.V1.Tasks.Trigger.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Tasks.Trigger.route) }
            Self.record("TriggerDevContracts.API.V1.Tasks.TriggerBatch.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Tasks.TriggerBatch.route) }
            Self.record("TriggerDevContracts.API.V1.Batches.Results.Get.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Batches.Results.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Batches.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Batches.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("TriggerDevContracts.API.V1.Queues.Concurrency.Override.Create.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Queues.Concurrency.Override.Create.route) }
            Self.record("TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Create.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Create.route) }
            Self.record("TriggerDevContracts.API.V1.Queues.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Queues.List.route) }
            Self.record("TriggerDevContracts.API.V1.Queues.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Queues.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Queues.Pause.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Queues.Pause.route) }
            Self.record("TriggerDevContracts.API.V1.ConcurrencyLimits.List.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.ConcurrencyLimits.List.route) }
            Self.record("TriggerDevContracts.API.V1.ConcurrencyLimits.Get.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.ConcurrencyLimits.Get.route) }
            Self.record("TriggerDevContracts.API.V1.ConcurrencyLimits.Override.route", expected: 4) { Benchmark.consume(TriggerDevContracts.API.V1.ConcurrencyLimits.Override.route) }
            Self.record("TriggerDevContracts.API.V1.ConcurrencyLimits.Pause.route", expected: 4) { Benchmark.consume(TriggerDevContracts.API.V1.ConcurrencyLimits.Pause.route) }
            Self.record("TriggerDevContracts.API.V1.ConcurrencyLimits.Reset.route", expected: 4) { Benchmark.consume(TriggerDevContracts.API.V1.ConcurrencyLimits.Reset.route) }
            Self.record("TriggerDevContracts.API.V1.Waitpoints.Tokens.Callback.Complete.route", expected: 3) {
                Benchmark.consume(TriggerDevContracts.API.V1.Waitpoints.Tokens.Callback.Complete.route)
            }
            Self.record("TriggerDevContracts.API.V1.Waitpoints.Tokens.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Waitpoints.Tokens.List.route) }
            Self.record("TriggerDevContracts.API.V1.Waitpoints.Tokens.Create.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Waitpoints.Tokens.Create.route) }
            Self.record("TriggerDevContracts.API.V1.Waitpoints.Tokens.Complete.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Waitpoints.Tokens.Complete.route) }
            Self.record("TriggerDevContracts.API.V1.Waitpoints.Tokens.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Waitpoints.Tokens.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Sessions.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Sessions.List.route) }
            Self.record("TriggerDevContracts.API.V1.Sessions.Create.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Sessions.Create.route) }
            Self.record("TriggerDevContracts.API.V1.Sessions.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Sessions.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Sessions.Update.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Sessions.Update.route) }
            Self.record("TriggerDevContracts.API.V1.Sessions.Close.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Sessions.Close.route) }
            Self.record("TriggerDevContracts.API.V1.Errors.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Errors.List.route) }
            Self.record("TriggerDevContracts.API.V1.Errors.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Errors.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Errors.Resolve.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Errors.Resolve.route) }
            Self.record("TriggerDevContracts.API.V1.Errors.Ignore.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Errors.Ignore.route) }
            Self.record("TriggerDevContracts.API.V1.Errors.Unresolve.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Errors.Unresolve.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret.Replace.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret.Replace.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Endpoints.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Endpoints.List.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Endpoints.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Endpoints.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Endpoints.Enable.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Endpoints.Enable.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Endpoints.Disable.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Endpoints.Disable.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Endpoints.RotateSecret.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Endpoints.RotateSecret.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Endpoints.Waiters.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Endpoints.Waiters.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Waiters.Cancel.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Waiters.Cancel.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Deliveries.List.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Deliveries.List.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Deliveries.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Deliveries.Get.route) }
            Self.record("TriggerDevContracts.API.V1.Webhooks.Deliveries.Replay.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V1.Webhooks.Deliveries.Replay.route) }
            Self.record("TriggerDevContracts.API.V2.Runs.Cancel.route", expected: 3) { Benchmark.consume(TriggerDevContracts.API.V2.Runs.Cancel.route) }
            Self.record("TriggerDevContracts.API.V3.Runs.Get.route", expected: 2) { Benchmark.consume(TriggerDevContracts.API.V3.Runs.Get.route) }
        }
    }
#endif
