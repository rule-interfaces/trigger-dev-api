public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake)
    public struct WebhookDeliveryListItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: `Trigger Dev`.WebhookDeliveryListItem.Status
        @Named("externalDeliveryId")
        public var externalDeliveryId: String
        @Named("isTest")
        public var isTest: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endpoint: `Trigger Dev`.WebhookDeliveryListItem.Endpoint?
        @Named("processedAt")
        public var processedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            status: `Trigger Dev`.WebhookDeliveryListItem.Status,
            externalDeliveryId: String,
            isTest: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endpoint: `Trigger Dev`.WebhookDeliveryListItem.Endpoint? = nil,
            processedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.status = status
            self.externalDeliveryId = externalDeliveryId
            self.isTest = isTest
            self.createdAt = createdAt
            self.endpoint = endpoint
            self.processedAt = processedAt
        }
    }
}

extension `Trigger Dev`.WebhookDeliveryListItem.Status {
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

extension `Trigger Dev`.WebhookDeliveryListItem {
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

extension `Trigger Dev`.WebhookDeliveryListItem {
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
