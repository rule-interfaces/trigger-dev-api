public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Webhooks {
    public struct Delivery: Sendable {
        package let contract: TriggerDevContracts.API
        package let deliveryId: String
    }
}

extension `Trigger Dev`.Path.V1.Webhooks {
    public func delivery(_ deliveryId: String) -> `Trigger Dev`.Path.V1.Webhooks.Delivery { .init(contract: contract, deliveryId: deliveryId) }
}

extension `Trigger Dev`.Path.V1.Webhooks.Delivery {
    public func get() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.WebhookDeliveryObject { try await self.contract.v1.webhooks.deliveries.get(deliveryId: self.deliveryId) }

    public func replay(targetId: String? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ReplayWebhookDeliveryResponse {
        try await self.contract.v1.webhooks.deliveries.replay(deliveryId: self.deliveryId, TriggerDevContracts.API.V1.Webhooks.Deliveries.Request.ReplayQuery(targetId: targetId))
    }
}
