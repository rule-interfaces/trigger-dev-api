public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V2 {
    public struct Run: Sendable {
        package let contract: TriggerDevContracts.API
        package let runId: String
    }
}

extension `Trigger Dev`.Path.V2 {
    public func run(_ runId: String) -> `Trigger Dev`.Path.V2.Run { .init(contract: contract, runId: runId) }
}

extension `Trigger Dev`.Path.V2.Run {
    public func cancel() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V2.Runs.Reply.Cancel { try await self.contract.v2.runs.cancel(runId: self.runId) }
}
