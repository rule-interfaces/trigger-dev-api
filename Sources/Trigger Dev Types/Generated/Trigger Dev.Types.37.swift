public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitpointTokenObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var url: String
        public var status: `Trigger Dev`.WaitpointTokenObject.Status
        public var tags: [String]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("idempotencyKey")
        public var idempotencyKey: String?
        @Named("idempotencyKeyExpiresAt")
        public var idempotencyKeyExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeoutAt")
        public var timeoutAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var output: String?
        @Named("outputType")
        public var outputType: String?
        @Named("outputIsError")
        public var outputIsError: Bool?

        public init(
            id: String,
            url: String,
            status: `Trigger Dev`.WaitpointTokenObject.Status,
            tags: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            idempotencyKey: String? = nil,
            idempotencyKeyExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeoutAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            output: String? = nil,
            outputType: String? = nil,
            outputIsError: Bool? = nil
        ) {
            self.id = id
            self.url = url
            self.status = status
            self.tags = tags
            self.createdAt = createdAt
            self.idempotencyKey = idempotencyKey
            self.idempotencyKeyExpiresAt = idempotencyKeyExpiresAt
            self.timeoutAt = timeoutAt
            self.completedAt = completedAt
            self.output = output
            self.outputType = outputType
            self.outputIsError = outputIsError
        }
    }
}

extension `Trigger Dev`.WaitpointTokenObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WAITING": .waiting
            case "COMPLETED": .completed
            case "TIMED_OUT": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .waiting: "WAITING"
        case .completed: "COMPLETED"
        case .timedOut: "TIMED_OUT"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.WaitpointTokenObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case waiting
        case completed
        case timedOut
        case other(String)
    }
}
