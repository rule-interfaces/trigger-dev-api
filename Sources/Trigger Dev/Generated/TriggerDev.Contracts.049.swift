public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Deployments: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var deployments: TriggerDev.Path.V1.Deployments { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Deployments {
    public func list(
        pageAfter: String? = nil,
        pageSize: Int64? = nil,
        status: TriggerDevContracts.API.V1.Deployments.Request.ListQuery.Status? = nil,
        period: String? = nil,
        from: String? = nil,
        to: String? = nil
    ) async throws(TriggerDev.Failure) -> TriggerDevContracts.API.V1.Deployments.Reply.List {
        try await self.contract.v1.deployments.list(
            TriggerDevContracts.API.V1.Deployments.Request.ListQuery(pageAfter: pageAfter, pageSize: pageSize, status: status, period: period, from: from, to: to)
        )
    }
}
