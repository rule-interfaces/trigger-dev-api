import Coder_Macros
public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSchedulesResult: Hashable, Sendable, JSON.Coded {
        public var data: [TriggerDev.ScheduleObject]?
        public var pagination: TriggerDev.ListSchedulesResult.Pagination?

        public init(data: [TriggerDev.ScheduleObject]? = nil, pagination: TriggerDev.ListSchedulesResult.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension TriggerDev.ListSchedulesResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("currentPage")
        public var currentPage: Int64?
        @Named("totalPages")
        public var totalPages: Int64?
        public var count: Int64?

        public init(currentPage: Int64? = nil, totalPages: Int64? = nil, count: Int64? = nil) {
            self.currentPage = currentPage
            self.totalPages = totalPages
            self.count = count
        }
    }
}
