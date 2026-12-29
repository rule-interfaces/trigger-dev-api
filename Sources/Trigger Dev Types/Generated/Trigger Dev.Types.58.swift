public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkewProtectionThreshold: Hashable, Sendable, JSON.Coded {
        public var version: String?
        @Named("deploymentId")
        public var deploymentId: String?
        @Named("setAt")
        public var setAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("setBy")
        public var setBy: `Trigger Dev`.SkewProtectionThreshold.SetBy?

        public init(version: String? = nil, deploymentId: String? = nil, setAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, setBy: `Trigger Dev`.SkewProtectionThreshold.SetBy? = nil) {
            self.version = version
            self.deploymentId = deploymentId
            self.setAt = setAt
            self.setBy = setBy
        }
    }
}

extension `Trigger Dev`.SkewProtectionThreshold.SetBy.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "api": .api
            case "migrated": .migrated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .api: "api"
        case .migrated: "migrated"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.SkewProtectionThreshold.SetBy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case api
        case migrated
        case other(String)
    }
}

extension `Trigger Dev`.SkewProtectionThreshold {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetBy: Hashable, Sendable, JSON.Coded {
        public var type: `Trigger Dev`.SkewProtectionThreshold.SetBy.TypeValue?

        public init(type: `Trigger Dev`.SkewProtectionThreshold.SetBy.TypeValue? = nil) {
            self.type = type
        }
    }
}
