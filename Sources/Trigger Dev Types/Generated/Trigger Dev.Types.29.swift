public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: `Trigger Dev`.QueueObject.TypeValue
        public var version: `Trigger Dev`.QueueObject.Version
        public var running: Int64
        public var queued: Int64
        public var paused: Bool
        @Named("concurrencyLimit")
        public var concurrencyLimit: Int64?
        public var concurrency: `Trigger Dev`.QueueObject.Concurrency?

        public init(
            id: String,
            name: String,
            type: `Trigger Dev`.QueueObject.TypeValue,
            version: `Trigger Dev`.QueueObject.Version,
            running: Int64,
            queued: Int64,
            paused: Bool,
            concurrencyLimit: Int64? = nil,
            concurrency: `Trigger Dev`.QueueObject.Concurrency? = nil
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.version = version
            self.running = running
            self.queued = queued
            self.paused = paused
            self.concurrencyLimit = concurrencyLimit
            self.concurrency = concurrency
        }
    }
}

extension `Trigger Dev`.QueueObject.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "task": .task
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .task: "task"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.QueueObject.Version {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "V1": .v1
            case "V2": .v2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v1: "V1"
        case .v2: "V2"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.QueueObject {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case task
        case custom
        case other(String)
    }
}

extension `Trigger Dev`.QueueObject {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1
        case v2
        case other(String)
    }
}

extension `Trigger Dev`.QueueObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Concurrency: Hashable, Sendable, JSON.Coded {
        public var current: Int64?
        public var base: Int64?
        public var override: Int64?
        @Named("overriddenAt")
        public var overriddenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("overriddenBy")
        public var overriddenBy: String?

        public init(current: Int64? = nil, base: Int64? = nil, override: Int64? = nil, overriddenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, overriddenBy: String? = nil) {
            self.current = current
            self.base = base
            self.override = override
            self.overriddenAt = overriddenAt
            self.overriddenBy = overriddenBy
        }
    }
}
