public import JSON
public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Task: Sendable {
        package let contract: TriggerDevContracts.API
        package let taskIdentifier: String
    }
}

extension `Trigger Dev`.Path.V1 {
    public func task(_ taskIdentifier: String) -> `Trigger Dev`.Path.V1.Task { .init(contract: contract, taskIdentifier: taskIdentifier) }
}

extension `Trigger Dev`.Path.V1.Task {
    public func trigger(
        payload: JSON? = nil,
        context: JSON? = nil,
        options: TriggerDevContracts.API.V1.Tasks.Request.Trigger.Options? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.TriggerTaskResponse {
        try await self.contract.v1.tasks.trigger(taskIdentifier: self.taskIdentifier, TriggerDevContracts.API.V1.Tasks.Request.Trigger(payload: payload, context: context, options: options))
    }

    public func triggerBatch(items: [`Trigger Dev`.TriggerTaskRequestBody]) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.BatchTriggerTaskResponse {
        try await self.contract.v1.tasks.triggerBatch(taskIdentifier: self.taskIdentifier, TriggerDevContracts.API.V1.Tasks.Request.TriggerBatch(items: items))
    }
}
