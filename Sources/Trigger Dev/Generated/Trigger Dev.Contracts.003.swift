public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trace: Trace.Interface, Sendable {
        public protocol Interface {
            func get(runId: String, _ query: TriggerDevContracts.API.V1.Runs.Trace.Request.GetQuery) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Runs.Trace.Reply.Get
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Trace: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Runs.Trace.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/runs"
        \.runId
        "trace"
        HTTP.Query.form(TriggerDevContracts.API.V1.Runs.Trace.Request.GetQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Runs.Trace {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Runs.Trace.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[after]")
        public var pageAfter: String?

        public init(pageSize: Int64? = nil, pageAfter: String? = nil) {
            self.pageSize = pageSize
            self.pageAfter = pageAfter
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Trace {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Runs.Trace.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case traceTree(TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TraceTree)
        indirect case tracePage(TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage)
        case other(JSON)
    }
}

extension TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TraceTree {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trace: Hashable, Sendable, JSON.Coded {
        @Named("traceId")
        public var traceId: String?
        @Named("rootSpan")
        public var rootSpan: `Trigger Dev`.SpanDetailedSummary?

        public init(traceId: String? = nil, rootSpan: `Trigger Dev`.SpanDetailedSummary? = nil) {
            self.traceId = traceId
            self.rootSpan = rootSpan
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.Data.Level {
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

extension TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.Data {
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

extension TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("parentId")
        public var parentId: String?
        @Named("runId")
        public var runId: String?
        public var message: String?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: Double?
        @Named("isError")
        public var isError: Bool?
        @Named("isPartial")
        public var isPartial: Bool?
        @Named("isCancelled")
        public var isCancelled: Bool?
        public var level: TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.Data.Level?
        @Named("attemptNumber")
        public var attemptNumber: Double?

        public init(
            id: String? = nil,
            parentId: String? = nil,
            runId: String? = nil,
            message: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: Double? = nil,
            isError: Bool? = nil,
            isPartial: Bool? = nil,
            isCancelled: Bool? = nil,
            level: TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.Data.Level? = nil,
            attemptNumber: Double? = nil
        ) {
            self.id = id
            self.parentId = parentId
            self.runId = runId
            self.message = message
            self.startTime = startTime
            self.duration = duration
            self.isError = isError
            self.isPartial = isPartial
            self.isCancelled = isCancelled
            self.level = level
            self.attemptNumber = attemptNumber
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttemptFailures: Hashable, Sendable, JSON.Coded {
        @Named("spanId")
        public var spanId: String?
        @Named("attemptNumber")
        public var attemptNumber: Double?
        @Named("runId")
        public var runId: String?

        public init(spanId: String? = nil, attemptNumber: Double? = nil, runId: String? = nil) {
            self.spanId = spanId
            self.attemptNumber = attemptNumber
            self.runId = runId
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var truncated: Bool?

        public init(next: String? = nil, truncated: Bool? = nil) {
            self.next = next
            self.truncated = truncated
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Trace.Reply.Get {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .traceTree(try TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TraceTree.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .tracePage(try TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .traceTree(let value): try TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TraceTree.coder.json(value)
                case .tracePage(let value): try TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDevContracts.API.V1.Runs.Trace.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraceTree: Hashable, Sendable, JSON.Coded {
        public var trace: TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TraceTree.Trace?

        public init(trace: TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TraceTree.Trace? = nil) {
            self.trace = trace
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Trace.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracePage: Hashable, Sendable, JSON.Coded {
        public var data: [TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.Data]?
        @Named("attemptFailures")
        public var attemptFailures: [TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.AttemptFailures]?
        public var pagination: TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.Pagination?

        public init(
            data: [TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.Data]? = nil,
            attemptFailures: [TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.AttemptFailures]? = nil,
            pagination: TriggerDevContracts.API.V1.Runs.Trace.Reply.Get.TracePage.Pagination? = nil
        ) {
            self.data = data
            self.attemptFailures = attemptFailures
            self.pagination = pagination
        }
    }
}
