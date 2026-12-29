public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Query.Dashboard {
    public struct Widgets: Sendable {
        package let contract: TriggerDevContracts.API
        package let dashboardId: String
    }
}

extension `Trigger Dev`.Path.V1.Query.Dashboard {
    public var widgets: `Trigger Dev`.Path.V1.Query.Dashboard.Widgets { .init(contract: contract, dashboardId: dashboardId) }
}

extension `Trigger Dev`.Path.V1.Query.Dashboard.Widgets {
    public func create(
        title: String,
        display: `Trigger Dev`.DashboardWidgetDisplay,
        id: String? = nil,
        query: String? = nil,
        fillGaps: Bool? = nil,
        position: `Trigger Dev`.DashboardWidgetPosition? = nil,
        revision: String? = nil
    ) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Reply.Create {
        try await self.contract.v1.query.dashboards.widgets.create(
            dashboardId: self.dashboardId,
            TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request.Create(title: title, display: display, id: id, query: query, fillGaps: fillGaps, position: position, revision: revision)
        )
    }
}
