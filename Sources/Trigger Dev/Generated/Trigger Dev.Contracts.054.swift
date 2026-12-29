public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Query {
    public struct Dashboards: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1.Query {
    public var dashboards: `Trigger Dev`.Path.V1.Query.Dashboards { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Query.Dashboards {
    public func list() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Query.Dashboards.Reply.List { try await self.contract.v1.query.dashboards.list() }

    public func create(title: String, description: String? = nil, widgets: [`Trigger Dev`.DashboardWidgetInput]? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject {
        try await self.contract.v1.query.dashboards.create(TriggerDevContracts.API.V1.Query.Dashboards.Request.Create(title: title, description: description, widgets: widgets))
    }
}
