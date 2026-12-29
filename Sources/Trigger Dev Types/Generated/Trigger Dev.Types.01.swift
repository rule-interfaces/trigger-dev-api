import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSchedulesResult: Hashable, Sendable, JSON.Coded {
        public var data: [`Trigger Dev`.ScheduleObject]?
        public var pagination: `Trigger Dev`.ListSchedulesResult.Pagination?

        public init(data: [`Trigger Dev`.ScheduleObject]? = nil, pagination: `Trigger Dev`.ListSchedulesResult.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension `Trigger Dev`.ListSchedulesResult {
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
