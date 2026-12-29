public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Batch {
    public struct Results: Sendable {
        package let contract: TriggerDevContracts.API
        package let batchId: String
    }
}

extension `Trigger Dev`.Path.V1.Batch {
    public var results: `Trigger Dev`.Path.V1.Batch.Results { .init(contract: contract, batchId: batchId) }
}

extension `Trigger Dev`.Path.V1.Batch.Results {
    public func get() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Batches.Results.Reply.Get { try await self.contract.v1.batches.results.get(batchId: self.batchId) }
}
