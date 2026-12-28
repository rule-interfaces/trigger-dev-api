import Coder_Macros
public import JSON
public import JSON_Macros

extension TriggerDev.Failure {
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

extension TriggerDev.Failure.Explanation {
    public var code: String? { details?.first?.code }
}
