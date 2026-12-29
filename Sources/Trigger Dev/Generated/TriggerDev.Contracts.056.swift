public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Query.Dashboard {
    public struct Widgets: Sendable {
        package let contract: TriggerDevContracts.API
        package let dashboardId: String
    }
}

extension TriggerDev.Path.V1.Query.Dashboard {
    public var widgets: TriggerDev.Path.V1.Query.Dashboard.Widgets { .init(contract: contract, dashboardId: dashboardId) }
}

extension TriggerDev.Path.V1.Query.Dashboard.Widgets {
    public func create(
        title: String,
        display: TriggerDev.DashboardWidgetDisplay,
        id: String? = nil,
        query: String? = nil,
        fillGaps: Bool? = nil,
        position: TriggerDev.DashboardWidgetPosition? = nil,
        revision: String? = nil
    ) async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Reply.Create {
        try await self.contract.v1.query.dashboards.widgets.create(
            dashboardId: self.dashboardId,
            TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request.Create(title: title, display: display, id: id, query: query, fillGaps: fillGaps, position: position, revision: revision)
        )
    }
}
