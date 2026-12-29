public import Trigger_Dev_Types

extension TriggerDev.Path.V2 {
    public struct Run: Sendable {
        package let contract: TriggerDevContracts.API
        package let runId: String
    }
}

extension TriggerDev.Path.V2 {
    public func run(_ runId: String) -> TriggerDev.Path.V2.Run { .init(contract: contract, runId: runId) }
}

extension TriggerDev.Path.V2.Run {
    public func cancel() async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V2.Runs.Reply.Cancel { try await self.contract.v2.runs.cancel(runId: self.runId) }
}
