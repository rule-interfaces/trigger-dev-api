public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardObject: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var description: String?
        public var revision: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var widgets: [`Trigger Dev`.DashboardObject.Widgets]?

        public init(
            id: String? = nil,
            title: String? = nil,
            description: String? = nil,
            revision: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            widgets: [`Trigger Dev`.DashboardObject.Widgets]? = nil
        ) {
            self.id = id
            self.title = title
            self.description = description
            self.revision = revision
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.widgets = widgets
        }
    }
}

extension `Trigger Dev`.DashboardObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Widgets: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var query: String?
        public var display: `Trigger Dev`.DashboardWidgetDisplay?
        @Named("fillGaps")
        public var fillGaps: Bool?
        public var position: `Trigger Dev`.DashboardWidgetPosition?

        public init(
            id: String? = nil,
            title: String? = nil,
            query: String? = nil,
            display: `Trigger Dev`.DashboardWidgetDisplay? = nil,
            fillGaps: Bool? = nil,
            position: `Trigger Dev`.DashboardWidgetPosition? = nil
        ) {
            self.id = id
            self.title = title
            self.query = query
            self.display = display
            self.fillGaps = fillGaps
            self.position = position
        }
    }
}
