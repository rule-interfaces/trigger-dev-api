public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake)
    public struct WebhookDeliveryObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: `Trigger Dev`.WebhookDeliveryObject.Status
        @Named("externalDeliveryId")
        public var externalDeliveryId: String
        @Named("isTest")
        public var isTest: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("idempotencyKey")
        public var idempotencyKey: String
        public var event: JSON
        public var targets: [`Trigger Dev`.WebhookDeliveryTarget]
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endpoint: `Trigger Dev`.WebhookDeliveryObject.Endpoint?
        @Named("processedAt")
        public var processedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var headers: [String: String]?
        @Named("rawBodyHash")
        public var rawBodyHash: String?
        public var error: String?
        @Named("filterReason")
        public var filterReason: String?

        public init(
            id: String,
            status: `Trigger Dev`.WebhookDeliveryObject.Status,
            externalDeliveryId: String,
            isTest: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            idempotencyKey: String,
            event: JSON,
            targets: [`Trigger Dev`.WebhookDeliveryTarget],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endpoint: `Trigger Dev`.WebhookDeliveryObject.Endpoint? = nil,
            processedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            headers: [String: String]? = nil,
            rawBodyHash: String? = nil,
            error: String? = nil,
            filterReason: String? = nil
        ) {
            self.id = id
            self.status = status
            self.externalDeliveryId = externalDeliveryId
            self.isTest = isTest
            self.createdAt = createdAt
            self.idempotencyKey = idempotencyKey
            self.event = event
            self.targets = targets
            self.updatedAt = updatedAt
            self.endpoint = endpoint
            self.processedAt = processedAt
            self.headers = headers
            self.rawBodyHash = rawBodyHash
            self.error = error
            self.filterReason = filterReason
        }
    }
}

extension `Trigger Dev`.WebhookDeliveryObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "processing": .processing
            case "succeeded": .succeeded
            case "failed": .failed
            case "filtered": .filtered
            case "unmatched": .unmatched
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .processing: "processing"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .filtered: "filtered"
        case .unmatched: "unmatched"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.WebhookDeliveryObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("declaredId")
        public var declaredId: String

        public init(id: String, declaredId: String) {
            self.id = id
            self.declaredId = declaredId
        }
    }
}

extension `Trigger Dev`.WebhookDeliveryObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case succeeded
        case failed
        case filtered
        case unmatched
        case other(String)
    }
}
