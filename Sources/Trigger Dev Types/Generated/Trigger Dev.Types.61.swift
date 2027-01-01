public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorListItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var fingerprint: String
        @Named("taskIdentifier")
        public var taskIdentifier: String
        @Named("errorType")
        public var errorType: String
        @Named("errorMessage")
        public var errorMessage: String
        public var status: `Trigger Dev`.ErrorListItem.Status
        public var count: Int64
        @Named("firstSeen")
        public var firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastSeen")
        public var lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("resolvedAt")
        public var resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ignoredUntil")
        public var ignoredUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            fingerprint: String,
            taskIdentifier: String,
            errorType: String,
            errorMessage: String,
            status: `Trigger Dev`.ErrorListItem.Status,
            count: Int64,
            firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ignoredUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.fingerprint = fingerprint
            self.taskIdentifier = taskIdentifier
            self.errorType = errorType
            self.errorMessage = errorMessage
            self.status = status
            self.count = count
            self.firstSeen = firstSeen
            self.lastSeen = lastSeen
            self.resolvedAt = resolvedAt
            self.ignoredUntil = ignoredUntil
        }
    }
}

extension `Trigger Dev`.ErrorListItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unresolved": .unresolved
            case "resolved": .resolved
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unresolved: "unresolved"
        case .resolved: "resolved"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.ErrorListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unresolved
        case resolved
        case ignored
        case other(String)
    }
}
