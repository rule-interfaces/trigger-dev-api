public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Webhooks {
    public struct Endpoints: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1.Webhooks {
    public var endpoints: TriggerDev.Path.V1.Webhooks.Endpoints { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Webhooks.Endpoints {
    public func list(filterWebhook: String? = nil) async throws(TriggerDev.Failure) -> TriggerDev.ListWebhookEndpointsResult {
        try await self.contract.v1.webhooks.endpoints.list(TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.ListQuery(filterWebhook: filterWebhook))
    }
}
