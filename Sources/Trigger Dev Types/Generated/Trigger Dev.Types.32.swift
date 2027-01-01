public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConcurrencyLimitObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("perKey")
        public var perKey: `Trigger Dev`.ConcurrencyLimitObject.PerKey
        public var total: `Trigger Dev`.ConcurrencyLimitObject.Total
        public var running: Int64
        public var queued: Int64
        public var paused: Bool?

        public init(
            id: String,
            name: String,
            perKey: `Trigger Dev`.ConcurrencyLimitObject.PerKey,
            total: `Trigger Dev`.ConcurrencyLimitObject.Total,
            running: Int64,
            queued: Int64,
            paused: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.perKey = perKey
            self.total = total
            self.running = running
            self.queued = queued
            self.paused = paused
        }
    }
}

extension `Trigger Dev`.ConcurrencyLimitObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerKey: Hashable, Sendable, JSON.Coded {
        public var current: Int64?
        public var base: Int64?
        public var override: Int64?
        @Named("overriddenAt")
        public var overriddenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(current: Int64? = nil, base: Int64? = nil, override: Int64? = nil, overriddenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.current = current
            self.base = base
            self.override = override
            self.overriddenAt = overriddenAt
        }
    }
}

extension `Trigger Dev`.ConcurrencyLimitObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Total: Hashable, Sendable, JSON.Coded {
        public var current: Int64?
        public var base: Int64?
        public var override: Int64?
        @Named("overriddenAt")
        public var overriddenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(current: Int64? = nil, base: Int64? = nil, override: Int64? = nil, overriddenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.current = current
            self.base = base
            self.override = override
            self.overriddenAt = overriddenAt
        }
    }
}
