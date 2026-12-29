public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Queue.Concurrency {
    public struct Reset: Sendable {
        package let contract: TriggerDevContracts.API
        package let queueParam: String
    }
}

extension `Trigger Dev`.Path.V1.Queue.Concurrency {
    public var reset: `Trigger Dev`.Path.V1.Queue.Concurrency.Reset { .init(contract: contract, queueParam: queueParam) }
}

extension `Trigger Dev`.Path.V1.Queue.Concurrency.Reset {
    public func create(type: TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request.Create.TypeValue? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.QueueObject {
        try await self.contract.v1.queues.concurrency.reset.create(queueParam: self.queueParam, TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request.Create(type: type))
    }
}
