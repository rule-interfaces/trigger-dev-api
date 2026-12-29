public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkActionObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: `Trigger Dev`.BulkActionObject.TypeValue
        public var status: `Trigger Dev`.BulkActionObject.Status
        public var counts: `Trigger Dev`.BulkActionObject.Counts
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            type: `Trigger Dev`.BulkActionObject.TypeValue,
            status: `Trigger Dev`.BulkActionObject.Status,
            counts: `Trigger Dev`.BulkActionObject.Counts,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.counts = counts
            self.createdAt = createdAt
            self.name = name
            self.completedAt = completedAt
        }
    }
}

extension `Trigger Dev`.BulkActionObject.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCEL": .cancel
            case "REPLAY": .replay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancel: "CANCEL"
        case .replay: "REPLAY"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.BulkActionObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "COMPLETED": .completed
            case "ABORTED": .aborted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .completed: "COMPLETED"
        case .aborted: "ABORTED"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.BulkActionObject {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case replay
        case other(String)
    }
}

extension `Trigger Dev`.BulkActionObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case aborted
        case other(String)
    }
}

extension `Trigger Dev`.BulkActionObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Counts: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var success: Int64
        public var failure: Int64

        public init(total: Int64, success: Int64, failure: Int64) {
            self.total = total
            self.success = success
            self.failure = failure
        }
    }
}
