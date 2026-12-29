import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Webhooks.Endpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secret: Secret.Interface, Sendable {
        public protocol Interface {
            func replace(
                endpointId: String,
                _ request: TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret.Request.Replace
            ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SetWebhookEndpointSecretResponse
        }
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/webhooks/endpoints"
        \.endpointId
        "secret"
        HTTP.Body.json(TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret.Request.Replace.self)
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var secret: String
        @Named("previousSecretTtlSeconds")
        public var previousSecretTtlSeconds: Int64?

        public init(secret: String, previousSecretTtlSeconds: Int64? = nil) {
            self.secret = secret
            self.previousSecretTtlSeconds = previousSecretTtlSeconds
        }
    }
}
