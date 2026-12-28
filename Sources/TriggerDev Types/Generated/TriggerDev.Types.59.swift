public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkActionFilter: Hashable, Sendable, JSON.Coded {
        public var status: TriggerDev.BulkActionFilter.Status?
        @Named("taskIdentifier")
        public var taskIdentifier: TriggerDev.BulkActionFilter.TaskIdentifier?
        public var version: TriggerDev.BulkActionFilter.Version?
        public var from: TriggerDev.BulkActionFilter.From?
        public var to: TriggerDev.BulkActionFilter.To?
        public var period: String?
        @Named("bulkAction")
        public var bulkAction: String?
        public var tag: TriggerDev.BulkActionFilter.Tag?
        public var schedule: String?
        @Named("isTest")
        public var isTest: Bool?
        public var batch: String?
        public var queue: TriggerDev.BulkActionFilter.Queue?
        public var machine: TriggerDev.BulkActionFilter.Machine?
        public var region: TriggerDev.BulkActionFilter.Region?

        public init(
            status: TriggerDev.BulkActionFilter.Status? = nil,
            taskIdentifier: TriggerDev.BulkActionFilter.TaskIdentifier? = nil,
            version: TriggerDev.BulkActionFilter.Version? = nil,
            from: TriggerDev.BulkActionFilter.From? = nil,
            to: TriggerDev.BulkActionFilter.To? = nil,
            period: String? = nil,
            bulkAction: String? = nil,
            tag: TriggerDev.BulkActionFilter.Tag? = nil,
            schedule: String? = nil,
            isTest: Bool? = nil,
            batch: String? = nil,
            queue: TriggerDev.BulkActionFilter.Queue? = nil,
            machine: TriggerDev.BulkActionFilter.Machine? = nil,
            region: TriggerDev.BulkActionFilter.Region? = nil
        ) {
            self.status = status
            self.taskIdentifier = taskIdentifier
            self.version = version
            self.from = from
            self.to = to
            self.period = period
            self.bulkAction = bulkAction
            self.tag = tag
            self.schedule = schedule
            self.isTest = isTest
            self.batch = batch
            self.queue = queue
            self.machine = machine
            self.region = region
        }
    }
}

extension TriggerDev.BulkActionFilter.Status.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_VERSION": .pendingVersion
            case "QUEUED": .queued
            case "DEQUEUED": .dequeued
            case "EXECUTING": .executing
            case "WAITING": .waiting
            case "COMPLETED": .completed
            case "CANCELED": .canceled
            case "FAILED": .failed
            case "CRASHED": .crashed
            case "SYSTEM_FAILURE": .systemFailure
            case "DELAYED": .delayed
            case "EXPIRED": .expired
            case "TIMED_OUT": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingVersion: "PENDING_VERSION"
        case .queued: "QUEUED"
        case .dequeued: "DEQUEUED"
        case .executing: "EXECUTING"
        case .waiting: "WAITING"
        case .completed: "COMPLETED"
        case .canceled: "CANCELED"
        case .failed: "FAILED"
        case .crashed: "CRASHED"
        case .systemFailure: "SYSTEM_FAILURE"
        case .delayed: "DELAYED"
        case .expired: "EXPIRED"
        case .timedOut: "TIMED_OUT"
        case .other(let value): value
        }
    }
}

extension TriggerDev.BulkActionFilter.Status.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_VERSION": .pendingVersion
            case "QUEUED": .queued
            case "DEQUEUED": .dequeued
            case "EXECUTING": .executing
            case "WAITING": .waiting
            case "COMPLETED": .completed
            case "CANCELED": .canceled
            case "FAILED": .failed
            case "CRASHED": .crashed
            case "SYSTEM_FAILURE": .systemFailure
            case "DELAYED": .delayed
            case "EXPIRED": .expired
            case "TIMED_OUT": .timedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingVersion: "PENDING_VERSION"
        case .queued: "QUEUED"
        case .dequeued: "DEQUEUED"
        case .executing: "EXECUTING"
        case .waiting: "WAITING"
        case .completed: "COMPLETED"
        case .canceled: "CANCELED"
        case .failed: "FAILED"
        case .crashed: "CRASHED"
        case .systemFailure: "SYSTEM_FAILURE"
        case .delayed: "DELAYED"
        case .expired: "EXPIRED"
        case .timedOut: "TIMED_OUT"
        case .other(let value): value
        }
    }
}

extension TriggerDev.BulkActionFilter.Status {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("PENDING_VERSION"),
                        .string("QUEUED"),
                        .string("DEQUEUED"),
                        .string("EXECUTING"),
                        .string("WAITING"),
                        .string("COMPLETED"),
                        .string("CANCELED"),
                        .string("FAILED"),
                        .string("CRASHED"),
                        .string("SYSTEM_FAILURE"),
                        .string("DELAYED"),
                        .string("EXPIRED"),
                        .string("TIMED_OUT"),
                    ].contains(json)
                {
                    return .choice(try TriggerDev.BulkActionFilter.Status.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(TriggerDev.BulkActionFilter.Status.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try TriggerDev.BulkActionFilter.Status.Choice.coder.json(value)
                case .list(let value): try JSON.Array(TriggerDev.BulkActionFilter.Status.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.BulkActionFilter.Status {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingVersion
        case queued
        case dequeued
        case executing
        case waiting
        case completed
        case canceled
        case failed
        case crashed
        case systemFailure
        case delayed
        case expired
        case timedOut
        case other(String)
    }
}

extension TriggerDev.BulkActionFilter.Status {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingVersion
        case queued
        case dequeued
        case executing
        case waiting
        case completed
        case canceled
        case failed
        case crashed
        case systemFailure
        case delayed
        case expired
        case timedOut
        case other(String)
    }
}

extension TriggerDev.BulkActionFilter.TaskIdentifier {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.BulkActionFilter.Version {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.BulkActionFilter.From {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.BulkActionFilter.To {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.BulkActionFilter.Tag {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.BulkActionFilter.Queue {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && TriggerDev.has(json, ["type", "name"]) { return .queueTypeName(try TriggerDev.QueueTypeName.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(TriggerDev.QueueTypeName.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueTypeName(let value): try TriggerDev.QueueTypeName.coder.json(value)
                case .list(let value): try JSON.Array(TriggerDev.QueueTypeName.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.BulkActionFilter.Machine {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.BulkActionFilter.Region {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDev.BulkActionFilter {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case choice(TriggerDev.BulkActionFilter.Status.Choice)
        indirect case list([TriggerDev.BulkActionFilter.Status.List])
        case other(JSON)
    }
}

extension TriggerDev.BulkActionFilter {
    public enum TaskIdentifier: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension TriggerDev.BulkActionFilter {
    public enum Version: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension TriggerDev.BulkActionFilter {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case number(Double)
        case other(JSON)
    }
}

extension TriggerDev.BulkActionFilter {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case number(Double)
        case other(JSON)
    }
}

extension TriggerDev.BulkActionFilter {
    public enum Tag: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension TriggerDev.BulkActionFilter {
    public enum Queue: Hashable, Sendable, JSON.Coded {
        indirect case queueTypeName(TriggerDev.QueueTypeName)
        indirect case list([TriggerDev.QueueTypeName])
        case other(JSON)
    }
}

extension TriggerDev.BulkActionFilter {
    public enum Machine: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension TriggerDev.BulkActionFilter {
    public enum Region: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
