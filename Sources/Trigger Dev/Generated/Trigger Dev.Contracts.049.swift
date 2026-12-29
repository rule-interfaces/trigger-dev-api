public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Deployments: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var deployments: `Trigger Dev`.Path.V1.Deployments { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Deployments {
    public func list(
        pageAfter: String? = nil,
        pageSize: Int64? = nil,
        status: TriggerDevContracts.API.V1.Deployments.Request.ListQuery.Status? = nil,
        period: String? = nil,
        from: String? = nil,
        to: String? = nil
    ) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Deployments.Reply.List {
        try await self.contract.v1.deployments.list(
            TriggerDevContracts.API.V1.Deployments.Request.ListQuery(pageAfter: pageAfter, pageSize: pageSize, status: status, period: period, from: from, to: to)
        )
    }
}
