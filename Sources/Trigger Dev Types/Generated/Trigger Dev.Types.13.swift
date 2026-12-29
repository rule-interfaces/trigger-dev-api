import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardWidgetInput: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var display: `Trigger Dev`.DashboardWidgetDisplay
        public var id: String?
        public var query: String?
        @Named("fillGaps")
        public var fillGaps: Bool?
        public var position: `Trigger Dev`.DashboardWidgetPosition?

        public init(
            title: String,
            display: `Trigger Dev`.DashboardWidgetDisplay,
            id: String? = nil,
            query: String? = nil,
            fillGaps: Bool? = nil,
            position: `Trigger Dev`.DashboardWidgetPosition? = nil
        ) {
            self.title = title
            self.display = display
            self.id = id
            self.query = query
            self.fillGaps = fillGaps
            self.position = position
        }
    }
}
