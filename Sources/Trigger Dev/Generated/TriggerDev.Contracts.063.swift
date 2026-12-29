public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Queues: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var queues: TriggerDev.Path.V1.Queues { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Queues {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(TriggerDev.Failure) -> TriggerDev.ListQueuesResult {
        try await self.contract.v1.queues.list(TriggerDevContracts.API.V1.Queues.Request.ListQuery(page: page, perPage: perPage))
    }
}
