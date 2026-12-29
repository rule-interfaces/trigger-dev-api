public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetWebhookEndpointSecretResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("secretSet")
        public let secretSet: `Trigger Dev`.SetWebhookEndpointSecretResponse.SecretSet
        @Named("previousSecretExpiresAt")
        public var previousSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: String, previousSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.previousSecretExpiresAt = previousSecretExpiresAt
            self.secretSet = .`true`
        }

        private init(id: String, secretSet: `Trigger Dev`.SetWebhookEndpointSecretResponse.SecretSet, previousSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.secretSet = secretSet
            self.previousSecretExpiresAt = previousSecretExpiresAt
        }
    }
}

extension `Trigger Dev`.SetWebhookEndpointSecretResponse.SecretSet {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension `Trigger Dev`.SetWebhookEndpointSecretResponse {
    public enum SecretSet: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
