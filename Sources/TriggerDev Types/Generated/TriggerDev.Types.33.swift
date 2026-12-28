public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompleteWaitpointTokenResponse: Hashable, Sendable, JSON.Coded {
        public let success: TriggerDev.CompleteWaitpointTokenResponse.Success

        public init() {
            self.success = .`true`
        }

        private init(success: TriggerDev.CompleteWaitpointTokenResponse.Success) {
            self.success = success
        }
    }
}

extension TriggerDev.CompleteWaitpointTokenResponse.Success {
    public static var coder: TriggerDev.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension TriggerDev.CompleteWaitpointTokenResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
