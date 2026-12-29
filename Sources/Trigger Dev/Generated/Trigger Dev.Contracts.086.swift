public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Run {
    public struct Result: Sendable {
        package let contract: TriggerDevContracts.API
        package let runId: String
    }
}

extension `Trigger Dev`.Path.V1.Run {
    public var result: `Trigger Dev`.Path.V1.Run.Result { .init(contract: contract, runId: runId) }
}

extension `Trigger Dev`.Path.V1.Run.Result {
    public func get() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Runs.Result.Reply.Get { try await self.contract.v1.runs.result.get(runId: self.runId) }
}
