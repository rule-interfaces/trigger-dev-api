import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev`.Failure.Explanation {
    @Coded(nulls: .omitted)
    @frozen public struct Detail: JSON.Coded, Hashable, Sendable {
        public var code: String?
        public var message: String?
        public var path: [String]?

        public init(code: String? = nil, message: String? = nil, path: [String]? = nil) {
            self.code = code
            self.message = message
            self.path = path
        }
    }
}
