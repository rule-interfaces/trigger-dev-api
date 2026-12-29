public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Webhooks {
    public struct Waiter: Sendable {
        package let contract: TriggerDevContracts.API
        package let waiterId: String
    }
}

extension TriggerDev.Path.V1.Webhooks {
    public func waiter(_ waiterId: String) -> TriggerDev.Path.V1.Webhooks.Waiter { .init(contract: contract, waiterId: waiterId) }
}

extension TriggerDev.Path.V1.Webhooks.Waiter {
    public func cancel() async throws(TriggerDev.Failure) -> TriggerDev.CancelWebhookWaiterResponse { try await self.contract.v1.webhooks.waiters.cancel(waiterId: self.waiterId) }
}
