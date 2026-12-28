public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueTypeName: Hashable, Sendable, JSON.Coded {
        public var type: TriggerDev.QueueTypeName.TypeValue
        public var name: String

        public init(type: TriggerDev.QueueTypeName.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension TriggerDev.QueueTypeName.TypeValue {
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

extension TriggerDev.QueueTypeName {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case task
        case custom
        case other(String)
    }
}
