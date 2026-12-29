public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBulkActionsResult: Hashable, Sendable, JSON.Coded {
        public var data: [`Trigger Dev`.BulkActionObject]
        public var pagination: `Trigger Dev`.ListBulkActionsResult.Pagination

        public init(data: [`Trigger Dev`.BulkActionObject], pagination: `Trigger Dev`.ListBulkActionsResult.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension `Trigger Dev`.ListBulkActionsResult {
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
