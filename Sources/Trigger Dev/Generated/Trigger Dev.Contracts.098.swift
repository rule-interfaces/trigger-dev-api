public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Queue: Sendable {
        package let contract: TriggerDevContracts.API
        package let queueParam: String
    }
}

extension `Trigger Dev`.Path.V1 {
    public func queue(_ queueParam: String) -> `Trigger Dev`.Path.V1.Queue { .init(contract: contract, queueParam: queueParam) }
}

extension `Trigger Dev`.Path.V1.Queue {
    public func get(type: TriggerDevContracts.API.V1.Queues.Request.GetQuery.TypeValue? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.QueueObject {
        try await self.contract.v1.queues.get(queueParam: self.queueParam, TriggerDevContracts.API.V1.Queues.Request.GetQuery(type: type))
    }

    public func pause(
        action: TriggerDevContracts.API.V1.Queues.Request.Pause.Action,
        type: TriggerDevContracts.API.V1.Queues.Request.Pause.TypeValue? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.QueueObject {
        try await self.contract.v1.queues.pause(queueParam: self.queueParam, TriggerDevContracts.API.V1.Queues.Request.Pause(action: action, type: type))
    }
}
