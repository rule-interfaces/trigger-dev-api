public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompleteWaitpointTokenResponse: Hashable, Sendable, JSON.Coded {
        public let success: `Trigger Dev`.CompleteWaitpointTokenResponse.Success

        public init() {
            self.success = .`true`
        }

        private init(success: `Trigger Dev`.CompleteWaitpointTokenResponse.Success) {
            self.success = success
        }
    }
}

extension `Trigger Dev`.CompleteWaitpointTokenResponse.Success {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension `Trigger Dev`.CompleteWaitpointTokenResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
