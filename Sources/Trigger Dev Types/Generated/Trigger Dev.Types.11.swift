public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardWidgetPosition: Hashable, Sendable, JSON.Coded {
        public var x: Int64
        public var y: Int64
        public var w: Int64
        public var h: Int64

        public init(x: Int64, y: Int64, w: Int64, h: Int64) {
            self.x = x
            self.y = y
            self.w = w
            self.h = h
        }
    }
}
