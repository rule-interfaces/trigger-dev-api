public import Trigger_Dev_Types

extension TriggerDev.Path.V3 {
    public struct Run: Sendable {
        package let contract: TriggerDevContracts.API
        package let runId: String
    }
}

extension TriggerDev.Path.V3 {
    public func run(_ runId: String) -> TriggerDev.Path.V3.Run { .init(contract: contract, runId: runId) }
}

extension TriggerDev.Path.V3.Run {
    public func get() async throws(TriggerDev.Failure) -> TriggerDev.RetrieveRunResponse { try await self.contract.v3.runs.get(runId: self.runId) }
}
