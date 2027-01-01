public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConcurrencyLimitKeyObject: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("concurrencyKey")
        public var concurrencyKey: String
        @Named("perKey")
        public var perKey: `Trigger Dev`.ConcurrencyLimitKeyObject.PerKey
        public var running: Int64
        public var paused: Bool

        public init(name: String, concurrencyKey: String, perKey: `Trigger Dev`.ConcurrencyLimitKeyObject.PerKey, running: Int64, paused: Bool) {
            self.name = name
            self.concurrencyKey = concurrencyKey
            self.perKey = perKey
            self.running = running
            self.paused = paused
        }
    }
}

extension `Trigger Dev`.ConcurrencyLimitKeyObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerKey: Hashable, Sendable, JSON.Coded {
        public var current: Int64?
        public var base: Int64?
        public var override: Int64?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(current: Int64? = nil, base: Int64? = nil, override: Int64? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.current = current
            self.base = base
            self.override = override
            self.expiresAt = expiresAt
        }
    }
}
