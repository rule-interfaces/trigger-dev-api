public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import IETF_RFC_3339

extension `Trigger Dev` {
    @Form(keys: .snake)
    public struct ErrorsFilterIndexedForm: Hashable, Sendable, Form.Coded {
        @Named("taskIdentifier")
        public var taskIdentifier: [String]?
        public var version: [String]?
        public var status: [`Trigger Dev`.ErrorsFilterIndexedForm.Status]?
        public var search: String?
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var period: String?

        public init(
            taskIdentifier: [String]? = nil,
            version: [String]? = nil,
            status: [`Trigger Dev`.ErrorsFilterIndexedForm.Status]? = nil,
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

extension `Trigger Dev`.ErrorsFilterIndexedForm.Status {
    public var description: String { rawValue }
}

extension `Trigger Dev`.ErrorsFilterIndexedForm {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unresolved
        case resolved
        case ignored
    }
}
