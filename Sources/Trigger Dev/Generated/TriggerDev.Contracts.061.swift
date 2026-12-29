public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Tasks {
    public struct Batch: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1.Tasks {
    public var batch: TriggerDev.Path.V1.Tasks.Batch { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Tasks.Batch {
    public func create(items: [TriggerDev.BatchTriggerTaskRequestBodyItem]) async throws(TriggerDev.Failure) -> TriggerDev.BatchTriggerTaskResponse {
        try await self.contract.v1.tasks.batch.create(TriggerDevContracts.API.V1.Tasks.Batch.Request.Create(items: items))
    }
}
