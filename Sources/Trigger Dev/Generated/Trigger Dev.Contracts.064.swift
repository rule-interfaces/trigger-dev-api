public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct ConcurrencyLimits: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var concurrencyLimits: `Trigger Dev`.Path.V1.ConcurrencyLimits { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.ConcurrencyLimits {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.List {
        try await self.contract.v1.concurrencyLimits.list(TriggerDevContracts.API.V1.ConcurrencyLimits.Request.ListQuery(page: page, perPage: perPage))
    }
}
