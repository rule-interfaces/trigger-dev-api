public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Webhooks {
    public struct Endpoint: Sendable {
        package let contract: TriggerDevContracts.API
        package let endpointId: String
    }
}

extension `Trigger Dev`.Path.V1.Webhooks {
    public func endpoint(_ endpointId: String) -> `Trigger Dev`.Path.V1.Webhooks.Endpoint { .init(contract: contract, endpointId: endpointId) }
}

extension `Trigger Dev`.Path.V1.Webhooks.Endpoint {
    public func get() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.WebhookEndpointDetailObject { try await self.contract.v1.webhooks.endpoints.get(endpointId: self.endpointId) }

    public func enable() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.WebhookEndpointDetailObject { try await self.contract.v1.webhooks.endpoints.enable(endpointId: self.endpointId) }

    public func disable() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.WebhookEndpointDetailObject { try await self.contract.v1.webhooks.endpoints.disable(endpointId: self.endpointId) }

    public func rotateSecret(previousSecretTtlSeconds: Int64? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.RotateWebhookEndpointSecretResponse {
        try await self.contract.v1.webhooks.endpoints.rotateSecret(
            endpointId: self.endpointId,
            TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.RotateSecret(previousSecretTtlSeconds: previousSecretTtlSeconds)
        )
    }

    public func waiters(
        match: [String: TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters.Match]? = nil,
        filter: String? = nil,
        timeout: String? = nil,
        tags: TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters.Tags? = nil,
        idempotencyKey: String? = nil,
        idempotencyKeyTtl: String? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CreateWebhookWaiterResponse {
        try await self.contract.v1.webhooks.endpoints.waiters(
            endpointId: self.endpointId,
            TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters(
                match: match,
                filter: filter,
                timeout: timeout,
                tags: tags,
                idempotencyKey: idempotencyKey,
                idempotencyKeyTtl: idempotencyKeyTtl
            )
        )
    }
}
