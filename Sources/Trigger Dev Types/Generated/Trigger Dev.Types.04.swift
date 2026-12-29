public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpanDetailedSummary: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("parentId")
        public var parentId: String?
        @Named("runId")
        public var runId: String?
        public var data: `Trigger Dev`.SpanDetailedSummary.Data?
        public var children: [`Trigger Dev`.SpanDetailedSummary]?

        public init(id: String? = nil, parentId: String? = nil, runId: String? = nil, data: `Trigger Dev`.SpanDetailedSummary.Data? = nil, children: [`Trigger Dev`.SpanDetailedSummary]? = nil) {
            self.id = id
            self.parentId = parentId
            self.runId = runId
            self.data = data
            self.children = children
        }
    }
}

extension `Trigger Dev`.SpanDetailedSummary.Data.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRACE": .trace
            case "DEBUG": .debug
            case "LOG": .log
            case "INFO": .info
            case "WARN": .warn
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trace: "TRACE"
        case .debug: "DEBUG"
        case .log: "LOG"
        case .info: "INFO"
        case .warn: "WARN"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.SpanDetailedSummary.Data {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case debug
        case log
        case info
        case warn
        case error
        case other(String)
    }
}

extension `Trigger Dev`.SpanDetailedSummary.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var properties: JSON?

        public init(name: String? = nil, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, properties: JSON? = nil) {
            self.name = name
            self.time = time
            self.properties = properties
        }
    }
}

extension `Trigger Dev`.SpanDetailedSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var message: String?
        @Named("taskSlug")
        public var taskSlug: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: Double?
        @Named("isError")
        public var isError: Bool?
        @Named("isPartial")
        public var isPartial: Bool?
        @Named("isCancelled")
        public var isCancelled: Bool?
        public var level: `Trigger Dev`.SpanDetailedSummary.Data.Level?
        @Named("attemptNumber")
        public var attemptNumber: Double?
        public var properties: JSON?
        public var events: [`Trigger Dev`.SpanDetailedSummary.Data.Events]?

        public init(
            message: String? = nil,
            taskSlug: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: Double? = nil,
            isError: Bool? = nil,
            isPartial: Bool? = nil,
            isCancelled: Bool? = nil,
            level: `Trigger Dev`.SpanDetailedSummary.Data.Level? = nil,
            attemptNumber: Double? = nil,
            properties: JSON? = nil,
            events: [`Trigger Dev`.SpanDetailedSummary.Data.Events]? = nil
        ) {
            self.message = message
            self.taskSlug = taskSlug
            self.startTime = startTime
            self.duration = duration
            self.isError = isError
            self.isPartial = isPartial
            self.isCancelled = isCancelled
            self.level = level
            self.attemptNumber = attemptNumber
            self.properties = properties
            self.events = events
        }
    }
}
