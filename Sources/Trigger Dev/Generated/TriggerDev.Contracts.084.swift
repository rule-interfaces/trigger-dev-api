public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Run {
    public struct Events: Sendable {
        package let contract: TriggerDevContracts.API
        package let runId: String
    }
}

extension TriggerDev.Path.V1.Run {
    public var events: TriggerDev.Path.V1.Run.Events { .init(contract: contract, runId: runId) }
}

extension TriggerDev.Path.V1.Run.Events {
    public func get() async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Runs.Events.Reply.Get { try await self.contract.v1.runs.events.get(runId: self.runId) }
}
