import Coder_Macros
public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardWidgetInput: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var display: TriggerDev.DashboardWidgetDisplay
        public var id: String?
        public var query: String?
        @Named("fillGaps")
        public var fillGaps: Bool?
        public var position: TriggerDev.DashboardWidgetPosition?

        public init(title: String, display: TriggerDev.DashboardWidgetDisplay, id: String? = nil, query: String? = nil, fillGaps: Bool? = nil, position: TriggerDev.DashboardWidgetPosition? = nil) {
            self.title = title
            self.display = display
            self.id = id
            self.query = query
            self.fillGaps = fillGaps
            self.position = position
        }
    }
}
