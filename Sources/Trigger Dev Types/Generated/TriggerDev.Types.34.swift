public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWaitpointTokensResult: Hashable, Sendable, JSON.Coded {
        public var data: [TriggerDev.WaitpointTokenObject]
        public var pagination: TriggerDev.ListWaitpointTokensResult.Pagination

        public init(data: [TriggerDev.WaitpointTokenObject], pagination: TriggerDev.ListWaitpointTokensResult.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension TriggerDev.ListWaitpointTokensResult {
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
