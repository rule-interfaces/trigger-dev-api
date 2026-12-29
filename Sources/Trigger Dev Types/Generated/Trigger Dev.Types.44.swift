public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var fingerprint: String
        @Named("taskIdentifier")
        public var taskIdentifier: String
        @Named("errorType")
        public var errorType: String
        @Named("errorMessage")
        public var errorMessage: String
        public var count: Int64
        @Named("firstSeen")
        public var firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastSeen")
        public var lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("affectedVersions")
        public var affectedVersions: [String]
        public var status: `Trigger Dev`.ErrorObject.Status
        @Named("resolvedAt")
        public var resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("resolvedInVersion")
        public var resolvedInVersion: String?
        @Named("resolvedBy")
        public var resolvedBy: String?
        @Named("ignoredAt")
        public var ignoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ignoredUntil")
        public var ignoredUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ignoredReason")
        public var ignoredReason: String?
        @Named("ignoredByUserId")
        public var ignoredByUserId: String?
        @Named("ignoredUntilOccurrenceRate")
        public var ignoredUntilOccurrenceRate: Double?
        @Named("ignoredUntilTotalOccurrences")
        public var ignoredUntilTotalOccurrences: Int64?

        public init(
            id: String,
            fingerprint: String,
            taskIdentifier: String,
            errorType: String,
            errorMessage: String,
            count: Int64,
            firstSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            affectedVersions: [String],
            status: `Trigger Dev`.ErrorObject.Status,
            resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resolvedInVersion: String? = nil,
            resolvedBy: String? = nil,
            ignoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ignoredUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ignoredReason: String? = nil,
            ignoredByUserId: String? = nil,
            ignoredUntilOccurrenceRate: Double? = nil,
            ignoredUntilTotalOccurrences: Int64? = nil
        ) {
            self.id = id
            self.fingerprint = fingerprint
            self.taskIdentifier = taskIdentifier
            self.errorType = errorType
            self.errorMessage = errorMessage
            self.count = count
            self.firstSeen = firstSeen
            self.lastSeen = lastSeen
            self.affectedVersions = affectedVersions
            self.status = status
            self.resolvedAt = resolvedAt
            self.resolvedInVersion = resolvedInVersion
            self.resolvedBy = resolvedBy
            self.ignoredAt = ignoredAt
            self.ignoredUntil = ignoredUntil
            self.ignoredReason = ignoredReason
            self.ignoredByUserId = ignoredByUserId
            self.ignoredUntilOccurrenceRate = ignoredUntilOccurrenceRate
            self.ignoredUntilTotalOccurrences = ignoredUntilTotalOccurrences
        }
    }
}

extension `Trigger Dev`.ErrorObject.Status {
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

extension `Trigger Dev`.ErrorObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unresolved
        case resolved
        case ignored
        case other(String)
    }
}
