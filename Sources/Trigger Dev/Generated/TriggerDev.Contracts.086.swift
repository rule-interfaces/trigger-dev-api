public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Run {
    public struct Result: Sendable {
        package let contract: TriggerDevContracts.API
        package let runId: String
    }
}

extension TriggerDev.Path.V1.Run {
    public var result: TriggerDev.Path.V1.Run.Result { .init(contract: contract, runId: runId) }
}

extension TriggerDev.Path.V1.Run.Result {
    public func get() async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Runs.Result.Reply.Get { try await self.contract.v1.runs.result.get(runId: self.runId) }
}
