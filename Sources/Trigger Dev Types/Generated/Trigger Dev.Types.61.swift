public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake)
    public struct WebhookEndpointObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("declaredId")
        public var declaredId: String
        public var source: String
        public var status: `Trigger Dev`.WebhookEndpointObject.Status
        @Named("secretProvisioning")
        public var secretProvisioning: `Trigger Dev`.WebhookEndpointObject.SecretProvisioning
        @Named("secretSet")
        public var secretSet: Bool
        public var url: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("tenantId")
        public var tenantId: String?
        @Named("externalRef")
        public var externalRef: String?

        public init(
            id: String,
            declaredId: String,
            source: String,
            status: `Trigger Dev`.WebhookEndpointObject.Status,
            secretProvisioning: `Trigger Dev`.WebhookEndpointObject.SecretProvisioning,
            secretSet: Bool,
            url: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tenantId: String? = nil,
            externalRef: String? = nil
        ) {
            self.id = id
            self.declaredId = declaredId
            self.source = source
            self.status = status
            self.secretProvisioning = secretProvisioning
            self.secretSet = secretSet
            self.url = url
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.tenantId = tenantId
            self.externalRef = externalRef
        }
    }
}

extension `Trigger Dev`.WebhookEndpointObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .deleting: "deleting"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.WebhookEndpointObject.SecretProvisioning {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provider": .provider
            case "integrator": .integrator
            case "either": .either
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provider: "provider"
        case .integrator: "integrator"
        case .either: "either"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.WebhookEndpointObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case deleting
        case other(String)
    }
}

extension `Trigger Dev`.WebhookEndpointObject {
    public enum SecretProvisioning: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provider
        case integrator
        case either
        case other(String)
    }
}
