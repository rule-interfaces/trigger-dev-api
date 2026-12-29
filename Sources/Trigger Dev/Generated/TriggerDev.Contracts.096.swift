public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Batch: Sendable {
        package let contract: TriggerDevContracts.API
        package let batchId: String
    }
}

extension TriggerDev.Path.V1 {
    public func batch(_ batchId: String) -> TriggerDev.Path.V1.Batch { .init(contract: contract, batchId: batchId) }
}

extension TriggerDev.Path.V1.Batch {
    public func get() async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Batches.Reply.Get { try await self.contract.v1.batches.get(batchId: self.batchId) }
}
