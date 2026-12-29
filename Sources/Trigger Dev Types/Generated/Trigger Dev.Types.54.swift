import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleEnvironment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        @Named("userName")
        public var userName: String?

        public init(id: String? = nil, type: String? = nil, userName: String? = nil) {
            self.id = id
            self.type = type
            self.userName = userName
        }
    }
}
