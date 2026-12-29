public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Tasks {
    public struct Batch: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1.Tasks {
    public var batch: `Trigger Dev`.Path.V1.Tasks.Batch { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Tasks.Batch {
    public func create(items: [`Trigger Dev`.BatchTriggerTaskRequestBodyItem]) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.BatchTriggerTaskResponse {
        try await self.contract.v1.tasks.batch.create(TriggerDevContracts.API.V1.Tasks.Batch.Request.Create(items: items))
    }
}
