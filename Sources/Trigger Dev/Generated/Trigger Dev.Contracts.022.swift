public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batches: Batches.Interface, Sendable {
        public protocol Interface {
            var results: TriggerDevContracts.API.V1.Batches.Results { get }
            func get(batchId: String) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Batches.Reply.Get
        }
    }
}

extension TriggerDevContracts.API.V1.Batches: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Batches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/batches"
        \.batchId
    }
}

extension TriggerDevContracts.API.V1.Batches {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Batches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: TriggerDevContracts.API.V1.Batches.Reply.Get.Status?
        @Named("idempotencyKey")
        public var idempotencyKey: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("runCount")
        public var runCount: Int64?
        public var runs: [String]?
        @Named("successfulRunCount")
        public var successfulRunCount: Int64?
        @Named("failedRunCount")
        public var failedRunCount: Int64?
        public var errors: [TriggerDevContracts.API.V1.Batches.Reply.Get.Errors]?

        public init(
            id: String? = nil,
            status: TriggerDevContracts.API.V1.Batches.Reply.Get.Status? = nil,
            idempotencyKey: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            runCount: Int64? = nil,
            runs: [String]? = nil,
            successfulRunCount: Int64? = nil,
            failedRunCount: Int64? = nil,
            errors: [TriggerDevContracts.API.V1.Batches.Reply.Get.Errors]? = nil
        ) {
            self.id = id
            self.status = status
            self.idempotencyKey = idempotencyKey
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.runCount = runCount
            self.runs = runs
            self.successfulRunCount = successfulRunCount
            self.failedRunCount = failedRunCount
            self.errors = errors
        }
    }
}

extension TriggerDevContracts.API.V1.Batches.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "PROCESSING": .processing
            case "COMPLETED": .completed
            case "PARTIAL_FAILED": .partialFailed
            case "ABORTED": .aborted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .processing: "PROCESSING"
        case .completed: "COMPLETED"
        case .partialFailed: "PARTIAL_FAILED"
        case .aborted: "ABORTED"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Batches.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case partialFailed
        case aborted
        case other(String)
    }
}

extension TriggerDevContracts.API.V1.Batches.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var index: Int64?
        @Named("taskIdentifier")
        public var taskIdentifier: String?
        public var error: JSON?
        @Named("errorCode")
        public var errorCode: String?

        public init(index: Int64? = nil, taskIdentifier: String? = nil, error: JSON? = nil, errorCode: String? = nil) {
            self.index = index
            self.taskIdentifier = taskIdentifier
            self.error = error
            self.errorCode = errorCode
        }
    }
}
