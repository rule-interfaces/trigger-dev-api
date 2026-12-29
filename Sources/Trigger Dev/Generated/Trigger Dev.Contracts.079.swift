public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Webhooks {
    public struct Waiter: Sendable {
        package let contract: TriggerDevContracts.API
        package let waiterId: String
    }
}

extension `Trigger Dev`.Path.V1.Webhooks {
    public func waiter(_ waiterId: String) -> `Trigger Dev`.Path.V1.Webhooks.Waiter { .init(contract: contract, waiterId: waiterId) }
}

extension `Trigger Dev`.Path.V1.Webhooks.Waiter {
    public func cancel() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CancelWebhookWaiterResponse { try await self.contract.v1.webhooks.waiters.cancel(waiterId: self.waiterId) }
}
