public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListErrorsResult: Hashable, Sendable, JSON.Coded {
        public var data: [TriggerDev.ErrorListItem]?
        public var pagination: TriggerDev.ListErrorsResult.Pagination?

        public init(data: [TriggerDev.ErrorListItem]? = nil, pagination: TriggerDev.ListErrorsResult.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension TriggerDev.ListErrorsResult {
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
