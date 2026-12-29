public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSessionsResult: Hashable, Sendable, JSON.Coded {
        public var data: [TriggerDev.SessionObject]?
        public var pagination: TriggerDev.ListSessionsResult.Pagination?

        public init(data: [TriggerDev.SessionObject]? = nil, pagination: TriggerDev.ListSessionsResult.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension TriggerDev.ListSessionsResult {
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
