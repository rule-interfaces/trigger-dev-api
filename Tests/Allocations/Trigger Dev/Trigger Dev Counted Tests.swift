#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Trigger_Dev

    extension Allocations {
        @Test
        func `A batch of tasks`() {
            let items = [`Trigger Dev`.TriggerTaskRequestBody()]
            Self.record("TriggerDevContracts.API.V1.Tasks.Request.TriggerBatch.init(items:)", expected: 0) {
                Benchmark.consume(TriggerDevContracts.API.V1.Tasks.Request.TriggerBatch(items: items))
            }
        }
    }
#endif
