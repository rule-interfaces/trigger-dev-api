public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Batch: Sendable {
        package let contract: TriggerDevContracts.API
        package let batchId: String
    }
}

extension `Trigger Dev`.Path.V1 {
    public func batch(_ batchId: String) -> `Trigger Dev`.Path.V1.Batch { .init(contract: contract, batchId: batchId) }
}

extension `Trigger Dev`.Path.V1.Batch {
    public func get() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Batches.Reply.Get { try await self.contract.v1.batches.get(batchId: self.batchId) }
}
