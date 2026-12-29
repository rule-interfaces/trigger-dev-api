public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Batch {
    public struct Results: Sendable {
        package let contract: TriggerDevContracts.API
        package let batchId: String
    }
}

extension TriggerDev.Path.V1.Batch {
    public var results: TriggerDev.Path.V1.Batch.Results { .init(contract: contract, batchId: batchId) }
}

extension TriggerDev.Path.V1.Batch.Results {
    public func get() async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Batches.Results.Reply.Get { try await self.contract.v1.batches.results.get(batchId: self.batchId) }
}
