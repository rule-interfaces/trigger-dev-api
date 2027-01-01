public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueTypeName: Hashable, Sendable, JSON.Coded {
        public var type: `Trigger Dev`.QueueTypeName.TypeValue
        public var name: String

        public init(type: `Trigger Dev`.QueueTypeName.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension `Trigger Dev`.QueueTypeName.TypeValue {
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

extension `Trigger Dev`.QueueTypeName {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case task
        case custom
        case other(String)
    }
}
