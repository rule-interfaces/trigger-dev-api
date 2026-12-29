public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRunsResult: Hashable, Sendable, JSON.Coded {
        public var data: [`Trigger Dev`.ListRunItem]?
        public var pagination: `Trigger Dev`.ListRunsResult.Pagination?
        @Named("appliedFilters")
        public var appliedFilters: `Trigger Dev`.ListRunsResult.AppliedFilters?

        public init(data: [`Trigger Dev`.ListRunItem]? = nil, pagination: `Trigger Dev`.ListRunsResult.Pagination? = nil, appliedFilters: `Trigger Dev`.ListRunsResult.AppliedFilters? = nil) {
            self.data = data
            self.pagination = pagination
            self.appliedFilters = appliedFilters
        }
    }
}

extension `Trigger Dev`.ListRunsResult.AppliedFilters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedAt: Hashable, Sendable, JSON.Coded {
        public var period: String?
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("isDefault")
        public var isDefault: Bool?

        public init(period: String? = nil, from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, isDefault: Bool? = nil) {
            self.period = period
            self.from = from
            self.to = to
            self.isDefault = isDefault
        }
    }
}

extension `Trigger Dev`.ListRunsResult {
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

extension `Trigger Dev`.ListRunsResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppliedFilters: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: `Trigger Dev`.ListRunsResult.AppliedFilters.CreatedAt?

        public init(createdAt: `Trigger Dev`.ListRunsResult.AppliedFilters.CreatedAt? = nil) {
            self.createdAt = createdAt
        }
    }
}
