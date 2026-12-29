public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Webhooks {
    public struct Endpoints: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1.Webhooks {
    public var endpoints: `Trigger Dev`.Path.V1.Webhooks.Endpoints { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Webhooks.Endpoints {
    public func list(filterWebhook: String? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListWebhookEndpointsResult {
        try await self.contract.v1.webhooks.endpoints.list(TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.ListQuery(filterWebhook: filterWebhook))
    }
}
