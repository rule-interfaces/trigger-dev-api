public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkActionFilter: Hashable, Sendable, JSON.Coded {
        public var status: `Trigger Dev`.BulkActionFilter.Status?
        @Named("taskIdentifier")
        public var taskIdentifier: `Trigger Dev`.BulkActionFilter.TaskIdentifier?
        public var version: `Trigger Dev`.BulkActionFilter.Version?
        public var from: `Trigger Dev`.BulkActionFilter.From?
        public var to: `Trigger Dev`.BulkActionFilter.To?
        public var period: String?
        @Named("bulkAction")
        public var bulkAction: String?
        public var tag: `Trigger Dev`.BulkActionFilter.Tag?
        public var schedule: String?
        @Named("isTest")
        public var isTest: Bool?
        public var batch: String?
        public var queue: `Trigger Dev`.BulkActionFilter.Queue?
        public var machine: `Trigger Dev`.BulkActionFilter.Machine?
        public var region: `Trigger Dev`.BulkActionFilter.Region?

        public init(
            status: `Trigger Dev`.BulkActionFilter.Status? = nil,
            taskIdentifier: `Trigger Dev`.BulkActionFilter.TaskIdentifier? = nil,
            version: `Trigger Dev`.BulkActionFilter.Version? = nil,
            from: `Trigger Dev`.BulkActionFilter.From? = nil,
            to: `Trigger Dev`.BulkActionFilter.To? = nil,
            period: String? = nil,
            bulkAction: String? = nil,
            tag: `Trigger Dev`.BulkActionFilter.Tag? = nil,
            schedule: String? = nil,
            isTest: Bool? = nil,
            batch: String? = nil,
            queue: `Trigger Dev`.BulkActionFilter.Queue? = nil,
            machine: `Trigger Dev`.BulkActionFilter.Machine? = nil,
            region: `Trigger Dev`.BulkActionFilter.Region? = nil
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

extension `Trigger Dev`.BulkActionFilter.Status.Choice {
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

extension `Trigger Dev`.BulkActionFilter.Status.List {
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

extension `Trigger Dev`.BulkActionFilter.Status {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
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
                    return .choice(try `Trigger Dev`.BulkActionFilter.Status.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(`Trigger Dev`.BulkActionFilter.Status.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try `Trigger Dev`.BulkActionFilter.Status.Choice.coder.json(value)
                case .list(let value): try JSON.Array(`Trigger Dev`.BulkActionFilter.Status.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension `Trigger Dev`.BulkActionFilter.Status {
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

extension `Trigger Dev`.BulkActionFilter.Status {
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

extension `Trigger Dev`.BulkActionFilter.TaskIdentifier {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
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

extension `Trigger Dev`.BulkActionFilter.Version {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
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

extension `Trigger Dev`.BulkActionFilter.From {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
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

extension `Trigger Dev`.BulkActionFilter.To {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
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

extension `Trigger Dev`.BulkActionFilter.Tag {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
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

extension `Trigger Dev`.BulkActionFilter.Queue {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && `Trigger Dev`.has(json, ["type", "name"]) { return .queueTypeName(try `Trigger Dev`.QueueTypeName.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(`Trigger Dev`.QueueTypeName.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queueTypeName(let value): try `Trigger Dev`.QueueTypeName.coder.json(value)
                case .list(let value): try JSON.Array(`Trigger Dev`.QueueTypeName.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension `Trigger Dev`.BulkActionFilter.Machine {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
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

extension `Trigger Dev`.BulkActionFilter.Region {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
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

extension `Trigger Dev`.BulkActionFilter {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case choice(`Trigger Dev`.BulkActionFilter.Status.Choice)
        indirect case list([`Trigger Dev`.BulkActionFilter.Status.List])
        case other(JSON)
    }
}

extension `Trigger Dev`.BulkActionFilter {
    public enum TaskIdentifier: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension `Trigger Dev`.BulkActionFilter {
    public enum Version: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension `Trigger Dev`.BulkActionFilter {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case number(Double)
        case other(JSON)
    }
}

extension `Trigger Dev`.BulkActionFilter {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case number(Double)
        case other(JSON)
    }
}

extension `Trigger Dev`.BulkActionFilter {
    public enum Tag: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension `Trigger Dev`.BulkActionFilter {
    public enum Queue: Hashable, Sendable, JSON.Coded {
        indirect case queueTypeName(`Trigger Dev`.QueueTypeName)
        indirect case list([`Trigger Dev`.QueueTypeName])
        case other(JSON)
    }
}

extension `Trigger Dev`.BulkActionFilter {
    public enum Machine: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension `Trigger Dev`.BulkActionFilter {
    public enum Region: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
