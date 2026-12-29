public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBulkActionsResult: Hashable, Sendable, JSON.Coded {
        public var data: [TriggerDev.BulkActionObject]
        public var pagination: TriggerDev.ListBulkActionsResult.Pagination

        public init(data: [TriggerDev.BulkActionObject], pagination: TriggerDev.ListBulkActionsResult.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension TriggerDev.ListBulkActionsResult {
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
