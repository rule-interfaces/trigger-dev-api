public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Query {
    public struct Dashboards: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1.Query {
    public var dashboards: TriggerDev.Path.V1.Query.Dashboards { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Query.Dashboards {
    public func list() async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Query.Dashboards.Reply.List { try await self.contract.v1.query.dashboards.list() }

    public func create(title: String, description: String? = nil, widgets: [TriggerDev.DashboardWidgetInput]? = nil) async throws(TriggerDev.Failure) -> TriggerDev.DashboardObject {
        try await self.contract.v1.query.dashboards.create(TriggerDevContracts.API.V1.Query.Dashboards.Request.Create(title: title, description: description, widgets: widgets))
    }
}
