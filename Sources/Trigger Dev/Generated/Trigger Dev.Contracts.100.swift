public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Queue.Concurrency {
    public struct Override: Sendable {
        package let contract: TriggerDevContracts.API
        package let queueParam: String
    }
}

extension `Trigger Dev`.Path.V1.Queue.Concurrency {
    public var override: `Trigger Dev`.Path.V1.Queue.Concurrency.Override { .init(contract: contract, queueParam: queueParam) }
}

extension `Trigger Dev`.Path.V1.Queue.Concurrency.Override {
    public func create(
        concurrencyLimit: Int64,
        type: TriggerDevContracts.API.V1.Queues.Concurrency.Override.Request.Create.TypeValue? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.QueueObject {
        try await self.contract.v1.queues.concurrency.override.create(
            queueParam: self.queueParam,
            TriggerDevContracts.API.V1.Queues.Concurrency.Override.Request.Create(concurrencyLimit: concurrencyLimit, type: type)
        )
    }
}
