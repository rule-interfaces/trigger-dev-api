public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import IETF_RFC_3339

extension `Trigger Dev` {
    @Form(keys: .snake)
    public struct CommonRunsFilterIndexedForm: Hashable, Sendable, Form.Coded {
        @Named("createdAt")
        public var createdAt: `Trigger Dev`.CommonRunsFilterIndexedForm.CreatedAt?
        public var status: [`Trigger Dev`.CommonRunsFilterIndexedForm.Status]?
        @Named("taskIdentifier")
        public var taskIdentifier: [String]?
        public var version: [String]?
        @Named("bulkAction")
        public var bulkAction: String?
        public var schedule: String?
        @Named("isTest")
        public var isTest: Bool?
        public var tag: [String]?
        public var error: String?

        public init(
            createdAt: `Trigger Dev`.CommonRunsFilterIndexedForm.CreatedAt? = nil,
            status: [`Trigger Dev`.CommonRunsFilterIndexedForm.Status]? = nil,
            taskIdentifier: [String]? = nil,
            version: [String]? = nil,
            bulkAction: String? = nil,
            schedule: String? = nil,
            isTest: Bool? = nil,
            tag: [String]? = nil,
            error: String? = nil
        ) {
            self.createdAt = createdAt
            self.status = status
            self.taskIdentifier = taskIdentifier
            self.version = version
            self.bulkAction = bulkAction
            self.schedule = schedule
            self.isTest = isTest
            self.tag = tag
            self.error = error
        }
    }
}

extension `Trigger Dev`.CommonRunsFilterIndexedForm.Status {
    public var description: String { rawValue }
}

extension `Trigger Dev`.CommonRunsFilterIndexedForm {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var period: String?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, period: String? = nil) {
            self.from = from
            self.to = to
            self.period = period
        }
    }
}

extension `Trigger Dev`.CommonRunsFilterIndexedForm {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pendingVersion = "PENDING_VERSION"
        case queued = "QUEUED"
        case executing = "EXECUTING"
        case reattempting = "REATTEMPTING"
        case frozen = "FROZEN"
        case completed = "COMPLETED"
        case canceled = "CANCELED"
        case failed = "FAILED"
        case crashed = "CRASHED"
        case interrupted = "INTERRUPTED"
        case systemFailure = "SYSTEM_FAILURE"
    }
}
