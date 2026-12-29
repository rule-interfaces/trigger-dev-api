public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateWebhookEndpointSecretResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("secretSet")
        public let secretSet: TriggerDev.RotateWebhookEndpointSecretResponse.SecretSet
        public var secret: String
        @Named("previousSecretExpiresAt")
        public var previousSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: String, secret: String, previousSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.secret = secret
            self.previousSecretExpiresAt = previousSecretExpiresAt
            self.secretSet = .`true`
        }

        private init(id: String, secretSet: TriggerDev.RotateWebhookEndpointSecretResponse.SecretSet, secret: String, previousSecretExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.secretSet = secretSet
            self.secret = secret
            self.previousSecretExpiresAt = previousSecretExpiresAt
        }
    }
}

extension TriggerDev.RotateWebhookEndpointSecretResponse.SecretSet {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension TriggerDev.RotateWebhookEndpointSecretResponse {
    public enum SecretSet: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
