import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateWaitpointTokenResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("isCached")
        public var isCached: Bool
        public var url: String

        public init(id: String, isCached: Bool, url: String) {
            self.id = id
            self.isCached = isCached
            self.url = url
        }
    }
}
