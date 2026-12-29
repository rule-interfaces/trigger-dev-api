public import JSON
public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Run {
    public struct Metadata: Sendable {
        package let contract: TriggerDevContracts.API
        package let runId: String
    }
}

extension TriggerDev.Path.V1.Run {
    public var metadata: TriggerDev.Path.V1.Run.Metadata { .init(contract: contract, runId: runId) }
}

extension TriggerDev.Path.V1.Run.Metadata {
    public func replace(metadata: JSON? = nil) async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Runs.Metadata.Reply.Replace {
        try await self.contract.v1.runs.metadata.replace(runId: self.runId, TriggerDevContracts.API.V1.Runs.Metadata.Request.Replace(metadata: metadata))
    }
}
