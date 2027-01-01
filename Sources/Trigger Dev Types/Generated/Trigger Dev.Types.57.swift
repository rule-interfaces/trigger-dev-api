import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SerializedError: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var name: String?
        @Named("stackTrace")
        public var stackTrace: String?

        public init(message: String, name: String? = nil, stackTrace: String? = nil) {
            self.message = message
            self.name = name
            self.stackTrace = stackTrace
        }
    }
}
