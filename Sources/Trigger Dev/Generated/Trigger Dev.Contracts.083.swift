public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Run {
    public struct Trace: Sendable {
        package let contract: TriggerDevContracts.API
        package let runId: String
    }
}

extension `Trigger Dev`.Path.V1.Run {
    public var trace: `Trigger Dev`.Path.V1.Run.Trace { .init(contract: contract, runId: runId) }
}

extension `Trigger Dev`.Path.V1.Run.Trace {
    public func get(pageSize: Int64? = nil, pageAfter: String? = nil) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Runs.Trace.Reply.Get {
        try await self.contract.v1.runs.trace.get(runId: self.runId, TriggerDevContracts.API.V1.Runs.Trace.Request.GetQuery(pageSize: pageSize, pageAfter: pageAfter))
    }
}
