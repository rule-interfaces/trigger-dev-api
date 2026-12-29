public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V3 {
    public struct Run: Sendable {
        package let contract: TriggerDevContracts.API
        package let runId: String
    }
}

extension `Trigger Dev`.Path.V3 {
    public func run(_ runId: String) -> `Trigger Dev`.Path.V3.Run { .init(contract: contract, runId: runId) }
}

extension `Trigger Dev`.Path.V3.Run {
    public func get() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.RetrieveRunResponse { try await self.contract.v3.runs.get(runId: self.runId) }
}
