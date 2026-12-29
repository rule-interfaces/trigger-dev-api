public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Query {
    public struct Dashboard: Sendable {
        package let contract: TriggerDevContracts.API
        package let dashboardId: String
    }
}

extension `Trigger Dev`.Path.V1.Query {
    public func dashboard(_ dashboardId: String) -> `Trigger Dev`.Path.V1.Query.Dashboard { .init(contract: contract, dashboardId: dashboardId) }
}

extension `Trigger Dev`.Path.V1.Query.Dashboard {
    public func get() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject { try await self.contract.v1.query.dashboards.get(dashboardId: self.dashboardId) }

    public func replace(
        widgets: [`Trigger Dev`.DashboardWidgetInput],
        title: String? = nil,
        description: String? = nil,
        revision: String? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject {
        try await self.contract.v1.query.dashboards.replace(
            dashboardId: self.dashboardId,
            TriggerDevContracts.API.V1.Query.Dashboards.Request.Replace(widgets: widgets, title: title, description: description, revision: revision)
        )
    }

    public func update(title: String? = nil, description: String? = nil, revision: String? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject {
        try await self.contract.v1.query.dashboards.update(
            dashboardId: self.dashboardId,
            TriggerDevContracts.API.V1.Query.Dashboards.Request.Update(title: title, description: description, revision: revision)
        )
    }

    public func delete() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Query.Dashboards.Reply.Delete {
        try await self.contract.v1.query.dashboards.delete(dashboardId: self.dashboardId)
    }
}
