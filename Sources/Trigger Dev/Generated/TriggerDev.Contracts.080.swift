public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Webhooks {
    public struct Delivery: Sendable {
        package let contract: TriggerDevContracts.API
        package let deliveryId: String
    }
}

extension TriggerDev.Path.V1.Webhooks {
    public func delivery(_ deliveryId: String) -> TriggerDev.Path.V1.Webhooks.Delivery { .init(contract: contract, deliveryId: deliveryId) }
}

extension TriggerDev.Path.V1.Webhooks.Delivery {
    public func get() async throws(TriggerDev.Failure) -> TriggerDev.WebhookDeliveryObject { try await self.contract.v1.webhooks.deliveries.get(deliveryId: self.deliveryId) }

    public func replay(targetId: String? = nil) async throws(TriggerDev.Failure) -> TriggerDev.ReplayWebhookDeliveryResponse {
        try await self.contract.v1.webhooks.deliveries.replay(deliveryId: self.deliveryId, TriggerDevContracts.API.V1.Webhooks.Deliveries.Request.ReplayQuery(targetId: targetId))
    }
}
