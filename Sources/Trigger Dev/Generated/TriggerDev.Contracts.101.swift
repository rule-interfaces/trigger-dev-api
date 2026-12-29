public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Queue.Concurrency {
    public struct Reset: Sendable {
        package let contract: TriggerDevContracts.API
        package let queueParam: String
    }
}

extension TriggerDev.Path.V1.Queue.Concurrency {
    public var reset: TriggerDev.Path.V1.Queue.Concurrency.Reset { .init(contract: contract, queueParam: queueParam) }
}

extension TriggerDev.Path.V1.Queue.Concurrency.Reset {
    public func create(type: TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request.Create.TypeValue? = nil) async throws(TriggerDev.Failure) -> TriggerDev.QueueObject {
        try await self.contract.v1.queues.concurrency.reset.create(queueParam: self.queueParam, TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request.Create(type: type))
    }
}
