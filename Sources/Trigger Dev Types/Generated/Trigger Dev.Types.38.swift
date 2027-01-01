import Coder_Macros
public import Form
public import Form_Macros

extension `Trigger Dev` {
    @Form(keys: .snake)
    public struct SessionsFilterIndexedForm: Hashable, Sendable, Form.Coded {
        public var type: [String]?
        public var tags: [String]?
        @Named("taskIdentifier")
        public var taskIdentifier: [String]?
        @Named("externalId")
        public var externalId: String?
        public var status: [`Trigger Dev`.SessionsFilterIndexedForm.Status]?
        @Named("createdAt")
        public var createdAt: `Trigger Dev`.SessionsFilterIndexedForm.CreatedAt?

        public init(
            type: [String]? = nil,
            tags: [String]? = nil,
            taskIdentifier: [String]? = nil,
            externalId: String? = nil,
            status: [`Trigger Dev`.SessionsFilterIndexedForm.Status]? = nil,
            createdAt: `Trigger Dev`.SessionsFilterIndexedForm.CreatedAt? = nil
        ) {
            self.type = type
            self.tags = tags
            self.taskIdentifier = taskIdentifier
            self.externalId = externalId
            self.status = status
            self.createdAt = createdAt
        }
    }
}

extension `Trigger Dev`.SessionsFilterIndexedForm.Status {
    public var description: String { rawValue }
}

extension `Trigger Dev`.SessionsFilterIndexedForm {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case closed = "CLOSED"
        case expired = "EXPIRED"
    }
}

extension `Trigger Dev`.SessionsFilterIndexedForm {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var to: Int64?
        public var period: String?

        public init(from: Int64? = nil, to: Int64? = nil, period: String? = nil) {
            self.from = from
            self.to = to
            self.period = period
        }
    }
}
