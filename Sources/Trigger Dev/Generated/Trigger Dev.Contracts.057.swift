public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Query.Dashboard {
    public struct Widget: Sendable {
        package let contract: TriggerDevContracts.API
        package let dashboardId: String
        package let widgetId: String
    }
}

extension `Trigger Dev`.Path.V1.Query.Dashboard {
    public func widget(_ widgetId: String) -> `Trigger Dev`.Path.V1.Query.Dashboard.Widget { .init(contract: contract, dashboardId: dashboardId, widgetId: widgetId) }
}

extension `Trigger Dev`.Path.V1.Query.Dashboard.Widget {
    public func update(
        title: String? = nil,
        query: String? = nil,
        display: `Trigger Dev`.DashboardWidgetDisplay? = nil,
        fillGaps: Bool? = nil,
        position: `Trigger Dev`.DashboardWidgetPosition? = nil,
        revision: String? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject {
        try await self.contract.v1.query.dashboards.widgets.update(
            dashboardId: self.dashboardId,
            widgetId: self.widgetId,
            TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request.Update(title: title, query: query, display: display, fillGaps: fillGaps, position: position, revision: revision)
        )
    }

    public func delete(revision: String? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject {
        try await self.contract.v1.query.dashboards.widgets.delete(
            dashboardId: self.dashboardId,
            widgetId: self.widgetId,
            TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request.DeleteQuery(revision: revision)
        )
    }
}
