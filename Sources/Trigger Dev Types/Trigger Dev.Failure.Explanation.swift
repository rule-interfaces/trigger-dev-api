import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev`.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: String?
        public var details: [Detail]?

        public init(error: String? = nil, details: [Detail]? = nil) {
            self.error = error
            self.details = details
        }
    }
}

extension `Trigger Dev`.Failure.Explanation {
    public var code: String? { details?.first?.code }
}
