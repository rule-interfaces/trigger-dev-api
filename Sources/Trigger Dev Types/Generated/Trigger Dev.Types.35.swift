public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWaitpointTokensResult: Hashable, Sendable, JSON.Coded {
        public var data: [`Trigger Dev`.WaitpointTokenObject]
        public var pagination: `Trigger Dev`.ListWaitpointTokensResult.Pagination

        public init(data: [`Trigger Dev`.WaitpointTokenObject], pagination: `Trigger Dev`.ListWaitpointTokensResult.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension `Trigger Dev`.ListWaitpointTokensResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var previous: String?

        public init(next: String? = nil, previous: String? = nil) {
            self.next = next
            self.previous = previous
        }
    }
}
