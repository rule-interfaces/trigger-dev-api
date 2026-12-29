public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Webhooks.Endpoint {
    public struct Secret: Sendable {
        package let contract: TriggerDevContracts.API
        package let endpointId: String
    }
}

extension TriggerDev.Path.V1.Webhooks.Endpoint {
    public var secret: TriggerDev.Path.V1.Webhooks.Endpoint.Secret { .init(contract: contract, endpointId: endpointId) }
}

extension TriggerDev.Path.V1.Webhooks.Endpoint.Secret {
    public func replace(secret: String, previousSecretTtlSeconds: Int64? = nil) async throws(TriggerDev.Failure) -> TriggerDev.SetWebhookEndpointSecretResponse {
        try await self.contract.v1.webhooks.endpoints.secret.replace(
            endpointId: self.endpointId,
            TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret.Request.Replace(secret: secret, previousSecretTtlSeconds: previousSecretTtlSeconds)
        )
    }
}
