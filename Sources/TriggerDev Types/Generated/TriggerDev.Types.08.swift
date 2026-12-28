public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRunsResult: Hashable, Sendable, JSON.Coded {
        public var data: [TriggerDev.ListRunItem]?
        public var pagination: TriggerDev.ListRunsResult.Pagination?
        @Named("appliedFilters")
        public var appliedFilters: TriggerDev.ListRunsResult.AppliedFilters?

        public init(data: [TriggerDev.ListRunItem]? = nil, pagination: TriggerDev.ListRunsResult.Pagination? = nil, appliedFilters: TriggerDev.ListRunsResult.AppliedFilters? = nil) {
            self.data = data
            self.pagination = pagination
            self.appliedFilters = appliedFilters
        }
    }
}

extension TriggerDev.ListRunsResult.AppliedFilters {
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

extension TriggerDev.ListRunsResult {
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

extension TriggerDev.ListRunsResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppliedFilters: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: TriggerDev.ListRunsResult.AppliedFilters.CreatedAt?

        public init(createdAt: TriggerDev.ListRunsResult.AppliedFilters.CreatedAt? = nil) {
            self.createdAt = createdAt
        }
    }
}
