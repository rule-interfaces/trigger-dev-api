public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import IETF_RFC_3339

extension TriggerDev {
    @Form(keys: .snake)
    public struct ErrorsFilterIndexedForm: Hashable, Sendable, Form.Coded {
        @Named("taskIdentifier")
        public var taskIdentifier: [String]?
        public var version: [String]?
        public var status: [TriggerDev.ErrorsFilterIndexedForm.Status]?
        public var search: String?
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var period: String?

        public init(
            taskIdentifier: [String]? = nil,
            version: [String]? = nil,
            status: [TriggerDev.ErrorsFilterIndexedForm.Status]? = nil,
            search: String? = nil,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            period: String? = nil
        ) {
            self.taskIdentifier = taskIdentifier
            self.version = version
            self.status = status
            self.search = search
            self.from = from
            self.to = to
            self.period = period
        }
    }
}

extension TriggerDev.ErrorsFilterIndexedForm.Status {
    public var description: String { rawValue }
}

extension TriggerDev.ErrorsFilterIndexedForm {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unresolved
        case resolved
        case ignored
    }
}
