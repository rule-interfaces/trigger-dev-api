public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Query {
    public struct Dashboard: Sendable {
        package let contract: TriggerDevContracts.API
        package let dashboardId: String
    }
}

extension TriggerDev.Path.V1.Query {
    public func dashboard(_ dashboardId: String) -> TriggerDev.Path.V1.Query.Dashboard { .init(contract: contract, dashboardId: dashboardId) }
}

extension TriggerDev.Path.V1.Query.Dashboard {
    public func get() async throws(TriggerDev.Failure) -> TriggerDev.DashboardObject { try await self.contract.v1.query.dashboards.get(dashboardId: self.dashboardId) }

    public func replace(
        widgets: [TriggerDev.DashboardWidgetInput],
        title: String? = nil,
        description: String? = nil,
        revision: String? = nil
    ) async throws(TriggerDev.Failure) -> TriggerDev.DashboardObject {
        try await self.contract.v1.query.dashboards.replace(
            dashboardId: self.dashboardId,
            TriggerDevContracts.API.V1.Query.Dashboards.Request.Replace(widgets: widgets, title: title, description: description, revision: revision)
        )
    }

    public func update(title: String? = nil, description: String? = nil, revision: String? = nil) async throws(TriggerDev.Failure) -> TriggerDev.DashboardObject {
        try await self.contract.v1.query.dashboards.update(
            dashboardId: self.dashboardId,
            TriggerDevContracts.API.V1.Query.Dashboards.Request.Update(title: title, description: description, revision: revision)
        )
    }

    public func delete() async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Query.Dashboards.Reply.Delete {
        try await self.contract.v1.query.dashboards.delete(dashboardId: self.dashboardId)
    }
}
